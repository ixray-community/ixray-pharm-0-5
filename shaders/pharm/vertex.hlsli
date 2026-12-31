#include "common.hlsli"
#include "skin.hlsli"

struct PharmVertex
{
#ifdef PHARM_DX9
    float4 Position : POSITION;
#else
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

#if defined(PHARM_HALO) && !defined(PHARM_DX9)
#ifdef FROXEL_FOG
#include "volumetric_fog.hlsli"
#endif

float PharmVisibility(float2 Pixel, float ViewZ, float Radius)
{
    float Depth = s_position.Load(int3(Pixel, 0)).x;
    float SceneZ = -m_P._34 / max(m_P._33 - Depth, 1e-6);
    return smoothstep(0.0, 0.12 * Radius, SceneZ - ViewZ);
}
#endif

PharmVertex PharmTransform(v_model V)
{
#ifdef PHARM_R1
    float4 P = V.pos;
    float3 N = V.norm;
#else
    float4 P = V.P;
    float3 N = V.N;
#endif
    PharmVertex O;
    O.Position = mul(m_WVP, P);
#ifndef PHARM_HALO
    O.Model = P.xyz;
#endif
    O.Normal = mul((float3x3)m_WV, N);
    O.View = mul(m_WV, P);
    O.Tex.xy = V.tc;
#ifdef PHARM_UI
    O.Tex.zw = float2(1.0, 1.0);
#else
    float3 World = mul(m_W, P);
#ifdef PHARM_R1
    O.Tex.z = calc_fogging(float4(World, 1.0));
#elif defined(PHARM_DX9)
    O.Tex.z = calc_fogging(World);
#else
    O.Tex.z = 1.0 - calc_fogging(World);
    O.Position.xy += m_taa_jitter.xy * O.Position.w;
#endif
    O.Tex.w = 0.0;
#endif
#ifdef PHARM_HALO
    float Radius = abs(V.tc.x);
    float Hue = abs(V.tc.y);
    float2 Extent = Radius * float2(m_P._11, m_P._22);
    float Strength = O.Tex.z * smoothstep(Radius, 2.0 * Radius, O.View.z);
    Strength *= 0.94 + 0.06 * sin(timers.x * (0.62 + 0.43 * Hue) + 12.0 * Hue);
    float3 Spectrum = abs(frac(Hue + float3(0.0, 2.0 / 3.0, 1.0 / 3.0)) * 6.0 - 3.0);
    float3 Tint = lerp(0.46, 1.0, saturate(Spectrum - 1.0));
#ifdef PHARM_DX9
#ifndef PHARM_R1
    float4 Source = mul(m_texgen, P);
    O.Tex.zw = Source.xy / max(Source.w, 0.001);
#endif
    O.Glow = Tint * (0.050 * Strength);
#else
    float2 Scale = pos_decompression_params2.xy / max(O.Position.w, 0.001);
    float2 Center = 0.5 * pos_decompression_params2.xy + O.Position.xy * float2(0.5, -0.5) * Scale;
    float2 Delta = 0.033 * Extent * Scale;
    float2 Diagonal = float2(Delta.x, -Delta.y);
    float Visible = PharmVisibility(Center - Delta, O.View.z, Radius) + PharmVisibility(Center + Delta, O.View.z, Radius)
                  + PharmVisibility(Center - Diagonal, O.View.z, Radius) + PharmVisibility(Center + Diagonal, O.View.z, Radius);
    Strength *= 0.25 * Visible;
#ifdef FROXEL_FOG
    Strength *= FogAt(Center, O.View.z).a;
#endif
    O.Glow = GammaToLinear(Tint) * (0.016 * Strength);
#endif
    O.Tex.xy = sign(V.tc);
    O.Position.xy += O.Tex.xy * Extent;
#endif
    return O;
}

#ifdef SKIN_NONE
PharmVertex main(v_model V) { return PharmTransform(V); }
#elif defined(SKIN_0)
PharmVertex main(v_model_skinned_0 V) { return PharmTransform(skinning_0(V)); }
#elif defined(SKIN_1)
PharmVertex main(v_model_skinned_1 V) { return PharmTransform(skinning_1(V)); }
#elif defined(SKIN_2)
PharmVertex main(v_model_skinned_2 V) { return PharmTransform(skinning_2(V)); }
#elif defined(SKIN_3)
PharmVertex main(v_model_skinned_3 V) { return PharmTransform(skinning_3(V)); }
#elif defined(SKIN_4)
PharmVertex main(v_model_skinned_4 V) { return PharmTransform(skinning_4(V)); }
#endif
