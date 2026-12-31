#define PHARM_TINT float3(0.439, 0.753, 0.941)
#define PHARM_CENTER float3(-0.00150, 0.10373, 0.00102)
#define PHARM_SCALE 9.3017
#define PHARM_SPEED 0.42
#define PHARM_DYE 0.39
#define PHARM_POWER 0.32
#define PHARM_GLOSS 43.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float3 Axis = float3(cos(Time), 0.3, sin(Time));
    return PharmLine(dot(P, Axis), 0.08) * (0.4 + Grain);
}
