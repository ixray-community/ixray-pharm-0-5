#define PHARM_TINT float3(0.314, 0.839, 0.737)
#define PHARM_CENTER float3(0.00367, 0.09432, -0.00282)
#define PHARM_SCALE 10.8105
#define PHARM_SPEED 0.72
#define PHARM_DYE 0.35
#define PHARM_POWER 0.39
#define PHARM_GLOSS 31.0
#define PHARM_LIQUID 0.012
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Waves = PharmWave(11.0 * length(P.xz) - 2.0 * Time + 2.5 * P.y);
    return Waves * (0.22 + 0.78 * Rim);
}
