shader_type canvas_item;
render_mode skip_vertex_transform, unshaded;

// 🖼️ Separate floats for resolution with valid hints
uniform float target_width : hint_range(64.0, 1920.0);
uniform float target_height : hint_range(64.0, 1080.0);

// 🎨 Valid hint for color quantization
uniform float colors_per_channel : hint_range(2.0, 256.0);

// 📺 Screen texture input
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;

void fragment() {
    vec2 resolution = vec2(target_width, target_height);
    vec2 uv = floor(SCREEN_UV * resolution) / resolution;

    vec3 color = texture(screen_texture, uv).rgb;
    vec3 quantized_color = floor(color * colors_per_channel) / colors_per_channel;

    COLOR = vec4(quantized_color, 1.0);
}