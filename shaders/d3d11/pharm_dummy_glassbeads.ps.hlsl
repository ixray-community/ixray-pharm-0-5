#define PHARM_TINT float3(1.000, 0.361, 0.212)
#define PHARM_CENTER float3(-0.00618, 0.05018, 0.00010)
#define PHARM_SCALE 8.3332
#define PHARM_SPEED 1.23
#define PHARM_DYE 0.43
#define PHARM_POWER 0.46
#define PHARM_GLOSS 37.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Ember = PharmWave(4.0 * P.x - Time);
    return Ember * Ember * (0.35 + 0.65 * Rim);
}
