shader_type canvas_item;

// 覆盖用的纹理
uniform sampler2D tex2;
// 覆盖进度，0.0 到 1.0
uniform float progress : hint_range(0.0, 1.0) = 0.0;
// 边缘过渡的平滑度。0.0 为硬边缘(类似百叶窗)，大于 0 为渐变边缘
uniform float smoothness : hint_range(0.0, 0.5) = 0.05;

void fragment() {
    // 获取 TextureRect 原本的图片颜色
    vec4 base_color = texture(TEXTURE, UV);
    // 获取 tex2 的颜色
    vec4 cover_color = texture(tex2, UV);
    
    // 防止 smoothness 为 0 时 smoothstep 出现未定义行为
    float safe_smoothness = max(smoothness, 0.001);
    
    // 计算遮罩系数
    // UV.x 范围是 0.0(左) 到 1.0(右)
    // 当 UV.x < progress 时，mask 接近 1.0 (显示 cover_color)
    // 当 UV.x > progress 时，mask 接近 0.0 (显示 base_color)
    float mask = 1.0 - smoothstep(progress - safe_smoothness, progress + safe_smoothness, UV.x);
    
    // 如果你需要完全锐利的硬边缘(没有渐变)，请注释掉上一行，使用下面这行：
    // float mask = step(UV.x, progress);
    
    // 混合输出
    COLOR = mix(base_color, cover_color, mask);
}