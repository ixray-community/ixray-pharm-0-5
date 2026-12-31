#define PHARM_TINT float3(0.592, 0.549, 0.980)
#define PHARM_CENTER float3(0.00194, 0.11089, -0.00149)
#define PHARM_SCALE 8.8887
#define PHARM_SPEED 0.54
#define PHARM_DYE 0.49
#define PHARM_POWER 0.4
#define PHARM_GLOSS 51.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Pulse = PharmWave(2.0 * Time + 2.5 * P.y);
    return Pulse * (0.15 + 0.85 * smoothstep(0.38, 0.86, Grain)) + 0.12 * Rim;
}
