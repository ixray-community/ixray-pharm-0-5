#define PHARM_TINT float3(0.576, 0.522, 0.925)
#define PHARM_CENTER float3(0.00000, 0.10038, 0.00000)
#define PHARM_SCALE 11.3677
#define PHARM_SPEED 0.82
#define PHARM_DYE 0.35
#define PHARM_POWER 0.48
#define PHARM_GLOSS 36.0
#define PHARM_LIQUID 0.008
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Breath = PharmWave(Time * 1.7);
    return (0.22 + 0.78 * Breath) * (1.0 - 0.75 * Rim);
}
