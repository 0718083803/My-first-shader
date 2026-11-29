void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
  vec2 uv = fragCoord / iResolution.xy;

  vec3 neonPink = vec3(1.0, 0.1, 0.6);
  vec3 electricPurple = vec3(0.5, 0.0, 0.9);
  vec3 deepNight = vec3(0.02, 0.02, 0.1);

  float t = iTime * 1.5;

  float bend = sin(uv.x * 12.0 + t) * 0.04 + cos(uv.y * 6.0 - t * 0.5) * 0.03;
  float h = uv.y + bend;

  vec3 col = mix(neonPink, electricPurple, smoothstep(0.0, 0.6, h));
  col = mix(col, deepNight, smoothstep(0.3, 1.0, h));

  float stripes = 0.8 + 0.2 * sin(h * 80.0 + t * 4.0);
  col *= mix(stripes, 1.0, h);

  col *= 1.0 - 0.5 * length(uv - 0.5);

  fragColor = vec4(col, 1.0);
}