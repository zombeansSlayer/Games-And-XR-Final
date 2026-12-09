using System;
using System.Collections.Generic;
using TMPro;
using UnityEditor.Build.Content;
using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.InputSystem;

public class PlayerMarketManagement : MonoBehaviour
{
    public Transform cameraTransform;
    public TextMeshProUGUI interactText;
    public GameObject interactGraphic;
    public List<GameObject> fishHoldingGraphics;
    public GameObject storageBox;
    public GameObject registerFishGraphics;
    public List<GameObject> stiffFishPrefabs;
    public float maxInteractDistance;
    public LayerMask interactableLayer;
    public Vector3 fishHolding;

    public GameObject cthulhu;

    public List<GameObject> stiffFish = new List<GameObject>();
    public List<GameObject> registerFish = new List<GameObject>();

    public List<TextMeshProUGUI> upgradeCostText = new List<TextMeshProUGUI> { };

    public List<TextMeshProUGUI> levelText = new List<TextMeshProUGUI> { };

    public List<TextMeshProUGUI> valueUI = new List<TextMeshProUGUI> { };

    public CustomerSpawner customers;

    private bool usingController;

    private float displayCash;

    private GameManager gameManager;
    private ControlsManager controlsManager;
    private AudioManager audioManager;

    private void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        controlsManager = GameObject.FindWithTag("Controls Manager").GetComponent<ControlsManager>();
        audioManager = GameObject.FindWithTag("Audio Manager").GetComponent<AudioManager>();

        gameManager.LoadData();

        displayCash = gameManager.totalCash;
        valueUI[0].text = $"${displayCash:0.00}";

        foreach (Transform fish in registerFishGraphics.transform)
        {
            registerFish.Add(fish.gameObject);
            fish.gameObject.SetActive(false);
        }

        if (gameManager.day > 5)
            cthulhu.SetActive(true);
        else
            cthulhu.SetActive(false);

        UpdateCostNumbers();
        UpdateValueNumbers();
        UpdateFishDisplay();
    }

    void Update()
    {
        if (gameManager.paused)
            return;

        RaycastHit hit;
        if (Physics.Raycast(cameraTransform.position, cameraTransform.forward, out hit, maxInteractDistance, interactableLayer))
        {
            Interactable interactable = hit.collider.GetComponent<Interactable>();

            if (interactable == null)
            {
                Debug.LogError($"{hit.collider.name} does not contain the Interactable script. Add the script or remove this item from the Interactable layer.");
                return;
            }

            interactGraphic.SetActive(true);
            if (interactText.text == "")
            {
                interactText.text = interactable.interactableFlavorText;
                int coolerStorage = gameManager.cooler.Count;
                if (fishHolding != Vector3.zero)
                    coolerStorage--;

                int storageStorage = gameManager.fishInventory.Count;
                if (customers != null)
                {
                    foreach (GameObject customer in customers.customers)
                    {
                        if (!customer.GetComponent<Customer>().lookedAtPlayer)
                            storageStorage += customer.GetComponent<Customer>().fishBuying.Count;
                    }
                }

                if (interactable.gameObject.tag == "Cooler")
                    interactText.text += $" ({coolerStorage})";
                else if (interactable.gameObject.tag == "Storage Box")
                    interactText.text += $" ({storageStorage})";
            }

            if (controlsManager.interact.WasPressedThisFrame() && !Cursor.visible)
            {
                interactText.text = "";
                interactable.onInteract.Invoke();
            }
        }
        else
        {
            interactGraphic.SetActive(false);
            interactText.text = "";
        }

        if (displayCash != gameManager.totalCash)
        {
            displayCash = Mathf.MoveTowards(displayCash, gameManager.totalCash, Mathf.Clamp(Mathf.Abs(gameManager.totalCash - displayCash), 5f, 9999999f) * Time.deltaTime * 5);
            valueUI[0].text = $"${displayCash:0.00}";
        }

        if (fishHolding != Vector3.zero && !audioManager.sounds[5].isPlaying)
        {
            audioManager.PlayAudio(5);
        }

        //valueUI[0].text = $"${MathF.Floor(gameManager.totalCash)}.{((int)(gameManager.totalCash * 100) % 100):D2}";
    }

    public void RegisterInteract(string noCustomerText)
    {
        if (customers.customers.Count == 0 || !customers.customers[0].GetComponent<Customer>().lookedAtPlayer)
        {
            interactText.text = noCustomerText;
            return;
        }

        foreach (Vector2 fish in customers.customers[0].GetComponent<Customer>().fishBuying)
        {
            gameManager.totalCash += fish.x * fish.y;
            gameManager.dailyTotal += fish.x * fish.y;
        }

        gameManager.dailyCustomers++;

        Customer customerScript = customers.customers[0].GetComponent<Customer>();

        customerScript.facingPlayer = false;
        customerScript.posToMoveTowards = new Vector3(-20, 2f, 12);
        customerScript.walking = true;
        customerScript.leaving = true;
        customerScript.walkingSFX.Play();

        audioManager.PlayAudio(3);

        customers.customers.RemoveAt(0);
        UpdateFishDisplay();
        customers.RegisterResult.text = string.Empty;
        customers.UpdateLine();
    }
    public void TakeFishFromCooler(string noFishText)
    {
        if (gameManager.cooler.Count <= 0)
        {
            interactText.text = noFishText;
            return;
        }
        else if (fishHolding != Vector3.zero)
        {
            interactText.text = "You're already holding a fish. Take your fish to the box with ice in it so customers can buy it.";
            return;
        }


        int selectedFish = UnityEngine.Random.Range(0, gameManager.cooler.Count);

        fishHolding = gameManager.cooler[selectedFish];

        int chosenFish = Convert.ToInt32(fishHolding.z);
        if (chosenFish == 1)
        {
            fishHoldingGraphics[0].SetActive(true);
            fishHoldingGraphics[0].transform.localScale = Vector3.one;
            fishHoldingGraphics[0].transform.localScale *= fishHolding.x;
        }
        else if (chosenFish == 2 || chosenFish == 3)
        {
            fishHoldingGraphics[1].SetActive(true);
            fishHoldingGraphics[1].transform.localScale = Vector3.one;
            fishHoldingGraphics[1].transform.localScale *= fishHolding.x;
        }
        else if (chosenFish == 4 || chosenFish == 5)
        {
            fishHoldingGraphics[2].SetActive(true);
            fishHoldingGraphics[2].transform.localScale = Vector3.one;
            fishHoldingGraphics[2].transform.localScale *= fishHolding.x;
        }
        else
        {
            fishHoldingGraphics[3].SetActive(true);
            fishHoldingGraphics[3].transform.localScale = Vector3.one;
            fishHoldingGraphics[3].transform.localScale *= fishHolding.x;
        }

        audioManager.PlayAudio(4);
        audioManager.PlayAudio(6);
    }
    public void PutFishOnDisplay(string noFishText)
    {
        if (fishHolding == Vector3.zero)
        {
            interactText.text = noFishText;
            return;
        }

        gameManager.fishInventory.Add(fishHolding);
        gameManager.cooler.Remove(fishHolding);
        fishHolding = Vector2.zero;

        foreach (GameObject fish in fishHoldingGraphics)
        {
            fish.SetActive(false);
        }

        UpdateFishDisplay();

        audioManager.StopAudio(4);
        audioManager.StopAudio(5);
        audioManager.PlayAudio(7);
    }

    public void UpdateCostNumbers()
    {
        int i = 0;
        foreach (var button in upgradeCostText)
        {
            if ((i == 0 || i == 3) && gameManager.itemsLevel[i] >= 5)
            {
                button.text = $"Max";
            }
            else
            {
                button.text = $"${(Math.Pow(gameManager.itemsLevel[i] + 1, 2) * 100)}";
            }
            i++;
        }
        int j = 0;
        foreach (var level in levelText)
        {
            level.text = $"Level: {gameManager.itemsLevel[j] + 1}";
            j++;
        }
    }

    public void UpdateValueNumbers()
    {

        int totalFish = gameManager.fishInventory.Count;
        foreach (var customer in customers.customers)
        {
            foreach (var fish in customer.GetComponent<Customer>().fishBuying) {
                totalFish++;
            }
        }
        valueUI[1].text = $"Fish in Stock: {totalFish}";
    }

    public void UpdateFishDisplay()
    {
        foreach (GameObject fish in stiffFish)
        {
            Destroy(fish);
        }

        List<Transform> allDisplayFish = new List<Transform>();
        foreach (Transform fish in storageBox.transform)
        {
            allDisplayFish.Add(fish);
        }

        for (int i = 0; i < gameManager.fishInventory.Count; i++)
        {
            if (i <= allDisplayFish.Count)
            {
                int fishType = Convert.ToInt32(gameManager.fishInventory[i].z);
                if (fishType == 1)
                    stiffFish.Add(Instantiate(stiffFishPrefabs[0], allDisplayFish[i].position, Quaternion.Euler(allDisplayFish[i].eulerAngles)));
                else if (fishType == 2 || fishType == 3)
                    stiffFish.Add(Instantiate(stiffFishPrefabs[1], allDisplayFish[i].position, Quaternion.Euler(allDisplayFish[i].eulerAngles)));
                else if (fishType == 4 || fishType == 5)
                    stiffFish.Add(Instantiate(stiffFishPrefabs[2], allDisplayFish[i].position, Quaternion.Euler(allDisplayFish[i].eulerAngles)));
                else
                    stiffFish.Add(Instantiate(stiffFishPrefabs[3], allDisplayFish[i].position, Quaternion.Euler(allDisplayFish[i].eulerAngles)));
            }
        }

        foreach (GameObject fish in registerFish)
        {
            fish.SetActive(false);
        }

        if (customers.customers.Count > 0)
        {
            for (int i = 0; i < customers.customers[0].GetComponent<Customer>().fishBuying.Count; i++)
            {
                int fishType = Convert.ToInt32(customers.customers[0].GetComponent<Customer>().fishBuying[i].z);
                if (fishType == 1)
                    registerFish.Add(Instantiate(stiffFishPrefabs[0], registerFishGraphics.transform.GetChild(i).position, Quaternion.Euler(registerFishGraphics.transform.GetChild(i).eulerAngles)));
                else if (fishType == 2 || fishType == 3)
                    registerFish.Add(Instantiate(stiffFishPrefabs[1], registerFishGraphics.transform.GetChild(i).position, Quaternion.Euler(registerFishGraphics.transform.GetChild(i).eulerAngles)));
                else if (fishType == 4 || fishType == 5)
                    registerFish.Add(Instantiate(stiffFishPrefabs[2], registerFishGraphics.transform.GetChild(i).position, Quaternion.Euler(registerFishGraphics.transform.GetChild(i).eulerAngles)));
                else
                    registerFish.Add(Instantiate(stiffFishPrefabs[3], registerFishGraphics.transform.GetChild(i).position, Quaternion.Euler(registerFishGraphics.transform.GetChild(i).eulerAngles)));
            }
        }
    }

    public void restockFish()
    {
        gameManager.RestockFish();
    }
}
