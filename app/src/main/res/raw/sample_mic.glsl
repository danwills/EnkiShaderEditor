// Microphone Level: `micAmplitude` is how loud the microphone hears,
// from 0 to 1 - the average size of the sound wave, where 1 is as loud as
// it can record. Ordinary sounds are small numbers, so the meter shows
// decibels below that, as recording meters do: about -40 dB for talking
// nearby, -60 for a quiet room. Enki asks for the microphone the first
// time a shader uses it.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform float micAmplitude;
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
	vec2 uv = gl_FragCoord.xy / resolution;

	float db = 20.0 * log(max(micAmplitude, 1e-5)) / log(10.0);
	// the meter's span: -70 dB to 0
	float level = clamp(db / 70.0 + 1.0, 0.0, 1.0);

	vec3 col = vec3(0.04, 0.04, 0.05);
	// a column of segments, green to amber to red
	float x = (gl_FragCoord.x - 0.5 * resolution.x) / s;
	float y = (uv.y - 0.25) / 0.6;
	if (abs(x) < 0.16 && y > 0.0 && y < 1.0) {
		float seg = floor(y * 28.0) / 28.0;
		float gap = step(0.18, fract(y * 28.0));
		vec3 c = seg < 0.6 ? vec3(0.2, 0.85, 0.35) :
				seg < 0.85 ? vec3(1.0, 0.7, 0.15) : vec3(1.0, 0.2, 0.15);
		float lit = step(seg, level - 1.0 / 28.0 + 1e-4);
		col = mix(col, c * mix(0.12, 1.0, lit), gap);
	}

	col = drawReadout(col, vec2(0.5 * resolution.x - 0.26 * s, 0.1 * resolution.y),
			0.11 * s, max(db, -99.0), 0.0, vec4(32.0, 100.0, 66.0, 0.0)); // " dB"
	gl_FragColor = vec4(col, 1.0);
}
