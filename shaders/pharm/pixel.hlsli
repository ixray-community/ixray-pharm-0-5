#include "common.hlsli"

#ifdef PHARM_DX9
#define PHARM_TARGET COLOR
#else
#define PHARM_TARGET SV_Target
#endif

struct PharmPixel
{
#ifndef PHARM_DX9
    float4 Position : SV_POSITION;
#endif
    float4 Tex : TEXCOORD0;
#ifdef PHARM_HALO
    float3 Glow : TEXCOORD1;
#else
    float3 Model : TEXCOORD1;
#endif
    float3 Normal : TEXCOORD2;
    float3 View : TEXCOORD3;
};

float3 PharmUnit(float3 V)
{
    return V * rsqrt(max(dot(V, V), 1e-12));
}

float PharmWave(float Phase)
{
    return 0.5 + 0.5 * sin(Phase) * saturate(1.0 - 0.25 * fwidth(Phase));
}

float PharmLine(float X, float Width)
{
    float Filter = max(fwidth(X), 0.001);
    return (1.0 - smoothstep(Width, Width + Filter, abs(X))) * saturate(Width / Filter);
}
