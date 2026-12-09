// Compass: `magnetic` is the magnetic field in μT along the phone's x, y
// and z axes. Lay the phone flat and the part along the screen points to
// magnetic north, so the rose turns to keep N that way. Earth's field is
// about 25 to 65 μT; bring a magnet or a speaker near and watch both jump.
// (For a compass that works however the phone is held, `orientation`
// combines this with gravity.)
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform vec3 magnetic;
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
	uv.y -= 0.08;
	float px = 1.0 / s;
	float r = length(uv);

	// turn the rose so its north lies along the field's flat part
	vec2 north = magnetic.xy / max(length(magnetic.xy), 1e-6);
	vec2 east = vec2(north.y, -north.x);
	vec2 p = vec2(dot(uv, east), dot(uv, north));

	vec3 col = vec3(0.05, 0.06, 0.06);
	col = mix(col, vec3(0.12, 0.16, 0.15), smoothstep(0.42 + px, 0.42, r));
	col = mix(col, vec3(0.5, 0.6, 0.55), smoothstep(px * 2.0, 0.0,
			abs(r - 0.42)));

	// ticks every 30 degrees
	float a = atan(p.x, p.y);
	float tick = abs(fract(a / 0.5236 + 0.5) - 0.5) * 0.5236 * r;
	if (r > 0.37 && r < 0.4) {
		col = mix(col, vec3(0.6, 0.7, 0.65), smoothstep(0.004 + px, 0.004, tick));
	}

	// the needle: red half north, pale half south
	float w = 0.045 * (1.0 - abs(p.y) / 0.3);
	if (abs(p.x) < w && abs(p.y) < 0.3) {
		col = p.y > 0.0 ? vec3(0.85, 0.2, 0.15) : vec3(0.8, 0.82, 0.8);
	}
	col = mix(col, vec3(0.2), smoothstep(0.02 + px, 0.02, r));

	// N, E, S and W, upright on the phone
	for (int i = 0; i < 4; i++) {
		vec2 dirI = i == 0 ? north : i == 1 ? east : i == 2 ? -north : -east;
		vec2 q = (uv - dirI * 0.3) / 0.09 + 0.5;
		float code = i == 0 ? 78.0 : i == 1 ? 69.0 : i == 2 ? 83.0 : 87.0;
		col = mix(col, i == 0 ? vec3(1.0, 0.35, 0.25) : vec3(0.9),
				glyph(code, vec2(0.5 + (q.x - 0.5) * 0.5, q.y)));
	}

	col = drawReadout(col, vec2(0.5 * resolution.x - 0.27 * s,
			0.5 * resolution.y - 0.62 * s), 0.11 * s, length(magnetic), 0.0,
			vec4(32.0, 181.0, 84.0, 0.0)); // " μT"
	gl_FragColor = vec4(col, 1.0);
}
