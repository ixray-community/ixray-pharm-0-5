#include "pharm\pixel.hlsli"
#ifdef PHARM_DX9
#include "shared\ui_icon.hlsli"
#else
uniform float4 ui_icon_light;
uniform float4 ui_icon_direction;
#ifdef FROXEL_FOG
#include "volumetric_fog.hlsli"
#endif
#endif

float PharmPattern(float3 P, float Time, float Rim, float Grain);

float4 main(PharmPixel I) : PHARM_TARGET
{
    float3 N = PharmUnit(I.Normal);
    float3 V = -PharmUnit(I.View);
    float Rim = 1.0 - saturate(abs(dot(N, V)));
    Rim *= Rim;
    float Icon = I.Tex.w;
    float Time = timers.x * PHARM_SPEED * lerp(1.0, 0.24, Icon);
    float3 P = (I.Model - PHARM_CENTER) * PHARM_SCALE;
    float2 UV = I.Tex.xy;
#ifdef PHARM_LIQUID
    UV += PHARM_LIQUID * sin(P.yz * 4.0 + P.zx * 2.0 + float2(Time, -Time));
#endif
#ifdef PHARM_DX9
    float4 Albedo = tex2D(s_base, UV);
#else
    float4 Albedo = s_base.Sample(smp_base, UV);
#endif
    float Grain = dot(Albedo.rgb, float3(0.299, 0.587, 0.114));
    float Pattern = PharmPattern(P, Time, Rim, Grain);
    float3 Dye = PHARM_TINT;
    float3 Base = lerp(Albedo.rgb, Grain * Dye, PHARM_DYE);
    float3 Sun = -mul((float3x3)m_V, L_sun_dir_w);
    float3 Light = PharmUnit(lerp(Sun, -ui_icon_direction.xyz, Icon));
    float Key = saturate(dot(N, Light));
    float Specular = pow(saturate(dot(N, PharmUnit(Light + V))), PHARM_GLOSS);
    float3 Ambient = 0.28 + 0.32 * saturate(L_hemi_color.rgb + L_ambient.rgb);
    float3 Diffuse = Ambient + (0.12 + 0.26 * saturate(L_sun_color)) * Key;
    float3 Lit = Base * lerp(Diffuse, 0.46 * ui_icon_light.w + 0.58 * Key, Icon);
    Lit += Specular * lerp(0.18, 0.29, Icon) * lerp(1.0, Dye, 0.35);
    float Veil = PharmWave(2.6 * P.y + 1.4 * P.x - 0.83 * Time);
    float Glow = 0.12 + 0.10 * Veil + 0.23 * Rim + Pattern * (PHARM_POWER * 1.16);
    Lit += Dye * Glow * (0.71 + 0.42 * Grain) * lerp(0.72, 0.78, Icon);
    Lit *= lerp(float3(1.0, 1.0, 1.0), ui_icon_light.rgb, Icon);
    float Alpha = 1.0;
#ifdef PHARM_SHELL
    Alpha = (0.11 + 0.39 * Rim + Pattern * 0.12) * (1.0 - Icon * 0.45);
#elif defined(PHARM_GLASS)
    Alpha = lerp(0.79 + 0.19 * Rim, 1.0, Icon);
#endif
#ifdef PHARM_DX9
    Lit = lerp(fog_color.rgb, Lit, I.Tex.z);
    return float4(Lit, Alpha) * lerp(float4(1.0, 1.0, 1.0, 1.0), ui_static_color, Icon);
#else
    Lit = GammaToLinear(lerp(fog_color.rgb, Lit, I.Tex.z));
#ifdef FROXEL_FOG
    if (Icon < 0.5)
    {
        float4 Fog = FogLayer(I.Position, I.View.z);
        Lit = Fog.rgb + Fog.a * Lit;
    }
#endif
    return float4(Lit, Alpha);
#endif
}
