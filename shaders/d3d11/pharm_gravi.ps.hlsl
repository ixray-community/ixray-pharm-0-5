#define PHARM_TINT float3(0.835, 0.847, 0.557)
#define PHARM_CENTER float3(0.00015, 0.10464, -0.01014)
#define PHARM_SCALE 11.4279
#define PHARM_SPEED 0.81
#define PHARM_DYE 0.29
#define PHARM_POWER 0.34
#define PHARM_GLOSS 23.0
#define PHARM_GLASS
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Field = PharmWave(13.0 * length(P * float3(1.0, 0.65, 1.0)) + Time);
    return Field * (Rim + 0.18);
}
