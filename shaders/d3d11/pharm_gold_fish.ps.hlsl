#define PHARM_TINT float3(1.000, 0.749, 0.314)
#define PHARM_CENTER float3(0.00359, 0.08899, -0.00040)
#define PHARM_SCALE 11.1112
#define PHARM_SPEED 0.76
#define PHARM_DYE 0.44
#define PHARM_POWER 0.46
#define PHARM_GLOSS 65.0
#define PHARM_LIQUID 0.007
#define PHARM_GLASS
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Facet = PharmWave(8.0 * P.x - 5.0 * P.z + Time + 1.7 * sin(P.y * 5.0));
    return Facet * Facet * (0.2 + 0.8 * Grain);
}
