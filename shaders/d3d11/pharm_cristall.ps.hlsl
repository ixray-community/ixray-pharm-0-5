#define PHARM_TINT float3(0.976, 0.565, 0.329)
#define PHARM_CENTER float3(-0.00232, 0.10503, 0.01053)
#define PHARM_SCALE 9.5243
#define PHARM_SPEED 0.37
#define PHARM_DYE 0.23
#define PHARM_POWER 0.35
#define PHARM_GLOSS 63.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Core = PharmLine(length(P.xz) - 0.24 - 0.07 * sin(Time), 0.12);
    return Core * saturate(1.0 - P.y * P.y);
}
