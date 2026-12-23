//
//  Ripple.metal
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

#include <metal_stdlib>
#include <SwiftUI/SwiftUI_Metal.h>
using namespace metal;

/// Затухающая круговая волна от точки касания: смещает пиксели и подсвечивает гребень.
[[ stitchable ]] half4 ripple(float2 position, SwiftUI::Layer layer, float2 origin, float elapsed, float amplitude) {
    constexpr float speed = 900.0;
    constexpr float frequency = 16.0;
    constexpr float decay = 7.0;

    const float2 offset = position - origin;
    const float distance = length(offset);
    const float time = max(0.0, elapsed - distance / speed);
    const float wave = sin(frequency * time) * exp(-decay * time);
    const float2 direction = distance > 0.5 ? offset / distance : float2(0.0);

    half4 color = layer.sample(position + direction * wave * amplitude);
    color.rgb += half(wave * 0.22) * color.a;
    return color;
}
