// Barometer: `pressure` is the air pressure in hPa (millibars), from the
// barometer. The thick hand shows 950 to 1050 hPa, as a weather barometer
// would. The thin hand goes once round for every hPa - about 8 metres of
// height near sea level - so carry the phone up a flight of stairs and
// watch it turn back. Not every phone has a barometer.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform float pressure;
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

// Distance from p to the hand from the centre at angle a (0 = up,
// clockwise), `len` long.
float hand(vec2 p, float a, float len) {
	vec2 d = vec2(sin(a), cos(a));
	float t = clamp(dot(p, d), -0.05, len);
	return length(p - d * t);
}

void main(void) {
	float s = min(resolution.x, resolution.y);
	vec2 uv = (gl_FragCoord.xy - 0.5 * resolution) / s;
	uv.y -= 0.08;
	float r = length(uv);
	float px = 1.0 / s;

	vec3 col = vec3(0.07, 0.06, 0.05);
	// the face
	col = mix(col, vec3(0.93, 0.89, 0.8), smoothstep(0.42 + px, 0.42, r));
	col = mix(col, vec3(0.6, 0.45, 0.25), smoothstep(px * 2.0, 0.0,
			abs(r - 0.42) - 0.012));

	// ticks every 10 hPa over 270 degrees, from 950 at the bottom left
	float a = atan(uv.x, uv.y);
	float along = (a + 2.356) / 4.712; // 0-1 round the scale
	if (along > -0.005 && along < 1.005 && r > 0.33 && r < 0.39) {
		float tick = abs(fract(along * 10.0 + 0.5) - 0.5) / 10.0 * 4.712 * r;
		col = mix(col, vec3(0.15), smoothstep(0.004 + px, 0.004, tick));
	}

	// the hands
	float big = clamp((pressure - 950.0) / 100.0, 0.0, 1.0) * 4.712 - 2.356;
	float small = fract(pressure) * 6.2832;
	col = mix(col, vec3(0.1), smoothstep(0.012 + px, 0.012, hand(uv, big,
			0.33)));
	col = mix(col, vec3(0.75, 0.15, 0.1), smoothstep(0.004 + px, 0.004,
			hand(uv, small, 0.38)));
	col = mix(col, vec3(0.1), smoothstep(0.025 + px, 0.025, r));

	col = drawReadout(col, vec2(0.5 * resolution.x - 0.34 * s,
			0.5 * resolution.y - 0.62 * s), 0.11 * s, pressure, 1.0,
			vec4(32.0, 104.0, 80.0, 97.0)); // " hPa"
	gl_FragColor = vec4(col, 1.0);
}
