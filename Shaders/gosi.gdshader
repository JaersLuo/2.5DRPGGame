shader_type canvas_item;

// Godot 4 必须使用 hint_screen_texture 来捕获当前屏幕画面
// filter_linear_mipmap 允许我们在采样时利用 Mipmap 进行平滑过渡
uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;

// 模糊强度参数，可在编辑器面板中实时调节
uniform float blur_amount : hint_range(0.0, 5.0) = 2.0;

void fragment() {
    // 使用 textureLod 采样屏幕，通过提升 lod 级别（即读取更模糊的 Mipmap）来实现模糊
    vec4 color = textureLod(screen_texture, SCREEN_UV, blur_amount);
    COLOR = color;
}