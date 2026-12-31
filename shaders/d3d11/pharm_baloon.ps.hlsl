#define PHARM_TINT float3(0.306, 0.859, 0.667)
#define PHARM_CENTER float3(0.00339, 0.08428, 0.00011)
#define PHARM_SCALE 11.4279
#define PHARM_SPEED 0.59
#define PHARM_DYE 0.36
#define PHARM_POWER 0.42
#define PHARM_GLOSS 71.0
#define PHARM_LIQUID 0.013
#define PHARM_GLASS
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Meniscus = P.y + 0.09 * sin(P.x * 4.0 + Time) + 0.05 * sin(4.0 * P.z - Time);
    return 0.54 * PharmLine(Meniscus, 0.045) + 0.25 * (1.0 - smoothstep(-0.7, 0.0, Meniscus)) + 0.25 * Rim;
}
