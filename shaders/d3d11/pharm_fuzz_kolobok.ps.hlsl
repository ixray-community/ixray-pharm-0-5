#define PHARM_TINT float3(0.761, 0.808, 0.365)
#define PHARM_CENTER float3(0.00177, 0.10103, -0.00136)
#define PHARM_SCALE 9.7559
#define PHARM_SPEED 0.6
#define PHARM_DYE 0.41
#define PHARM_POWER 0.31
#define PHARM_GLOSS 18.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Bloom = PharmWave(6.0 * length(P.xz) + 3.0 * P.y - Time);
    return Bloom * smoothstep(0.24, 0.76, Grain);
}
