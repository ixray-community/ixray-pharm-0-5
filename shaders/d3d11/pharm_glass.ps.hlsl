#define PHARM_TINT float3(0.769, 0.980, 0.502)
#define PHARM_CENTER float3(0.00000, 0.07883, 0.00000)
#define PHARM_SCALE 12.9031
#define PHARM_SPEED 0.9
#define PHARM_DYE 0.45
#define PHARM_POWER 0.52
#define PHARM_GLOSS 48.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Spark = PharmWave(8.0 * P.x + 5.0 * P.z + Time) * PharmWave(6.0 * P.y - 1.5 * Time);
    return 0.19 + 0.81 * Spark * Spark;
}
