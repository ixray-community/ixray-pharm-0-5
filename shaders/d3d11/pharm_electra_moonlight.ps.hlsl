#define PHARM_TINT float3(0.651, 0.671, 1.000)
#define PHARM_CENTER float3(0.00000, 0.09143, -0.00036)
#define PHARM_SCALE 10.3164
#define PHARM_SPEED 0.41
#define PHARM_DYE 0.31
#define PHARM_POWER 0.52
#define PHARM_GLOSS 68.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Phase = dot(P.xz, float2(sin(Time), cos(Time))) + 0.22 * P.y;
    return 0.12 + 0.64 * smoothstep(-0.35, 0.8, Phase) * (1.0 - Rim);
}
