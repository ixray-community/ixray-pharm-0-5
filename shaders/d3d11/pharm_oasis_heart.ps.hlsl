#define PHARM_TINT float3(0.392, 0.925, 0.706)
#define PHARM_CENTER float3(0.04148, 0.07332, 0.08799)
#define PHARM_SCALE 7.9996
#define PHARM_SPEED 1.15
#define PHARM_DYE 0.23
#define PHARM_POWER 0.48
#define PHARM_GLOSS 28.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Beat = PharmWave(8.0 * P.y - Time * 2.1 + 1.7 * sin(P.z * 5.0));
    return Beat * Beat * (0.14 + 0.86 * Grain);
}
