#define PHARM_TINT float3(0.953, 0.835, 0.639)
#define PHARM_CENTER float3(0.00098, 0.09417, -0.00156)
#define PHARM_SCALE 9.7552
#define PHARM_SPEED 0.67
#define PHARM_DYE 0.31
#define PHARM_POWER 0.31
#define PHARM_GLOSS 18.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Twist = dot(P.xz, float2(cos(Time + 3.0 * P.y), sin(Time + 3.0 * P.y)));
    return PharmLine(Twist, 0.11) * (1.0 - Grain);
}
