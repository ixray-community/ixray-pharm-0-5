#define PHARM_TINT float3(0.827, 0.502, 0.388)
#define PHARM_CENTER float3(0.00727, 0.08483, -0.01302)
#define PHARM_SCALE 11.4279
#define PHARM_SPEED 1.37
#define PHARM_DYE 0.21
#define PHARM_POWER 0.33
#define PHARM_GLOSS 22.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Pulse = PharmWave(2.0 * Time - 5.0 * length(P));
    return Pulse * Pulse * (1.0 - Grain) * (0.7 + 0.3 * sin(5.0 * Time));
}
