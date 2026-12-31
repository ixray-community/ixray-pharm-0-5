#define PHARM_TINT float3(0.937, 0.851, 0.612)
#define PHARM_CENTER float3(0.01318, 0.12363, 0.00725)
#define PHARM_SCALE 8.6954
#define PHARM_SPEED 0.64
#define PHARM_DYE 0.27
#define PHARM_POWER 0.47
#define PHARM_GLOSS 44.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float2 Axis = float2(cos(Time), sin(Time));
    float North = PharmLine(dot(P.xz, Axis), 0.06);
    return North * smoothstep(0.0, 0.38, length(P.xz)) + 0.21 * Rim;
}
