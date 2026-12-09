// Proximity: `proximity` is how far something is from the proximity
// sensor, in centimetres - it's what turns the screen off during a call,
// and sits near the top of the screen. Wave a hand over it. Many phones
// can only tell near from far: they give 0 when something covers the
// sensor, and their furthest reading (often 5 cm) otherwise. Some give
// apps a sensor that only changes during calls (recent Samsung Galaxy
// phones, for one), so this stays at its furthest; covering the sensor
// still shows on the Light Meter sample.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform float time;
uniform float proximity;
uniform sampler2D font;

// --- The readout: a number printed with the built-in font (see the FAQ)

// How much of the glyph for character `code` covers `p` (0-1 across and
// up its cell). The atlas is a signed distance field: 0.5 on the edge.
float glyph(float code, vec2 p) {
	if (code < 33.0 || p.x < 0.0 || p.x > 1.0 || p.y < 0.0 || p.y > 1.0) {
		return 0.0;
	}
	vec2 cell = vec2(mod(code, 16.0), 15.0 - floor(code / 16.0));
	return smoothstep(0.4, 0.6, texture2D(font, (cell + p) / 16.0).r);
}

// 10 to the power n, multiplied out so it's exact.
float tenTo(float n) {
	float p = 1.0;
	for (int i = 0; i < 8; i++) {
		if (float(i) >= n) {
			break;
		}
		p *= 10.0;
	}
	return p;
}

// Digit m (counting from the right, from 0) of the whole number n.
float digit(float n, float m) {
	float q = floor((n + 0.5) / tenTo(m));
	return q - 10.0 * floor((q + 0.5) / 10.0);
}

// The code of character k of `v`, printed with `decimals` places and
// then `unit`: up to four character codes, 32 for a space, 0 for none.
float readoutCode(float k, float v, float decimals, vec4 unit) {
	float whole = floor(abs(v) * tenTo(decimals) + 0.5);
	float n = 1.0; // digits before the point
	for (int i = 1; i < 7; i++) {
		if (whole >= tenTo(float(i) + decimals)) {
			n += 1.0;
		}
	}
	if (v < 0.0 && whole > 0.0) {
		if (k < 1.0) {
			return 45.0; // -
		}
		k -= 1.0;
	}
	if (k < n) {
		return 48.0 + digit(whole, n - 1.0 - k + decimals);
	}
	float point = decimals > 0.0 ? 1.0 : 0.0;
	if (k < n + point) {
		return 46.0; // .
	}
	if (k < n + point + decimals) {
		return 48.0 + digit(whole, n + point + decimals - 1.0 - k);
	}
	k -= n + point + decimals;
	if (k < 1.0) {
		return unit.x;
	} else if (k < 2.0) {
		return unit.y;
	} else if (k < 3.0) {
		return unit.z;
	} else if (k < 4.0) {
		return unit.w;
	}
	return 0.0;
}

// How much the readout covers this pixel: `v` printed from `pos` (its
// bottom left corner, in pixels), `size` pixels tall.
float readout(vec2 pos, float size, float v, float decimals, vec4 unit) {
	vec2 p = (gl_FragCoord.xy - pos) / size;
	if (p.x < 0.0 || p.y < 0.0 || p.y > 1.0) {
		return 0.0;
	}
	// glyphs are about 0.4 as wide as they are tall
	float k = floor(p.x / 0.42);
	float code = readoutCode(k, v, decimals, unit);
	return glyph(code, vec2(0.29 + fract(p.x / 0.42) * 0.42, p.y));
}

// The readout in white with a soft shadow, over `col`.
vec3 drawReadout(vec3 col, vec2 pos, float size, float v, float decimals,
		vec4 unit) {
	float shadow = readout(pos + vec2(0.06, -0.06) * size, size, v, decimals,
			unit);
	col = mix(col, vec3(0.0), 0.6 * shadow);
	return mix(col, vec3(1.0), readout(pos, size, v, decimals, unit));
}

void main(void) {
	float s = min(resolution.x, resolution.y);
	vec2 uv = (gl_FragCoord.xy - vec2(0.5 * resolution.x, resolution.y)) / s;
	float r = length(uv);

	// 1 when something is right against the sensor, 0 from 5 cm away
	float near = 1.0 - smoothstep(0.0, 5.0, proximity);

	vec3 calm = vec3(0.05, 0.2, 0.25);
	vec3 alarm = vec3(0.45, 0.06, 0.04);
	vec3 col = mix(calm, alarm, near);

	// ripples from the sensor, faster and closer together when near
	float rings = sin(r * mix(18.0, 40.0, near) - time * mix(2.0, 9.0, near));
	col += mix(vec3(0.1, 0.5, 0.55), vec3(1.0, 0.4, 0.2), near) *
			smoothstep(0.6, 1.0, rings) * exp(-r * 1.2) * 0.6;

	col = drawReadout(col, vec2(0.5 * resolution.x - 0.27 * s, 0.25 * s),
			0.12 * s, proximity, 1.0, vec4(32.0, 99.0, 109.0, 0.0)); // " cm"
	gl_FragColor = vec4(col, 1.0);
}
