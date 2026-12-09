// Audio Spectrum: `audioSpectrum` is a 512 x 2 texture of what the phone
// hears, laid out as ShaderToy's audio input is: the bottom row is the
// spectrum, bass on the left, and the top row the sound wave itself.
// It listens to the microphone, or to what the phone is playing - see
// Settings for which. Play some music.
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif

uniform vec2 resolution;
uniform sampler2D audioSpectrum;

void main(void) {
	vec2 uv = gl_FragCoord.xy / resolution;
	vec3 col = vec3(0.03, 0.03, 0.05);

	// the spectrum, as 64 bars along the bottom two thirds
	float bars = 64.0;
	float bar = floor(uv.x * bars);
	float level = texture2D(audioSpectrum, vec2((bar + 0.5) / bars, 0.25)).r;
	float y = uv.y / 0.62;
	float inBar = step(0.15, fract(uv.x * bars)) * step(y, level);
	vec3 hue = 0.5 + 0.5 * cos(6.2832 * (bar / bars * 0.8 + vec3(0.0, 0.33,
			0.67)));
	col = mix(col, hue * (0.4 + 0.6 * y), inBar);

	// the wave across the top third
	float wave = texture2D(audioSpectrum, vec2(uv.x, 0.75)).r;
	float wy = 0.68 + 0.28 * wave;
	// distance to the line, allowing for its slope so steep parts stay solid
	float slope = (texture2D(audioSpectrum, vec2(uv.x + 1.0 / resolution.x,
			0.75)).r - wave) * 0.28 * resolution.y;
	float d = abs(uv.y - wy) * resolution.y / sqrt(1.0 + slope * slope);
	col += vec3(0.8, 0.9, 1.0) * smoothstep(2.0, 0.5, d);
	gl_FragColor = vec4(col, 1.0);
}
