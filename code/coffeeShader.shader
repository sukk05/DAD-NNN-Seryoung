Shader "Custom/coffeeShader"
{
    Properties
    {
        _MainNoiseScale ("Main Noise Scale", Float) = 3.5
        _MainNoiseSpeed ("Main Noise Speed Ratio", Float) = 0.18

        _ModNoiseScale ("Modulate Noise Scale", Float) = 4.0
        _ModNoiseSpeed ("Modulate Noise Speed Ratio", Float) = 0.25
        _MaxModAmount ("Max Modulate Warp", Float) = 0.55

        _ScaleNoiseScale ("Scale Noise Scale", Float) = 2.0
        _ScaleNoiseSpeed ("Scale Noise Speed Ratio", Float) = 0.15
        _MaxScaleAmount ("Max Scale Warp", Float) = 0.35

        _RotShapeSides ("Swirl Shape Sides", Float) = 99.0
        _RotShapeRadius ("Swirl Shape Radius", Float) = 0.05
        _RotShapeSmooth ("Swirl Shape Smoothing", Float) = 0.9

        _Contrast ("Contrast", Float) = 1.3
        _Brightness ("Brightness", Float) = 0.08
        _PixelateX ("Grid Columns (X)", Float) = 110.0
        _PixelateY ("Grid Rows (Y)", Float) = 65.0
        _DotSides ("Dot Sides", Float) = 99.0
        _DotRadius ("Dot Radius", Float) = 0.0
        _DotSmooth ("Dot Smoothing", Float) = 0.95

        _Thresh ("Threshold", Float) = 0.55
        _ThreshTol ("Threshold Tolerance", Float) = 0.15
        _TintColor ("Tint Color", Color) = (0.68, 0.45, 0.24, 1.0)
        _AddSolidColor ("Add Solid Color", Color) = (0.12, 0.06, 0.03, 1.0)
    }

    SubShader
    {
        Tags { "RenderType"="Opaque" "Queue"="Geometry" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };

            float _MainNoiseScale;
            float _MainNoiseSpeed;
            float _ModNoiseScale;
            float _ModNoiseSpeed;
            float _MaxModAmount;
            float _ScaleNoiseScale;
            float _ScaleNoiseSpeed;
            float _MaxScaleAmount;
            float _RotShapeSides;
            float _RotShapeRadius;
            float _RotShapeSmooth;
            float _Contrast;
            float _Brightness;
            float _PixelateX;
            float _PixelateY;
            float _DotSides;
            float _DotRadius;
            float _DotSmooth;
            float _Thresh;
            float _ThreshTol;
            float4 _TintColor;
            float4 _AddSolidColor;

            float _CoffeePhase;
            float _WarpIntensity;
            float _SwirlTwist;
            float _CenterSpin;
            float _SwirlBlend;

            float3 mod289(float3 x) { return x - floor(x * (1.0 / 289.0)) * 289.0; }
            float4 mod289(float4 x) { return x - floor(x * (1.0 / 289.0)) * 289.0; }
            float4 permute(float4 x) { return mod289(((x * 34.0) + 1.0) * x); }
            float4 taylorInvSqrt(float4 r) { return 1.79284291400159 - 0.85373472095314 * r; }

            float snoise(float3 v)
            {
                const float2 C = float2(1.0 / 6.0, 1.0 / 3.0);
                const float4 D = float4(0.0, 0.5, 1.0, 2.0);
                float3 i  = floor(v + dot(v, C.yyy));
                float3 x0 = v - i + dot(i, C.xxx);
                float3 g = step(x0.yzx, x0.xyz);
                float3 l = 1.0 - g;
                float3 i1 = min(g.xyz, l.zxy);
                float3 i2 = max(g.xyz, l.zxy);
                float3 x1 = x0 - i1 + C.xxx;
                float3 x2 = x0 - i2 + C.yyy;
                float3 x3 = x0 - D.yyy;
                i = mod289(i);
                float4 p = permute(permute(permute(
                            i.z + float4(0.0, i1.z, i2.z, 1.0))
                          + i.y + float4(0.0, i1.y, i2.y, 1.0))
                          + i.x + float4(0.0, i1.x, i2.x, 1.0));
                float n_ = 0.142857142857;
                float3 ns = n_ * D.wyz - D.xzx;
                float4 j = p - 49.0 * floor(p * ns.z * ns.z);
                float4 x_ = floor(j * ns.z);
                float4 y_ = floor(j - 7.0 * x_);
                float4 x = x_ * ns.x + ns.yyyy;
                float4 y = y_ * ns.x + ns.yyyy;
                float4 h = 1.0 - abs(x) - abs(y);
                float4 b0 = float4(x.xy, y.xy);
                float4 b1 = float4(x.zw, y.zw);
                float4 s0 = floor(b0) * 2.0 + 1.0;
                float4 s1 = floor(b1) * 2.0 + 1.0;
                float4 sh = -step(h, float4(0.0, 0.0, 0.0, 0.0));
                float4 a0 = b0.xzyw + s0.xzyw * sh.xxyy;
                float4 a1 = b1.xzyw + s1.xzyw * sh.zzww;
                float3 p0 = float3(a0.xy, h.x);
                float3 p1 = float3(a0.zw, h.y);
                float3 p2 = float3(a1.xy, h.z);
                float3 p3 = float3(a1.zw, h.w);
                float4 norm = taylorInvSqrt(float4(dot(p0, p0), dot(p1, p1), dot(p2, p2), dot(p3, p3)));
                p0 *= norm.x; p1 *= norm.y; p2 *= norm.z; p3 *= norm.w;
                float4 m = max(0.6 - float4(dot(x0, x0), dot(x1, x1), dot(x2, x2), dot(x3, x3)), 0.0);
                m = m * m;
                return 42.0 * dot(m * m, float4(dot(p0, x0), dot(p1, x1), dot(p2, x2), dot(p3, x3)));
            }

            float hydraNoise(float2 uv, float scale, float speedRatio)
            {
                return snoise(float3(uv * scale, _CoffeePhase * speedRatio)) * 0.5 + 0.5;
            }

            float2 pixelate(float2 uv, float px, float py)
            {
                float2 grid = max(float2(px, py), float2(1.0, 1.0));
                return (floor(uv * grid) + 0.5) / grid;
            }

            float2 rotate2D(float2 uv, float angle, float aspect)
            {
                uv -= 0.5;
                uv.x *= aspect;
                float s = sin(angle), c = cos(angle);
                uv = float2(uv.x * c - uv.y * s, uv.x * s + uv.y * c);
                uv.x /= aspect;
                return uv + 0.5;
            }

            float hydraShape(float2 uv, float sides, float radius, float smoothing, float aspect)
            {
                float2 st = uv * 2.0 - 1.0;
                st.x *= aspect;
                float a = atan2(st.x, st.y) + 3.14159265359;
                float r = 6.28318530718 / max(sides, 1.0);
                float d = cos(floor(0.5 + a / r) * r - a) * length(st);
                return 1.0 - smoothstep(radius, radius + smoothing, d);
            }

            v2f vert(appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                float2 uv = i.uv;
                float aspect = _PixelateX / max(_PixelateY, 1.0);
                float2 st = pixelate(uv, _PixelateX, _PixelateY);

                float curScaleAmt = lerp(0.08, _MaxScaleAmount, _WarpIntensity);
                float scaleNoise = hydraNoise(st, _ScaleNoiseScale, _ScaleNoiseSpeed);
                float factor = max(1.0 + curScaleAmt * scaleNoise, 0.001);

                float curModAmt = lerp(0.12, _MaxModAmount, _WarpIntensity);
                float modNoise = hydraNoise(st, _ModNoiseScale, _ModNoiseSpeed);
                float2 modOffset = float2(modNoise, modNoise) * curModAmt;

                // 1. 평상시 잔잔한 수면
                float2 stCalm = (st - 0.5) / factor + 0.5 + modOffset;
                float nCalm = hydraNoise(stCalm, _MainNoiseScale, _MainNoiseSpeed);

                // 2. 중앙부(centerMask)만 나선으로 꼬이면서 실제로 돌아가는 회오리 수면
                float centerMask = hydraShape(st, _RotShapeSides, _RotShapeRadius, _RotShapeSmooth, aspect);
                float2 stSwirl = rotate2D(st, centerMask * (_SwirlTwist + _CenterSpin), aspect);
                stSwirl = (stSwirl - 0.5) / factor + 0.5 + modOffset;
                float nSwirl = hydraNoise(stSwirl, _MainNoiseScale, _MainNoiseSpeed);

                // 복귀 시 역재생 없이 자연스럽게 잔잔한 수면으로 전환
                float n = lerp(nCalm, nSwirl, _SwirlBlend);
                float val = (n - 0.5) * _Contrast + 0.5 + _Brightness;

                float2 dotUV = frac(uv * float2(_PixelateX, _PixelateY));
                val += hydraShape(dotUV, _DotSides, _DotRadius, _DotSmooth, 1.0);

                float th = smoothstep(_Thresh - _ThreshTol, _Thresh + _ThreshTol, val);
                float3 col = th * _TintColor.rgb + _AddSolidColor.rgb;

                return fixed4(saturate(col), 1.0);
            }
            ENDCG
        }
    }
}