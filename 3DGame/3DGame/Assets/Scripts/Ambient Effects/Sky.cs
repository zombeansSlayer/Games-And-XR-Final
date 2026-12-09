using UnityEngine;

public class Sky : MonoBehaviour
{
    [Header("Game Timer")]
    public float totalGameTime = 300f;

    [Header("Sun")]
    public Light sun;

    [Header("Sky Colors")]
    public Color dayColor = Color.white;
    public Color sunsetColor = new Color(1f, 0.25f, 0.05f);
    public Color nightColor = new Color(0.08f, 0.1f, 0.25f);

    [Header("Transition Timing")]
    [Range(0f, 1f)]
    public float sunsetStart = 0.5f;

    [Range(0f, 1f)]
    public float nightStart = 0.8f;

    [Header("Lighting")]
    public float dayIntensity = 1.2f;
    public float sunsetIntensity = 0.7f;
    public float nightIntensity = 0.1f;

    private Material skyboxMaterial;
    private GameManager gameManager;

    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        skyboxMaterial = RenderSettings.skybox;
    }

    void Update()
    {
        float progress = 1f - ((totalGameTime - gameManager.dayClock) / totalGameTime);

        UpdateEnvironment(progress);
    }

    void UpdateEnvironment(float progress)
    {
        Color currentColor;
        float currentIntensity;

        if (progress < sunsetStart)
        {
            float t = progress / sunsetStart;

            currentColor = Color.Lerp(dayColor, sunsetColor, t * 0.15f);
            currentIntensity = dayIntensity;
        }
        else if (progress < nightStart)
        {
            float t = Mathf.InverseLerp(
                sunsetStart, nightStart, progress);

            t = Mathf.SmoothStep(0f, 1f, t);

            currentColor = Color.Lerp(dayColor, sunsetColor, t);
            currentIntensity = Mathf.Lerp(
                dayIntensity, sunsetIntensity, t);
        }
        else
        {
            float t = Mathf.InverseLerp(
                nightStart, 1f, progress);

            t = Mathf.SmoothStep(0f, 1f, t);

            currentColor = Color.Lerp(
                sunsetColor, nightColor, t);

            currentIntensity = Mathf.Lerp(
                sunsetIntensity, nightIntensity, t);
        }

        // Update skybox
        if (skyboxMaterial != null)
        {
            skyboxMaterial.SetColor("_SkyTint", currentColor);
        }

        // Update sun
        if (sun != null)
        {
            sun.intensity = currentIntensity;

            float sunAngle = Mathf.Lerp(25f, 100f, progress);

            sun.transform.rotation = Quaternion.Euler(
                sunAngle, 170f, 0f);

            sun.color = Color.Lerp(
                Color.white,
                sunsetColor,
                Mathf.Clamp01(progress * 2f)
            );

            if (progress > nightStart)
            {
                sun.intensity = Mathf.Lerp(
                    sunsetIntensity, 0f,
                    Mathf.InverseLerp(nightStart, 1f, progress)
                );
            }
        }

        // Ambient lighting
        float ambientIntensity;

        if (progress < sunsetStart)
        {
            ambientIntensity = 1f;
        }
        else if (progress < nightStart)
        {
            float t = Mathf.InverseLerp(
                sunsetStart, nightStart, progress
            );

            ambientIntensity = Mathf.Lerp(1f, 0.7f, t);
        }
        else
        {
            float t = Mathf.InverseLerp(
                nightStart, 1f, progress
            );

            ambientIntensity = Mathf.Lerp(0.7f, 0.15f, t);
        }

        RenderSettings.ambientIntensity = ambientIntensity;
    }
}