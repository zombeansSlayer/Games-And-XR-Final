using UnityEngine;
using UnityEngine.InputSystem;
using TMPro;
using System;
using Unity.VisualScripting;
using System.Collections.Generic;
using UnityEngine.UI;

public class GUN : MonoBehaviour // This script was going to be a gun script, but became the manager of the boat section.
{
    public GameObject mainCam;
    [HideInInspector] public GameObject fish;
    public GameObject spear;
    public GameObject crankAnchor;
    [SerializeField] private Vector3 cranchorOffset;
    private List<GameObject> reelButton = new List<GameObject> { };
    public List<GameObject> fishPrefabs = new List<GameObject>();
    public GameObject spearPrefab;
    public GameObject reelButtonPrefab;
    public GameObject reelButtonPrefabCT;
    public GameObject rippleSpawnerPrefab;
    public GameObject handPrefab;
    public GameObject circleSplashPrefab;
    public GameObject caughtScreenPrefab;
    public GameObject sparkParticlesPrefab;

    public GameObject rightClickGraphic;
    public GameObject scrollGraphic;
    public GameObject exitToMarketConfirm;
    public GameObject returnInteractGraphic;
    public ControllerMenuNav menuNav;
    private GameObject rippleSpawner;
    private GameObject hand;
    private GameObject circleSplash;
    private GameObject caughtScreen;
    private GameObject sparkParticles;

    [SerializeField] private Transform shootDir;
    public Transform spearBasePos;
    public TextMeshProUGUI caughtText;
    public Animator fishFinderAnim;
    public Animator screenShakeAnim;
    public Animator crankAnim;
    public float baseButtonChance;
    int caught = 0;

    public int reelingThreshold;
    [HideInInspector] public bool aiming;
    private float reelTimer;
    private float reelButtonBuffer = 1;
    private float fishRespawnTimer = 8;
    private float reelInputBufferCT = 0.5f;
    public float shotSpeed;
    public bool atWheel = false;
    public bool reeling;
    private float zoomVariable;
    private bool usingController;
    GameObject spearProjectile;
    private Animator gunAnim;
    Rigidbody spearRigidbody;

    private GameManager gameManager;
    private AudioManager audioManager;
    private ControlsManager controlsManager;

    private void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        audioManager = GameObject.FindWithTag("Audio Manager").GetComponent<AudioManager>();
        controlsManager = GameObject.FindWithTag("Controls Manager").GetComponent<ControlsManager>();

        gameManager.LoadData();

        if (mainCam == null)
            mainCam = Camera.current.gameObject;

        zoomVariable = gameManager.FOVVariable - 20;

        gunAnim = gameObject.GetComponent<Animator>();

        if (gameManager.location <= 0)
        {
            gameManager.location = 1;
        }

        caught = gameManager.currentCaught;
        fishRespawnTimer = 10 - (gameManager.itemsLevel[2] * 2);
    }

    private void Update()
    {
        usingController = controlsManager.usingController;
        if (gameManager.paused){
            if (Cursor.visible == false) gameManager.CursorLock(false);
            return;
        }

        Camera cam = mainCam.GetComponent<Camera>();

        if (exitToMarketConfirm.activeInHierarchy && Cursor.visible == false)
        {
            gameManager.CursorLock(false);
        }


        if (!reeling)
        {
            aiming = controlsManager.aim.ReadValue<float>() > 0;
            gunAnim.SetBool("Aim", aiming);

            if (aiming && controlsManager.fire.WasPressedThisFrame() && spearProjectile == null)
            {
                ShootGun();
            }
            if (!aiming && controlsManager.fire.WasPressedThisFrame() && !atWheel && !Cursor.visible)
            {
                if (returnInteractGraphic.activeInHierarchy) returnInteractGraphic.SetActive(false);
                rightClickGraphic.SetActive(true);
            }
            else if (!aiming && atWheel && caughtScreen == null)
            {
                if (!returnInteractGraphic.activeInHierarchy) returnInteractGraphic.SetActive(true);
                if (controlsManager.fire.WasPressedThisFrame() || controlsManager.interact.WasPressedThisFrame())
                {
                    exitToMarketConfirm.SetActive(true);
                    menuNav.SelectNewMenu(exitToMarketConfirm);
                }
            }
            else if (returnInteractGraphic.activeInHierarchy) returnInteractGraphic.SetActive(false);

            if (usingController && exitToMarketConfirm.activeInHierarchy)
            {
                if (controlsManager.A.WasPressedThisFrame())
                {
                    Button button = exitToMarketConfirm.transform.GetChild(1).gameObject.GetComponent<Button>();
                    button.onClick.Invoke();
                }
                else if (controlsManager.B.WasPressedThisFrame())
                {
                    Button button = exitToMarketConfirm.transform.GetChild(2).gameObject.GetComponent<Button>();
                    button.onClick.Invoke();
                }
            }

            if (aiming && spearProjectile == null)
            {
                audioManager.scoping = true;

                gameObject.transform.localPosition = new Vector3(0, -0.43f, 0.54f);
                gameObject.transform.localEulerAngles = new Vector3(0, 180, 0);
                rightClickGraphic.SetActive(false);

                cam.fieldOfView = Mathf.Clamp(cam.fieldOfView - 30 * Time.deltaTime, zoomVariable, gameManager.FOVVariable);
            }
            else if (!aiming || spearProjectile != null)
            {
                audioManager.scoping = false;

                cam.fieldOfView = Mathf.Clamp(cam.fieldOfView + 30 * Time.deltaTime, zoomVariable, gameManager.FOVVariable);
            }

            if (fish == null)
            {
                fishRespawnTimer -= Time.deltaTime;
            }
            if (fishRespawnTimer <= 0)
            {
                SpawnFish();
                fishRespawnTimer = 10 - (gameManager.itemsLevel[2] * 2);
                if (fishRespawnTimer <= 0)
                    fishRespawnTimer = 0.01f;
            }

            if (caughtScreen != null && usingController && controlsManager.A.WasPressedThisFrame())
                caughtScreen.GetComponent<Animator>().SetTrigger("Pressed");

            caughtText.text = $"Caught: {caught} ";
        }

        if (reeling)
        {
            crankAnim.SetBool("Cranking", reelTimer > 0);
            crankAnim.SetBool("buttons", reelButton.Count > 0);

            Animator handAnim = null;
            Animator handAncAnim = null;

            if (hand != null)
            {
                handAnim = hand.transform.GetChild(0).gameObject.GetComponent<Animator>();
                handAncAnim = hand.GetComponent<Animator>();
                handAncAnim.SetBool("Cranking", reelTimer > 0);
                handAncAnim.SetBool("buttons", reelButton.Count > 0);
            }

            if (fish == null)
            {
                reeling = false;
                crankAnim.SetBool("Reeling", reeling);
                return;
            }
            for (int i = 0; i < reelButton.Count; i++)
            {
                if (reelButton[i] == null)
                {
                    reelButton.RemoveAt(i);
                }
            }
            float strength = fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().sizeModifier / ((gameManager.itemsLevel[1] / 1.5f) + 1f);

            if (spearProjectile != null)
                spearProjectile.transform.position = fish.transform.GetChild(0).position;

            float lastFrameReelTimer = reelTimer;
            reelTimer -= Time.deltaTime;

            if (reelButton.Count == 0)
                reelButtonBuffer -= Time.deltaTime * strength;

            if (reelButton.Count == 0) scrollGraphic.SetActive(true);
            else if (reelButton.Count > 0)
            {
                scrollGraphic.SetActive(false);

                if (usingController)
                {
                    reelInputBufferCT -= Time.deltaTime;
                    ReelButton buttonScript = reelButton[0].GetComponent<ReelButton>();
                    if (controlsManager.A.WasPressedThisFrame() && reelInputBufferCT <= 0)
                    {
                        if (buttonScript.inputIndex == 0)
                        {
                            reelButton[0].GetComponent<Button>().onClick.Invoke();
                            reelButton.RemoveAt(0);
                        }
                        else
                        {
                            reelInputBufferCT = 0.5f;
                        }
                    }
                    else if (controlsManager.B.WasPressedThisFrame() && reelInputBufferCT <= 0)
                    {
                        if (buttonScript.inputIndex == 1)
                        {
                            reelButton[0].GetComponent<Button>().onClick.Invoke();
                            reelButton.RemoveAt(0);
                        }
                        else
                        {
                            reelInputBufferCT = 0.5f;
                        }
                    }
                    else if (controlsManager.X.WasPressedThisFrame() && reelInputBufferCT <= 0)
                    {
                        if (buttonScript.inputIndex == 2)
                        {
                            reelButton[0].GetComponent<Button>().onClick.Invoke();
                            reelButton.RemoveAt(0);
                        }
                        else
                        {
                            reelInputBufferCT = 0.5f;
                        }
                    }
                    else if (controlsManager.Y.WasPressedThisFrame() && reelInputBufferCT <= 0)
                    {
                        if (buttonScript.inputIndex == 3)
                        {
                            reelButton[0].GetComponent<Button>().onClick.Invoke();
                            reelButton.RemoveAt(0);
                        }
                        else
                        {
                            reelInputBufferCT = 0.5f;
                        }
                    }
                }
            }

            if (controlsManager.reel.WasPressedThisFrame() && reelButton.Count == 0 && reelTimer > 0 
                || controlsManager.reel.WasPressedThisFrame() && reelButton.Count == 0 && reelTimer < -0.75f)
            {
                if (reelTimer < -0.75f)
                {
                    if (handAncAnim != null)
                        handAncAnim.enabled = false;
                    audioManager.PlayAudio(9);
                    audioManager.ChangeAudioVolume(17, -0.3f);
                }
                reelTimer = 0.5f;
            }

            if (reelTimer < -0.75f)
            {
                fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().reelModifier = -1 * strength;
            }
            else if (reelTimer <= 0)
            {
                fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().reelModifier = -3 * strength;
                if (lastFrameReelTimer > 0)
                {
                    audioManager.PauseAudio(9);
                    audioManager.PlayAudio(10);
                    audioManager.PlayAudio(11);
                    audioManager.ChangeAudioVolume(17, 0.3f);
                    handAncAnim.enabled = true;
                    handAncAnim.SetTrigger("Let Go Start");
                    handAnim.SetTrigger("Release");
                }
            }
            else if (reelTimer > 0)
            {
                fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().reelModifier = 1f / strength;

                Vector3 targetPosition =
    crankAnchor.transform.parent.position;

                if (hand != null)
                {
                    hand.transform.position = targetPosition;

                    hand.transform.localPosition += cranchorOffset;
                }
            }



            if (fish.transform.position.y >= 0f)
            {
                catchFish();
            }
        }
    }
    private void FixedUpdate()
    {
        if (gameManager.paused)
        {
            if (spearProjectile != null)
                spearRigidbody.linearVelocity = Vector3.zero;
            return;
        }

        if (spearProjectile != null && !reeling) // Spear projectile logic
        {
            SpearHitDetect spearHit = spearProjectile.GetComponent<SpearHitDetect>();

            if (spearRigidbody.linearVelocity != Vector3.zero && spearProjectile.transform.position != spearBasePos.position
                && !spearHit.returning) // The spear shooting outward
            {
                spearRigidbody.linearVelocity = Vector3.MoveTowards(spearRigidbody.linearVelocity, Vector3.zero, shotSpeed * 2);
                //Debug.Log("A");
            }

            else if (spearProjectile.transform.position != spearBasePos.position && spearHit.returning) // The spear returning to the gun
            {
                spearProjectile.transform.position = Vector3.MoveTowards(spearProjectile.transform.position, spearBasePos.position, shotSpeed);
            }

            else if (spearRigidbody.linearVelocity == Vector3.zero) // When the spear hits its apex without finding a fish
            {
                spearHit.returning = true;
                spearHit.enabled = false;
                MissFish();
            }

            if (spearProjectile.transform.position == spearBasePos.position && spearHit.returning == true) // Return the spear to the gun
            {
                spear.SetActive(true);
                Destroy(spearProjectile);
                return;
            }

            if (spearHit.hitFish && !spearHit.returning) // If the spear hits the fish
            {
                HitFish();
                Invoke("CreateHand", 0.5f);
            }

            else if (spearHit.hitOther && !spearHit.returning) // If the spear hits the boat
            {
                audioManager.PlayAudio(5);

                if (sparkParticles != null)
                {
                    DeleteParticleSystem();
                    CancelInvoke("DeleteParticleSystem");
                }

                sparkParticles = Instantiate(sparkParticlesPrefab, spearProjectile.transform.position + new Vector3(0, 1, 0), Quaternion.Euler(270, 0, 0));
                sparkParticles.GetComponent<ParticleSystem>().Emit(3);
                Invoke("DeleteParticleSystem", 2);

                spearHit.returning = true;
                MissFish();
            }

            else if (spearHit.hitWater && !spearHit.returning && circleSplash == null) // If the spear hits the water surface
            {
                circleSplash = Instantiate(circleSplashPrefab, new Vector3(spearProjectile.transform.position.x, 0.1f, spearProjectile.transform.position.z), Quaternion.identity);
                audioManager.PlayAudio(13);
                audioManager.PlayAudio(14);
            } 
        }

        if (reeling)
        {
            if (fish == null)
            {
                reeling = false;
                crankAnim.SetBool("Reeling", reeling);
                return;
            }
            float strength = fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().sizeModifier / ((gameManager.itemsLevel[1] / 3) + 1f);

            float clickChance = 3;

            if (UnityEngine.Random.Range(0, 100) <= clickChance && reelButton.Count == 0 && reelButtonBuffer <= 0)
            {
                audioManager.PauseAudio(9);
                audioManager.PlayAudio(10);
                audioManager.PlayAudio(11);

                audioManager.ChangeAudioVolume(17, 0.3f);
                if (hand != null)
                {
                    Animator handAnim = hand.transform.GetChild(0).gameObject.GetComponent<Animator>();
                    handAnim.SetTrigger("Release");

                    Animator handAncAnim = hand.GetComponent<Animator>();
                    handAncAnim.enabled = true;
                    handAncAnim.SetTrigger("Let Go Start");
                }
                if (usingController)
                {
                    for (int i = 0; i < 4; i++)
                    {
                        reelButton.Add(Instantiate(reelButtonPrefabCT, GameObject.Find("ReelButtonLayer").transform));
                        reelButton[i].GetComponent<ReelButton>().index = i - 2;
                        reelButton[i].GetComponent<ReelButton>().gun = this;
                    }
                }
                else
                {
                    for (int i = 0; i < 3; i++)
                    {
                        reelButton.Add(Instantiate(reelButtonPrefab, GameObject.Find("ReelButtonLayer").transform));
                        reelButton[i].GetComponent<ReelButton>().gun = this;
                    }
                }
                reelTimer = -1f;
                reelButtonBuffer = 3 * strength;
            }
        }
    }

    void ShootGun()
    {
        audioManager.PlayAudio(3);
        audioManager.PlayAudio(4);
        screenShakeAnim.SetTrigger("Shake");
        gunAnim.SetTrigger("Fire");

        spear.SetActive(false);

        spearProjectile = Instantiate(spearPrefab, shootDir.position, 
            Quaternion.Euler(shootDir.eulerAngles.x + 90, shootDir.eulerAngles.y, shootDir.eulerAngles.z));
        spearRigidbody = spearProjectile.GetComponent<Rigidbody>();
        spearRigidbody.linearVelocity = shootDir.forward * shotSpeed * 40;
    }
    private void HitFish()
    {
        audioManager.PlayAudio(6);
        audioManager.PlayAudio(7); // SIC SEBEN
        audioManager.PlayAudio(8);
        audioManager.PlayAudio(17);

        rippleSpawner = Instantiate(rippleSpawnerPrefab);

        if (Vector3.Distance(transform.position, fish.transform.position) < 5)
            reelTimer = 0;
        reeling = true;
        crankAnim.SetBool("Reeling", reeling);
        aiming = false;
        gunAnim.SetBool("Aim", aiming);
        gameManager.CursorLock(false);
        fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().AILevel = 3;

        reelButtonBuffer = 3;

        gameManager.dailyHit++;
    }
    private void MissFish()
    {
        if (fish != null && fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().AILevel != 2) 
            fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().AILevel = 1;

        gameManager.dailyMiss++;
    }
    void catchFish()
    {
        audioManager.PlayAudio(13);
        audioManager.PlayAudio(14);
        audioManager.PlayAudioNormal(16);
        audioManager.ChangeAudioVolume(17, 0.3f);
        audioManager.StopAudio(17);

        gameManager.dailyFish++;

        if (rippleSpawner != null) Destroy(rippleSpawner);
        if (hand != null)
        {
            Animator handAncAnim = hand.GetComponent<Animator>();
            Animator handAnim = hand.transform.GetChild(0).gameObject.GetComponent<Animator>();
            handAncAnim.enabled = true;
            handAncAnim.SetTrigger("Finish");
            handAnim.SetTrigger("Release");
        }
        caught++;
        gameManager.currentCaught = caught;

        float lbs = fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().sizeModifier;
        lbs *= 1 + (gameManager.itemsLevel[2] * 0.25f);

        caughtScreen = Instantiate(caughtScreenPrefab, GameObject.Find("Canvas").transform);

        Transform backBoard = caughtScreen.transform.GetChild(1);

        if (gameManager.location == 1)
            backBoard.GetChild(0).gameObject.SetActive(true);
        else if (gameManager.location == 2 || gameManager.location == 3)
            backBoard.GetChild(1).gameObject.SetActive(true);
        else if (gameManager.location == 4 || gameManager.location == 5)
            backBoard.GetChild(2).gameObject.SetActive(true);
        else if (gameManager.location == 6)
            backBoard.GetChild(3).gameObject.SetActive(true);

        if (!gameManager.controlDisplays)
            caughtScreen.transform.GetChild(2).gameObject.SetActive(false);

        else if (usingController)
        {
            caughtScreen.transform.GetChild(2).gameObject.SetActive(false);
            caughtScreen.transform.GetChild(4).gameObject.SetActive(true);
        }

        float moneyPerPound = (gameManager.location * 5) + 5;
        moneyPerPound += gameManager.itemsLevel[0] * 5;
        moneyPerPound *= 1 + (gameManager.itemsLevel[2] * 0.25f);

        caughtScreen.transform.GetChild(3).gameObject.GetComponent<TextMeshProUGUI>().text = new string($"Size: {(lbs * 5):0.00} lbs\nValue: ${lbs * moneyPerPound:0.00}");

        gameManager.cooler.Add(new Vector3(fish.transform.GetChild(0).gameObject.GetComponent<FishBehavior>().sizeModifier, moneyPerPound, gameManager.location));
        Destroy(fish);
        Destroy(spearProjectile);
        spear.SetActive(true);
        scrollGraphic.SetActive(false);




        audioManager.StopAudio(9);

        reelTimer = 0;
        reeling = false;
        crankAnim.SetBool("Reeling", reeling);
        if (reelButton.Count > 0)
        {
            foreach (var button in reelButton)
            {
                Destroy(button);
            }
        }
    }
    void SpawnFish()
    {
        audioManager.PlayAudio(12);
        fishFinderAnim.SetTrigger("Blink");

        if (gameManager.location == 1)
            fish = Instantiate(fishPrefabs[0]); // Minnow
        else if (gameManager.location < 4)
            fish = Instantiate(fishPrefabs[1]); // Bass
        else if (gameManager.location < 6)
            fish = Instantiate(fishPrefabs[2]); // Shark
        else if (gameManager.location == 6)
            fish = Instantiate(fishPrefabs[3]); // Tentacle
        else
            Debug.LogWarning("You are not on the map.");
    }
    public void BreakAwayFish()
    {
        audioManager.PauseAudio(9);
        audioManager.PlayAudio(10);
        audioManager.PlayAudio(11);
        audioManager.PlayAudio(15);
        audioManager.StopAudio(17);

        Destroy(rippleSpawner);
        Animator handAncAnim = hand.GetComponent<Animator>();
        handAncAnim.enabled = true;
        handAncAnim.SetTrigger("Finish");
        reeling = false;
        crankAnim.SetBool("Reeling", reeling);
        if (reelButton.Count > 0)
        {
            foreach (var button in reelButton)
            {
                Destroy(button);
            }
        }
        reelTimer = 0;
        SpearHitDetect spearHit = spearProjectile.GetComponent<SpearHitDetect>();
        spearHit.hitFish = false;
        spearHit.returning = true;
        scrollGraphic.SetActive(false);

        gameManager.CursorLock(true);
    }
    public void RemoveReelButton(GameObject button)
    {
        reelButton.Remove(button);
    }
    public void CreateHand()
    {
        hand = Instantiate(handPrefab, transform.parent);
    }

    private void DeleteParticleSystem()
    {
        if (sparkParticles != null)
            Destroy(sparkParticles);
    }
}
