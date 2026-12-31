#define PHARM_TINT float3(0.529, 0.929, 0.914)
#define PHARM_CENTER float3(0.00185, 0.10596, -0.00143)
#define PHARM_SCALE 9.3022
#define PHARM_SPEED 0.53
#define PHARM_DYE 0.62
#define PHARM_POWER 0.43
#define PHARM_GLOSS 72.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float3 Fold = abs(P);
    float Glint = PharmWave(14.0 * max(Fold.x, max(Fold.y, Fold.z)) - Time * 1.5);
    return Glint * Glint * (0.24 + 0.76 * Rim);
}
