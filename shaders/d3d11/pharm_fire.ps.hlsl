#define PHARM_TINT float3(1.000, 0.427, 0.157)
#define PHARM_CENTER float3(0.00000, 0.10342, 0.00000)
#define PHARM_SCALE 11.0334
#define PHARM_SPEED 1.4
#define PHARM_DYE 0.42
#define PHARM_POWER 0.59
#define PHARM_GLOSS 34.0
#define PHARM_LIQUID 0.018
#define PHARM_GLASS
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Plume = PharmWave(10.0 * P.y - 2.2 * Time + 3.0 * sin(5.0 * P.x + Time) + P.z);
    return (0.2 + 0.8 * Plume) * saturate(0.8 - P.y * 0.5);
}
