// Rotation Vector: `rotationVector` is how the phone is turned in the
// world, from the gyroscope, accelerometer and compass together: the x, y
// and z of a quaternion, whose fourth part is worked out below. The cube
// stays put in the world - red faces point east and west, green north and
// south, blue up and down - so as you turn the phone, you look round it.
// The number is how far the phone is turned from lying flat facing north.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform vec3 rotationVector;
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

// v turned by the quaternion (q, w): from the phone's axes to the world's.
vec3 turn(vec3 v, vec3 q, float w) {
	vec3 t = 2.0 * cross(q, v);
	return v + w * t + cross(q, t);
}

void main(void) {
	float s = min(resolution.x, resolution.y);
	vec2 uv = (gl_FragCoord.xy - 0.5 * resolution) / s;
	uv.y -= 0.08;

	vec3 q = rotationVector;
	float w = sqrt(max(0.0, 1.0 - dot(q, q)));

	// a camera behind the screen, looking through it, turned into the world
	vec3 eye = turn(vec3(0.0, 0.0, 4.0), q, w);
	vec3 dir = turn(normalize(vec3(uv, -1.6)), q, w);

	vec3 col = vec3(0.05, 0.05, 0.07) + 0.05 * vec3(uv.y + 0.5);
	// the cube: where the ray meets each pair of faces, the box is in all three
	vec3 inv = 1.0 / dir;
	vec3 t0 = (-vec3(0.6) - eye) * inv;
	vec3 t1 = (vec3(0.6) - eye) * inv;
	vec3 tn = min(t0, t1);
	vec3 tf = max(t0, t1);
	float tin = max(max(tn.x, tn.y), tn.z);
	float tout = min(min(tf.x, tf.y), tf.z);
	if (tin < tout && tin > 0.0) {
		vec3 n = tin == tn.x ? vec3(-sign(dir.x), 0.0, 0.0) :
				tin == tn.y ? vec3(0.0, -sign(dir.y), 0.0) :
				vec3(0.0, 0.0, -sign(dir.z));
		vec3 face = abs(n.x) > 0.5 ? vec3(0.85, 0.25, 0.2) :
				abs(n.y) > 0.5 ? vec3(0.25, 0.75, 0.35) : vec3(0.25, 0.4, 0.9);
		// the far face of each pair (west, south, down) darker
		face *= dot(n, vec3(1.0)) > 0.0 ? 1.0 : 0.55;
		vec3 p = eye + dir * tin;
		// a border round each face
		vec3 e = abs(p) / 0.6;
		float edge = smoothstep(0.92, 0.95, (e.x + e.y + e.z - max(e.x, max(e.y,
				e.z))) - min(e.x, min(e.y, e.z)));
		col = mix(face, vec3(0.95), edge * 0.7);
	}

	float angle = degrees(2.0 * acos(clamp(w, -1.0, 1.0)));
	col = drawReadout(col, vec2(0.5 * resolution.x - 0.16 * s,
			0.5 * resolution.y - 0.62 * s), 0.11 * s, angle, 0.0,
			vec4(176.0, 0.0, 0.0, 0.0)); // "°"
	gl_FragColor = vec4(col, 1.0);
}
