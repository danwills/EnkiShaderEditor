// Gyroscope: the gyroscope measures how fast the phone turns, and
// `gyroscope` adds that up: it starts as (1, 1, 1) and turns as the phone
// turns, in the phone's own coordinates. Here it's the dot on the ball;
// turn the phone and watch it go round. The numbers are its x, y and z.
// Adding up rates drifts a little over time, as gyroscopes do.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform vec3 gyroscope;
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
	uv.y -= 0.12;
	float R = 0.36;
	float px = 1.0 / s;

	vec3 col = vec3(0.04, 0.05, 0.08);
	vec3 dir = normalize(gyroscope + vec3(0.0, 0.0, 1e-6));
	float r = length(uv);
	if (r < R) {
		// a glassy ball, its back half dimmer
		vec3 n = vec3(uv / R, sqrt(1.0 - dot(uv, uv) / (R * R)));
		col = vec3(0.1, 0.14, 0.22) * (0.4 + 0.6 * n.z);
		// lines of latitude and longitude round the phone's z axis
		float lat = abs(fract(asin(n.y) / 0.3927 + 0.5) - 0.5);
		float lon = abs(fract(atan(n.x, n.z) / 0.3927 + 0.5) - 0.5);
		col += 0.06 * smoothstep(0.06, 0.0, min(lat, lon));
		col += 0.25 * pow(max(dot(n, normalize(vec3(-0.5, 0.6, 1.0))), 0.0), 30.0);
	}
	col = mix(col, vec3(0.3, 0.4, 0.55), smoothstep(px * 2.0, 0.0, abs(r - R)));

	// the dot: where gyroscope points, seen from in front of the screen
	vec2 at = dir.xy * R;
	float front = step(0.0, dir.z);
	float d = length(uv - at);
	vec3 dotCol = mix(vec3(0.35, 0.2, 0.1), vec3(1.0, 0.6, 0.2), front);
	col = mix(col, dotCol, smoothstep(0.035 + px, 0.035, d));
	col += vec3(1.0, 0.5, 0.2) * 0.004 / (d * d + 0.002) * front * 0.3;

	vec2 pos = vec2(0.5 * resolution.x - 0.22 * s, 0.5 * resolution.y -
			0.42 * s);
	float size = 0.08 * s;
	col = drawReadout(col, pos, size, gyroscope.x, 2.0,
			vec4(32.0, 120.0, 0.0, 0.0)); // " x"
	col = drawReadout(col, pos - vec2(0.0, 1.3 * size), size, gyroscope.y,
			2.0, vec4(32.0, 121.0, 0.0, 0.0)); // " y"
	col = drawReadout(col, pos - vec2(0.0, 2.6 * size), size, gyroscope.z,
			2.0, vec4(32.0, 122.0, 0.0, 0.0)); // " z"
	gl_FragColor = vec4(col, 1.0);
}
