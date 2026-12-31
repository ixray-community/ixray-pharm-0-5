#define PHARM_HALO
#include "pharm\pixel.hlsli"

float4 main(PharmPixel I) : PHARM_TARGET
{
    float RadiusSq = dot(I.Tex.xy, I.Tex.xy);
    float Wide = exp2(-3.0 * RadiusSq);
    float Scatter = Wide * (0.18 * Wide + 0.04) * (1.0 - smoothstep(0.12, 1.0, RadiusSq));
#if defined(PHARM_DX9) && !defined(PHARM_R1)
    float SceneZ = tex2D(s_position, I.Tex.zw).z;
    Scatter *= SceneZ <= 0.0 ? 1.0 : smoothstep(0.0, 0.02, SceneZ - I.View.z);
#endif
    return float4(I.Glow * Scatter, 0.0);
}
