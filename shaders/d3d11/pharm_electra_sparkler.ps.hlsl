#define PHARM_TINT float3(0.494, 0.863, 0.980)
#define PHARM_CENTER float3(0.00094, 0.08958, -0.00149)
#define PHARM_SCALE 10.2555
#define PHARM_SPEED 1.69
#define PHARM_DYE 0.34
#define PHARM_POWER 0.45
#define PHARM_GLOSS 41.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Flicker = PharmWave(dot(P, float3(12.0, 16.0, 6.0)) - Time * 3.0);
    return Flicker * Flicker * smoothstep(0.42, 0.78, Grain);
}
