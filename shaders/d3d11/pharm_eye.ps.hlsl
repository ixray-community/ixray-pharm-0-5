#define PHARM_TINT float3(1.000, 0.525, 0.263)
#define PHARM_CENTER float3(-0.00452, 0.04177, -0.00452)
#define PHARM_SCALE 10.2559
#define PHARM_SPEED 0.8
#define PHARM_DYE 0.29
#define PHARM_POWER 0.41
#define PHARM_GLOSS 46.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Focus = 0.26 + 0.07 * sin(Time) + 0.03 * sin(Time * 2.7);
    return PharmLine(length(P.xy) - Focus, 0.06) * saturate(0.7 - P.z);
}
