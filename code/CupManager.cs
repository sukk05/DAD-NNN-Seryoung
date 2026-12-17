using System.Collections.Generic;
using UnityEngine;

public class CupManager : MonoBehaviour
{
    [Header("1. 연결할 프리팹")]
    public GameObject letterPrefab;

    [Header("2. 컵 입구(화면 아래) 생성 및 퍼짐 설정")]
    public float cupRimY = -4.3f;
    public float cupRimSpreadX = 3.2f;
    public float surfaceRangeX = 6.2f;
    public float surfaceRangeY = 3.1f;
    public float travelDuration = 0.5f;

    [Header("3. 마이크 및 무음 감지 회오리 설정")]
    public float micThreshold = 0.03f;
    public float spawnInterval = 0.2f;
    public float silenceTimeToSwirl = 2.5f;
    public int warpReferenceCount = 15;
    public int safetyMaxPieces = 60;

    [Header("4. 시간차 회오리 및 쿨타임 설정")]
    public float swirlSpeed = 68f;
    public float gatherStrength = 0.34f;
    public float maxStaggerDelay = 2.2f;
    public float individualMeltDuration = 3.0f;
    public float cooldownDuration = 3.5f;

    [Header("5. 수면 움직임 속도 및 중앙 회오리 강도")]
    public float calmSpeed = 0.45f;
    public float activeSpeed = 1.05f;
    public float maxSwirlTwist = 3.2f;
    public float centerSpinSpeed = 1.6f;

    [Header("6. 글자 색상 (설탕 -> 크레마 -> 에스프레소)")]
    public Color sugarStartColor  = new Color(0.95f, 0.89f, 0.79f, 0.92f);
    public Color cremaMidColor    = new Color(0.76f, 0.50f, 0.26f, 0.62f);
    public Color espressoEndColor = new Color(0.14f, 0.07f, 0.035f, 0.0f);

    private string[] unicodeGlyphs = {
    "§", "¶", "¤", "※", "†", "‡", "‖", "¦", "‹", "›", "′", "″",
    
    "~", "≈", "∼", "∿", "⌇", "^", "ˆ", "ˇ", "˜", "⁄", "∖", "–",
    
    "∆", "∇", "◊", "◇", "△", "▽", "○", "◦", "◌", "∘", "∙", "•",
    
    "♪", "♫", "♭", "♮" };

    [Header("7. 소멸 효과음")]
    public AudioClip dissolveSound;
    [Range(0f, 1f)] public float soundVolume = 0.8f;

private AudioSource audioSource;

    private class GlyphPiece
    {
        public GameObject obj;
        public TextMesh textMesh;
        public Vector3 startPos;
        public Vector3 targetPos;
        public Vector3 baseScale;
        public float spawnTime;
        public float arcCurveX;
        public float randomOffset;
        public Vector2 driftDir;

        public float swirlStartDelay;
        public int trailSpawnedCount;
    }

    private class DissolveTrail
    {
        public GameObject obj;
        public TextMesh textMesh;
        public Vector3 startScale;
        public float spawnTime;
        public float lifeTime;
    }

    private List<GlyphPiece> pieces = new List<GlyphPiece>();
    private List<DissolveTrail> trails = new List<DissolveTrail>();

    private AudioClip micClip;
    private string micName;

    private bool isSwirling = false;
    private float lastSpawnTime = 0f;
    private float lastSoundTime = 0f;
    private float swirlElapsedTime = 0f;
    private float cooldownTimer = 0f;

    private float currentPhase = 0f;
    private float currentSpeed;
    private float speedVel = 0f;

    private float currentWarp = 0f;
    private float warpVel = 0f;

    private float currentTwist = 0f;
    private float twistVel = 0f;

    private float swirlBlend = 0f;
    private float blendVel = 0f;
    private float centerSpin = 0f;

    void Start()
    {
        
        currentSpeed = calmSpeed;
        audioSource = gameObject.AddComponent<AudioSource>();
        audioSource.playOnAwake = false;

        if (Microphone.devices.Length > 0)
        {
            micName = Microphone.devices[0];
            micClip = Microphone.Start(micName, true, 1, 44100);
        }

        //현장에서 조절해 저장한 값이 있으면 불러오기
        micThreshold = PlayerPrefs.GetFloat("SavedMicThreshold", micThreshold);
    }

    void Update()
    {
         // 현장에서 위/아래 화살표로 민감도(micThreshold) 실시간 조절 및 자동 저장
        if (Input.GetKeyDown(KeyCode.UpArrow))
        {
            micThreshold = Mathf.Clamp(micThreshold + 0.005f, 0.005f, 0.5f);
            PlayerPrefs.SetFloat("SavedMicThreshold", micThreshold);
            PlayerPrefs.Save();
        }
        if (Input.GetKeyDown(KeyCode.DownArrow))
        {
            micThreshold = Mathf.Clamp(micThreshold - 0.005f, 0.005f, 0.5f);
            PlayerPrefs.SetFloat("SavedMicThreshold", micThreshold);
            PlayerPrefs.Save();
        }
        
        float vol = GetMicVolume();
        bool isSpeaking = (vol > micThreshold) || Input.GetKey(KeyCode.Space);;

        if (cooldownTimer > 0f)
        {
            cooldownTimer -= Time.deltaTime;
        }

        // 1. 대기 상태이고 쿨타임이 끝났을 때 소리 감지 및 무음 시간 체크
        if (!isSwirling && cooldownTimer <= 0f)
        {
            if (isSpeaking)
            {
                lastSoundTime = Time.time;

                if (Time.time - lastSpawnTime > spawnInterval && pieces.Count < safetyMaxPieces)
                {
                    SpawnPiece();
                    lastSpawnTime = Time.time;
                }
            }
            else if (pieces.Count > 0 && (Time.time - lastSoundTime >= silenceTimeToSwirl))
            {
                StartStaggeredSwirl();
            }
        }

        // 2. 배경 coffeeShader 상태 업데이트
        float fillRatio = Mathf.Clamp01((float)pieces.Count / Mathf.Max(1, warpReferenceCount));
        float targetWarp = isSwirling ? 1.0f : fillRatio;
        float targetSpeed = isSwirling ? activeSpeed : calmSpeed;
        float targetTwist = isSwirling ? maxSwirlTwist : 0f;
        float targetBlend = isSwirling ? 1.0f : 0.0f;

        currentWarp = Mathf.SmoothDamp(currentWarp, targetWarp, ref warpVel, 1.3f);
        currentSpeed = Mathf.SmoothDamp(currentSpeed, targetSpeed, ref speedVel, 1.1f);
        currentTwist = Mathf.SmoothDamp(currentTwist, targetTwist, ref twistVel, isSwirling ? 1.1f : 1.5f);
        swirlBlend = Mathf.SmoothDamp(swirlBlend, targetBlend, ref blendVel, isSwirling ? 1.0f : 1.4f);

        currentPhase += Time.deltaTime * currentSpeed;

        if (isSwirling)
        {
            centerSpin += Time.deltaTime * centerSpinSpeed;
        }
        else if (swirlBlend > 0.005f)
        {
            // 소멸 종료 후에도 역회전 없이 같은 방향으로 흘러가며 잔잔해짐
            centerSpin += Time.deltaTime * (centerSpinSpeed * 0.55f);
        }
        else
        {
            swirlBlend = 0f;
            currentTwist = 0f;
            centerSpin = 0f;
        }

        Shader.SetGlobalFloat("_CoffeePhase", currentPhase);
        Shader.SetGlobalFloat("_WarpIntensity", currentWarp);
        Shader.SetGlobalFloat("_SwirlTwist", currentTwist);
        Shader.SetGlobalFloat("_CenterSpin", centerSpin);
        Shader.SetGlobalFloat("_SwirlBlend", swirlBlend);

        // 3. 글자 움직임 및 개별 시간차 소멸 처리
        if (!isSwirling)
        {
            for (int i = 0; i < pieces.Count; i++)
            {
                UpdateFloatingPiece(pieces[i], 1.0f);
            }
        }
        else
        {
            swirlElapsedTime += Time.deltaTime;

            for (int i = pieces.Count - 1; i >= 0; i--)
            {
                GlyphPiece p = pieces[i];

                if (swirlElapsedTime < p.swirlStartDelay)
                {
                    UpdateFloatingPiece(p, 1.3f);
                    continue;
                }

                float localAge = swirlElapsedTime - p.swirlStartDelay;
                float t = Mathf.Clamp01(localAge / individualMeltDuration);
                float easeIn = t * t;
                float smoothRamp = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01(t * 1.6f));

                float dist = p.obj.transform.position.magnitude;
                float vortexFactor = Mathf.Clamp(2.6f / (dist + 0.9f), 0.7f, 2.3f);
                float angleStep = swirlSpeed * vortexFactor * (0.2f + 0.8f * smoothRamp) * Time.deltaTime;

                p.obj.transform.RotateAround(Vector3.zero, Vector3.forward, -angleStep);
                p.obj.transform.Rotate(0, 0, -angleStep * 0.45f);

                float inwardPull = Mathf.Lerp(0.06f, gatherStrength, easeIn);
                p.obj.transform.position = Vector3.Lerp(p.obj.transform.position, Vector3.zero, inwardPull * Time.deltaTime);

                p.obj.transform.localScale = Vector3.Lerp(p.baseScale, p.baseScale * 0.80f, Mathf.SmoothStep(0f, 1f, t));

                // 색상이 크레마 -> 커피 바탕색으로 물들면서 투명도도 연속적으로 자연스럽게 스며듦
                if (p.textMesh != null)
                {
                    Color targetCoffee = (t < 0.4f)
                        ? Color.Lerp(sugarStartColor, cremaMidColor, t / 0.4f)
                        : Color.Lerp(cremaMidColor, espressoEndColor, Mathf.SmoothStep(0f, 1f, (t - 0.4f) / 0.6f));

                    float alphaFade = Mathf.Pow(1f - t, 1.35f);
                    targetCoffee.a = sugarStartColor.a * alphaFade;
                    p.textMesh.color = targetCoffee;
                }

                if (p.trailSpawnedCount == 0 && t > 0.22f)
                {
                    SpawnDissolveTrail(p, 1.1f);
                    p.trailSpawnedCount = 1;
                }
                else if (p.trailSpawnedCount == 1 && t > 0.50f)
                {
                    SpawnDissolveTrail(p, 1.3f);
                    p.trailSpawnedCount = 2;
                }

                if (t >= 1f)
                {
                    Destroy(p.obj);
                    pieces.RemoveAt(i);
                }
            }

            if (pieces.Count == 0)
            {
                isSwirling = false;
                cooldownTimer = cooldownDuration;
            }
        }

        UpdateDissolveTrails();
        if (Input.GetKeyDown(KeyCode.D)) showDebugHUD = !showDebugHUD;
    }

    void StartStaggeredSwirl()
    {
        isSwirling = true;
        swirlElapsedTime = 0f;

        if (dissolveSound != null && audioSource != null)
        {
        audioSource.PlayOneShot(dissolveSound, soundVolume);
        }

        float maxRadius = Mathf.Max(surfaceRangeX, surfaceRangeY);

        for (int i = 0; i < pieces.Count; i++)
        {
            GlyphPiece p = pieces[i];
            float distFromCenter = p.obj.transform.position.magnitude;
            float normalizedDist = Mathf.Clamp01(distFromCenter / maxRadius);

            p.swirlStartDelay = Mathf.Pow(normalizedDist, 1.15f) * maxStaggerDelay + Random.Range(0f, 0.25f);
            p.trailSpawnedCount = 0;
        }
    }

    void UpdateFloatingPiece(GlyphPiece p, float agitation)
    {
        float age = Time.time - p.spawnTime;

        if (age < travelDuration)
        {
            // 붕뜨는 풍선 오버슈트 없이 수면 위에 차분하게 착지하는 모션
            float t = Mathf.Clamp01(age / travelDuration);
            float easeOut = 1f - Mathf.Pow(1f - t, 3f);

            Vector3 pos = Vector3.Lerp(p.startPos, p.targetPos, easeOut);
            pos.x += Mathf.Sin(t * Mathf.PI) * (p.arcCurveX * 0.45f);

            p.obj.transform.position = pos;
            p.obj.transform.localScale = Vector3.Lerp(p.baseScale * 0.78f, p.baseScale, easeOut);
            p.obj.transform.Rotate(0, 0, -(1f - easeOut) * 90f * Time.deltaTime);

            if (p.textMesh != null)
            {
                Color c = sugarStartColor;
                c.a = Mathf.Clamp01(t * 5f) * sugarStartColor.a;
                p.textMesh.color = c;
            }
        }
        else
        {
            // 수면 안착 후 과하게 떠다니지 않고 표면 장력 위에 차분히 자리 잡음
            p.obj.transform.localScale = p.baseScale;
            if (p.textMesh != null) p.textMesh.color = sugarStartColor;

            float floatAmp = Mathf.Lerp(0.0008f, 0.0022f, currentWarp) * agitation;
            Vector3 drift = new Vector3(
                p.driftDir.x * 0.025f * Time.deltaTime + Mathf.Cos(Time.time * 1.1f + p.randomOffset) * floatAmp,
                p.driftDir.y * 0.025f * Time.deltaTime + Mathf.Sin(Time.time * 1.3f + p.randomOffset) * floatAmp,
                0f
            );
            p.obj.transform.position += drift;
            p.obj.transform.Rotate(0, 0, Mathf.Sin(Time.time + p.randomOffset) * 5f * agitation * Time.deltaTime);
        }

       
    }

    void SpawnDissolveTrail(GlyphPiece source, float lifeTime)
    {
        if (source.textMesh == null) return;

        GameObject trailObj = Instantiate(letterPrefab, source.obj.transform.position, source.obj.transform.rotation);
        trailObj.transform.localScale = source.obj.transform.localScale * 1.03f;

        Rigidbody2D rb = trailObj.GetComponent<Rigidbody2D>();
        if (rb != null) Destroy(rb);

        TextMesh tm = trailObj.GetComponent<TextMesh>();
        if (tm != null)
        {
            tm.text = source.textMesh.text;
            Color c = cremaMidColor;
            c.a = 0.22f;
            tm.color = c;
        }

        trails.Add(new DissolveTrail
        {
            obj = trailObj,
            textMesh = tm,
            startScale = trailObj.transform.localScale,
            spawnTime = Time.time,
            lifeTime = lifeTime
        });
    }

    void UpdateDissolveTrails()
    {
        for (int i = trails.Count - 1; i >= 0; i--)
        {
            DissolveTrail tr = trails[i];
            float t = (Time.time - tr.spawnTime) / tr.lifeTime;

            if (t >= 1f)
            {
                Destroy(tr.obj);
                trails.RemoveAt(i);
            }
            else
            {
                tr.obj.transform.localScale = tr.startScale * (1f + 0.14f * t);
                tr.obj.transform.RotateAround(Vector3.zero, Vector3.forward, -18f * Time.deltaTime);

                if (tr.textMesh != null)
                {
                    Color startC = cremaMidColor;
                    startC.a = 0.22f;
                    tr.textMesh.color = Color.Lerp(startC, espressoEndColor, Mathf.SmoothStep(0f, 1f, t));
                }
            }
        }
    }

    void SpawnPiece()
    {
        float startX = Random.Range(-cupRimSpreadX, cupRimSpreadX);
        float rimCurveY = cupRimY + (startX * startX) * 0.05f;
        Vector3 startPos = new Vector3(startX, rimCurveY, 0f);

        Vector2 randDir = Random.insideUnitCircle.normalized;
        float randRadius = Random.Range(0.02f, 1.0f);
        Vector3 targetPos = new Vector3(
            randDir.x * randRadius * surfaceRangeX,
            randDir.y * randRadius * surfaceRangeY,
            0f
        );

        Quaternion randomRot = Quaternion.Euler(0, 0, Random.Range(0f, 360f));
        GameObject newObj = Instantiate(letterPrefab, startPos, randomRot);

        Vector3 baseScale = newObj.transform.localScale * Random.Range(0.8f, 1.85f);
        newObj.transform.localScale = baseScale * 0.78f;

        TextMesh tm = newObj.GetComponent<TextMesh>();
        if (tm != null)
        {
            tm.text = unicodeGlyphs[Random.Range(0, unicodeGlyphs.Length)];
            Color c = sugarStartColor;
            c.a = 0f;
            tm.color = c;
        }

        pieces.Add(new GlyphPiece
        {
            obj = newObj,
            textMesh = tm,
            startPos = startPos,
            targetPos = targetPos,
            baseScale = baseScale,
            spawnTime = Time.time,
            arcCurveX = Random.Range(-1.0f, 1.0f),
            randomOffset = Random.Range(0f, 100f),
            driftDir = (targetPos - startPos).normalized * Random.Range(0.2f, 0.5f)
        });
    }

    float GetMicVolume()
    {
        if (micClip == null) return 0f;
        int sampleSize = 128;
        float[] samples = new float[sampleSize];
        int micPos = Microphone.GetPosition(micName) - (sampleSize + 1);
        if (micPos < 0) return 0f;

        micClip.GetData(samples, micPos);
        float maxVol = 0f;
        for (int i = 0; i < sampleSize; i++)
        {
            float wavePeak = Mathf.Abs(samples[i]);
            if (maxVol < wavePeak) maxVol = wavePeak;
        }
        return maxVol;
    }

   private bool showDebugHUD = false;

    void OnGUI()
    {
        if (!showDebugHUD) return;

        GUIStyle style = new GUIStyle(GUI.skin.box);
        style.fontSize = 22;
        style.alignment = TextAnchor.MiddleLeft;
        style.normal.textColor = Color.white;

        GUI.Box(new Rect(20, 20, 560, 80),
            $"  Volume actuel: {GetMicVolume():F3}   |   Seuil(↑/↓): {micThreshold:F3}\n  (Press D)",
            style);
    }
}