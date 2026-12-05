precision mediump float;
varying vec2 v_texcoord;
uniform sampler2D tex;
void main() {
    vec4 scene = texture2D(tex, v_texcoord);
    vec2 offset = v_texcoord - 0.5;
    float vignette = 1.0 - 0.13 * dot(offset, offset);
    float scan = 0.992 + 0.008 * cos(gl_FragCoord.y * 3.14159);
    gl_FragColor = vec4(scene.rgb * vignette * scan, scene.a);
}
