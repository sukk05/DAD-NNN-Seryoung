Shader "Custom/LegacyTextHydraDissolve"
{
    Properties
    {
        _MainTex ("Font Texture", 2D) = "white" {}
        _Color ("Text Color", Color) = (0.97, 0.92, 0.84, 1.0)
        _Dissolve ("Dissolve Progress", Range(0.0, 1.0)) = 0.0
        _SmearStrength ("Liquid Smear Strength", Range(0.0, 0.3)) = 0.09
        _GrainScale ("Sugar Grain Scale", Float) = 85.0
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" }
        Lighting Off
        Cull Off
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                fixed4 color : COLOR;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                fixed4 color : COLOR;
                float2 uv : TEXCOORD0;
                float3 worldPos : TEXCOORD1;
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;
            fixed4 _Color;
            float _Dissolve;
            float _SmearStrength;
            float _GrainScale;

            float4x4 _CoffeePlaneMatrix;
            float _CoffeePhase;
            float _WarpIntensity;
            float _SwirlIntensity;
            float _SwirlSpinAngle;

            // 설탕 알갱이 질감용 고주파 노이즈
            float hash21(float2 p)
            {
                p = frac(p * float2(123.34, 456.21));
                p += dot(p, p + 45.32);
                return frac(p.x * p.y);
            }

            float grainNoise(float2 uv)
            {
                float2 i = floor(uv);
                float2 f = frac(uv);
                f = f * f * (3.0 - 2.0 * f);
                float a = hash21(i);
                float b = hash21(i + float2(1.0, 0.0));
                float c = hash21(i + float2(0.0, 1.0));
                float d = hash21(i + float2(1.0, 1.0));
                return lerp(lerp(a, b, f.x), lerp(c, d, f.x), f.y);
            }

            // 2단계 설탕 결정 노이즈 (굵은 알갱이 + 미세 가루)
            float sugarCrystals(float2 uv)
            {
                float coarse = grainNoise(uv * _GrainScale);
                float fine = grainNoise(uv * (_GrainScale * 2.3) + 17.3);
                return coarse * 0.65 + fine * 0.35;
            }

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
                o.color = v.color * _Color;
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                // 1. 배경 Plane 상의 현재 픽셀 위치 계산
                float3 localPos = mul(_CoffeePlaneMatrix, float4(i.worldPos, 1.0)).xyz;
                float2 planeUV = 0.5 - localPos.xz / 10.0;
                float aspect = 110.0 / 65.0;

                // 2. coffeeShader와 동일한 소용돌이·물결 계산
                float2 st = pixelate(planeUV, 110.0, 65.0);
                float centerMask = hydraShape(st, 99.0, 0.05, 0.9, aspect);
                float twistAngle = centerMask * _SwirlIntensity * (3.2 + _SwirlSpinAngle);
                st = rotate2D(st, twistAngle, aspect);

                float curScaleAmt = lerp(0.04, 0.35, _WarpIntensity);
                float scaleNoise = snoise(float3(st * 2.0, _CoffeePhase * 0.15)) * 0.5 + 0.5;
                st = (st - 0.5) / max(1.0 + curScaleAmt * scaleNoise, 0.001) + 0.5;

                float curModAmt = lerp(0.06, 0.55, _WarpIntensity);
                float modNoise = snoise(float3(st * 4.0, _CoffeePhase * 0.25)) * 0.5 + 0.5;
                st = st + float2(modNoise, modNoise) * curModAmt;

                float n = snoise(float3(st * 3.5, _CoffeePhase * 0.18)) * 0.5 + 0.5;
                float coffeeWave = saturate((n - 0.5) * 1.3 + 0.58);

                // 3. 소용돌이 접선 + 난류 방향으로 글자 획이 물에 번지듯 다중 샘플링(Smear)
                float2 centerDir = planeUV - 0.5;
                float2 tangent = normalize(float2(-centerDir.y, centerDir.x) + 0.0001);
                float2 flowVec = (tangent * 0.7 + float2(modNoise - 0.5, scaleNoise - 0.5)) * _SmearStrength * (_Dissolve * _Dissolve);

                fixed rawAlpha = tex2D(_MainTex, i.uv).a;
                fixed a1 = tex2D(_MainTex, i.uv - flowVec * 0.35).a;
                fixed a2 = tex2D(_MainTex, i.uv - flowVec * 0.75).a;
                fixed a3 = tex2D(_MainTex, i.uv - flowVec * 1.20).a;

                // 중심 획은 진하고 바깥 번짐 꼬리는 옅은 액체 확산 알파값
                float smearedAlpha = rawAlpha * 0.45 + a1 * 0.28 + a2 * 0.17 + a3 * 0.10;

                // 4. 설탕 결정처럼 바깥쪽 가장자리부터 알갱이 단위로 부서지며 해체
                float crystals = sugarCrystals(planeUV * 2.5 + float2(_CoffeePhase * 0.05, 0.0));
                float erodeField = smearedAlpha
                                 - (1.0 - crystals) * 0.48 * smoothstep(0.0, 0.35, _Dissolve)
                                 - (1.0 - coffeeWave) * 0.25 * _Dissolve;

                float cutoff = _Dissolve * 1.12;
                float dissolvedAlpha = smoothstep(cutoff - 0.06, cutoff + 0.06, erodeField);

                // _Dissolve가 0일 땐 선명한 글자, 올라갈수록 알갱이 해체 마스크로 전환
                float finalAlpha = lerp(rawAlpha, dissolvedAlpha, smoothstep(0.0, 0.12, _Dissolve));

                // 5. 녹으면서 설탕 -> 캐러멜 -> 진한 커피색으로 서서히 물듦
                float3 caramelTone = float3(0.76, 0.50, 0.26);
                float3 darkCoffeeTone = float3(0.22, 0.11, 0.05);
                float3 meltColor = lerp(i.color.rgb, caramelTone, smoothstep(0.0, 0.55, _Dissolve));
                meltColor = lerp(meltColor, darkCoffeeTone, smoothstep(0.45, 1.0, _Dissolve));

                return fixed4(meltColor, i.color.a * finalAlpha);
            }
            ENDCG
        }
    }
}