#define PHARM_TINT float3(0.706, 0.329, 0.235)
#define PHARM_CENTER float3(0.00637, 0.06903, -0.00460)
#define PHARM_SCALE 10.8104
#define PHARM_SPEED 0.86
#define PHARM_DYE 0.29
#define PHARM_POWER 0.27
#define PHARM_GLOSS 15.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Vein = sin(P.y * 8.0 + sin(P.x * 7.0 + P.z * 3.0));
    return PharmLine(Vein, 0.1) * PharmWave(Time * 2.0);
}
