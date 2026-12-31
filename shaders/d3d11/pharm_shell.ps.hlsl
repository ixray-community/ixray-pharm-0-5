#define PHARM_TINT float3(0.635, 0.894, 0.933)
#define PHARM_CENTER float3(0.00000, 0.08618, 0.00000)
#define PHARM_SCALE 11.1400
#define PHARM_SPEED 0.62
#define PHARM_DYE 0.22
#define PHARM_POWER 0.18
#define PHARM_GLOSS 58.0
#define PHARM_LIQUID 0.007
#define PHARM_SHELL
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    return Rim * PharmWave(Time + P.y * 9.0);
}
