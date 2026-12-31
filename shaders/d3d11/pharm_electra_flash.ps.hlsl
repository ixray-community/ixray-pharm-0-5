#define PHARM_TINT float3(0.506, 0.698, 1.000)
#define PHARM_CENTER float3(0.00000, 0.08137, 0.00000)
#define PHARM_SCALE 12.4999
#define PHARM_SPEED 1.47
#define PHARM_DYE 0.51
#define PHARM_POWER 0.65
#define PHARM_GLOSS 61.0
#include "pharm\surface.hlsli"

float PharmPattern(float3 P, float Time, float Rim, float Grain)
{
    float Arc = P.x + 0.17 * sin(6.0 * P.y + Time) + 0.046 * sin(19.0 * P.y - 3.0 * Time);
    return 0.11 + PharmLine(Arc, 0.029) * smoothstep(0.62, 1.0, sin(Time));
}
