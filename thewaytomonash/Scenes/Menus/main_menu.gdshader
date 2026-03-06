shader_type canvas_item;

uniform vec2 uv_scale = vec2(1.2, 1.0);  // How many times to tile texture
uniform vec2 uv_offset = vec2(0.0, 0.0); // Scroll offset

void fragment() {
    vec2 uv = (UV * uv_scale) + uv_offset;
    COLOR = texture(TEXTURE, fract(uv));
}
