#include "pharm\pixel.hlsli"

float4 main(PharmPixel I) : PHARM_TARGET
{
    float3 N = PharmUnit(I.Normal);
    float2 Wave = sin(I.Model.yz * 31.0 + I.Model.zx * 17.0 + timers.x * float2(1.1, -1.4));
    float2 Shift = (0.052 * N.xy + 0.021 * Wave) * saturate(2.5 / max(I.View.z, 0.1));
    return float4(127.0 / 255.0 + Shift, 0.0, 0.24 * I.Tex.z);
}
