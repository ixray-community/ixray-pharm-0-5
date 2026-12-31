#define PHARM_TINT float3(1.000, 0.365, 0.125)
#define PHARM_CENTER float3(0.00228, 0.11244, -0.00021)
#define PHARM_SCALE 12.1210
#define PHARM_SPEED 1.06
#define PHARM_DYE 0.46
#define PHARM_POWER 0.51
#define PHARM_GLOSS 28.0
#define PHARM_LIQUID 0.015
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Flow = PharmWave(7.0 * P.y - Time + 2.5 * sin(P.x * 5.0 + P.z * 3.0 + Time));
    return Flow * (0.38 + 0.62 * Grain);
}
