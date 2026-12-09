// Light Meter: `light` is the ambient light level in lux, from the light
// sensor (usually next to the front camera). Cover it with a finger, or
// hold the phone up to a lamp. Moonlight is under 1 lux, a living room
// about 100, an office about 500, and daylight 10,000 or more - so the
// sky here follows its logarithm, much as eyes do.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform float light;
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

	// 0 at 1 lux or less, 1 at 10,000 lux
	float level = clamp(log(max(light, 1.0)) / log(10000.0), 0.0, 1.0);

	vec3 col = mix(vec3(0.01, 0.015, 0.05), vec3(0.35, 0.6, 0.95), level);
	col = mix(col, vec3(0.95, 0.8, 0.55), 0.35 * smoothstep(0.0, 0.6,
			-uv.y) * level);

	// the sun grows and brightens with the light
	vec2 c = vec2(0.0, 0.18);
	float r = length(uv - c);
	float size = 0.06 + 0.16 * level;
	float sun = smoothstep(size, size - 0.006, r);
	float glow = 0.02 * level / (0.01 + max(r - size, 0.0) * 4.0);
	col += vec3(1.0, 0.92, 0.7) * (sun * (0.3 + 0.7 * level) + glow * 0.3);

	// a scale along the bottom: one tick per power of ten, 1 to 10,000
	float y = gl_FragCoord.y / s;
	float x = (gl_FragCoord.x / resolution.x - 0.1) / 0.8;
	if (y > 0.08 && y < 0.11 && x > -0.01 && x < 1.01) {
		float tick = step(abs(fract(x * 4.0 + 0.5) - 0.5), 0.01 * 4.0 / 0.8 *
				s / resolution.x);
		col = mix(col, vec3(1.0), 0.35 + 0.65 * tick);
	}
	// where the light is on it
	vec2 at = vec2((0.1 + 0.8 * level) * resolution.x, 0.14 * s);
	float marker = smoothstep(0.018 * s, 0.014 * s, length(gl_FragCoord.xy - at));
	col = mix(col, vec3(1.0, 0.8, 0.3), marker);

	col = drawReadout(col, vec2(0.5 * resolution.x - 0.26 * s, 0.2 * s),
			0.12 * s, light, 0.0, vec4(32.0, 108.0, 117.0, 120.0)); // " lux"
	gl_FragColor = vec4(col, 1.0);
}
