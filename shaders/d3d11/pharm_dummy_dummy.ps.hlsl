#define PHARM_TINT float3(0.478, 0.839, 0.855)
#define PHARM_CENTER float3(0.00000, 0.09012, 0.00000)
#define PHARM_SCALE 11.1117
#define PHARM_SPEED 0.92
#define PHARM_DYE 0.37
#define PHARM_POWER 0.38
#define PHARM_GLOSS 54.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Beat = PharmWave(Time * 2.4);
    return PharmLine(abs(P.y) - Beat * 0.66, 0.06) * (1.0 - Beat * 0.68);
}
