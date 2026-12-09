// Shake: `linear` is the phone's acceleration in m/s^2 with gravity taken
// out, along its x, y and z axes - still is 0 however it's held. Move the
// phone sharply sideways or shake it: the ball hangs back as if on a
// spring, and the ring grows with how hard it's pushed. The number is the
// acceleration's size.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform vec3 linear;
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
	vec2 uv = (gl_FragCoord.xy - 0.5 * resolution) / s;
	uv.y -= 0.1;
	float px = 1.0 / s;
	float g = length(linear);

	vec3 col = vec3(0.05, 0.04, 0.07);
	// a target to measure against, one ring per 2 m/s^2
	float r = length(uv);
	float ringLines = abs(fract(r / 0.06 + 0.5) - 0.5) * 0.06;
	col += vec3(0.08, 0.07, 0.12) * smoothstep(px * 1.5, 0.0, ringLines) *
			step(r, 0.42);

	// the ball lags the push: away from the way the phone accelerates
	vec2 at = -linear.xy * 0.03;
	float lenAt = length(at);
	at *= min(1.0, 0.4 / max(lenAt, 1e-6));
	float d = length(uv - at);
	col = mix(col, vec3(0.3, 0.85, 0.6), smoothstep(0.05 + px, 0.05, d));
	// the ring: how hard, z (towards you or away) too
	float ring = 0.08 + g * 0.03;
	col += vec3(0.3, 0.85, 0.6) * smoothstep(px * 3.0, 0.0, abs(d - ring)) *
			0.8;

	col = drawReadout(col, vec2(0.5 * resolution.x - 0.3 * s,
			0.5 * resolution.y - 0.48 * s), 0.11 * s, g, 1.0,
			vec4(109.0, 47.0, 115.0, 178.0)); // "m/s²"
	gl_FragColor = vec4(col, 1.0);
}
