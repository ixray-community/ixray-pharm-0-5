#define PHARM_TINT float3(0.314, 0.773, 0.992)
#define PHARM_CENTER float3(0.00354, 0.09523, 0.01596)
#define PHARM_SCALE 12.1212
#define PHARM_SPEED 1.3
#define PHARM_DYE 0.43
#define PHARM_POWER 0.41
#define PHARM_GLOSS 34.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Charge = PharmWave(5.0 * P.y - 1.8 * Time);
    return Charge * Charge * smoothstep(0.22, 0.55, Grain);
}
