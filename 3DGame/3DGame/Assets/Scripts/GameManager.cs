using UnityEngine;
using System.Collections.Generic;
using System;
using Unity.VisualScripting;
using UnityEngine.SceneManagement;
using TMPro;
using System.Linq;
using System.IO;

public class GameManager : MonoBehaviour
{
    public int location;
    public float totalCash;
    public float moneyPerPound;
    public float travelTimeJumpMod = 3f;
    public CustomerSpawner customerSpawner;
    public SaveSystem saveSystem;
    public TextMeshProUGUI clock;
    public List<Vector3> fishInventory = new List<Vector3>();
    public List<Vector3> cooler = new List<Vector3>();
    public bool paused;
    public int currentCaught;

    //[HideInInspector] 
    public bool controlDisplays = true;
    public float FOVVariable;
    public float lookSpeed;

    public float masterVol;
    public float sfxVol;
    public float ambientVol;

    public bool warned = false;
    public float dayClock;
    public int day;

    public float time; // The visual time on the clock (used to make the clock go up gradually for fast travelling)
    public bool timeMoving;
    public bool saveDataAtGunpoint;

    public float dailyTotal;
    public int dailyCustomers;
    public int dailyFish;
    public int dailyTravelTime;
    public int dailyHit;
    public int dailyMiss;
    public int dailyUpgrades;

    [HideInInspector] public bool usingController;

    public List<int> itemsLevel = new List<int> { 0, 0, 0, 0 }; // Advertising, Spear gun strength, Incense, Motor

    void Awake()
    {
        if (GameObject.FindGameObjectsWithTag("Game Manager").Length > 1)
            Destroy(gameObject);
        DontDestroyOnLoad(gameObject);

        saveSystem = GameObject.FindWithTag("SaveSystem").GetComponent<SaveSystem>();
        LoadData();
    }

    void Start()
    {
        if (!File.Exists(Application.persistentDataPath + "/TMSSaves/autosave.fish"))
        {
            FOVVariable = 60;
            lookSpeed = 0.25f;
            Screen.fullScreen = true;
            controlDisplays = true;
            itemsLevel = new List<int> { 0, 0, 0, 0 };
        }

        if (dayClock >= 600 && !warned)
        {
            if (clock != null)
                clock.transform.parent.GetComponent<Animator>().SetTrigger("Night");
                warned = true;
        }
    }

    void Update()
    {
        if (itemsLevel.Count < 4)
        {
            itemsLevel = new List<int> { 0, 0, 0, 0 };
        }

        if (paused)
            return;

        dayClock += Time.deltaTime / 2;
        if (clock != null)
        {
            if (timeMoving)
                time = Mathf.MoveTowards(time, dayClock, Mathf.Clamp(Mathf.Abs(dayClock - time), 1f, 9999999f) * Time.deltaTime * 5);

            if (time < 240)
                clock.text = $"{MathF.Floor(time / 60) + 8}:{(int)(time % 60):D2} AM";
            else
            {
                clock.text = $"{MathF.Floor(time / 60) - 3}:{(int)(time % 60):D2} PM";
            }
        }

        if (time >= 600 && !warned)
        {
            clock.transform.parent.GetComponent<Animator>().SetTrigger("Night");
            warned = true;
        }
    }

    public void Upgrade(int itemToUpgrade)
    {
        if ((totalCash >= Math.Pow(itemsLevel[itemToUpgrade] + 1, 2) * 100) && !(itemToUpgrade == 3 && itemsLevel[itemToUpgrade] >= 5))
        {
            totalCash -= (Math.Pow(itemsLevel[itemToUpgrade] + 1, 2) * 100).ConvertTo<float>();
            itemsLevel[itemToUpgrade]++;

            GameObject.FindWithTag("Audio Manager").GetComponent<AudioManager>().PlayAudio(3);

            dailyUpgrades++;
        }
    }

    public void NewDay(bool goingToMain)
    {
        dayClock = 0;
        location = 0;
        currentCaught = 0;
        time = 0;
        dailyTotal = 0;
        dailyCustomers = 0;
        dailyFish = 0;
        dailyTravelTime = 0;
        dailyHit = 0;
        dailyMiss = 0;
        dailyUpgrades = 0;

        bool weekOver = false;
        if (day != 5)
        {
            day++;
            saveSystem.Save();
            saveSystem.SaveDay(day);
        }
        else
            weekOver = true;

        warned = false;

        if (weekOver == true)
        {
            SceneManager.LoadScene("Game End Check");
        }
        else if (!goingToMain)
            SceneManager.LoadScene("Market");
        else
        {
            paused = true;
            SceneManager.LoadScene("Title Screen");
        }
    }
    public void FastTravel(bool goingOut)
    {
        currentCaught = 0;

        if (itemsLevel[3] < 5)
        {
            float timeAdvanced = (10 - (itemsLevel[3] * 2)) * location * travelTimeJumpMod;
            dayClock += timeAdvanced;
            dailyTravelTime += Convert.ToInt32(timeAdvanced);
        }

        if (!goingOut) location = 0;
        RestockFish();

        saveSystem.Save();

        timeMoving = false;

        if (goingOut && customerSpawner != null)
        {
            SceneManager.LoadScene("Boat");
        }
        else if (!goingOut)
        {
            SceneManager.LoadScene("Market");
        }
    }

    public void setLocation(int fishingLocation)
    {
        location = fishingLocation;
    }

    public void CursorLock(bool lockingCursor)
    {
        if (!lockingCursor)
        {
            Cursor.lockState = CursorLockMode.None;
            Cursor.visible = true;
        }
        else if (lockingCursor)
        {
            Cursor.lockState = CursorLockMode.Locked;
            Cursor.visible = false;
        }
    }

    public void LoadData()
    {
        Data loadedData = saveSystem.Load();

        masterVol = loadedData.masterVol;
        sfxVol = loadedData.sfxVol;
        ambientVol = loadedData.ambientVol;
        FOVVariable = loadedData.FOV;
        lookSpeed = loadedData.lookSpeed;
        Screen.fullScreen = loadedData.fullScreen;
        controlDisplays = loadedData.controlDisplays;

        location = loadedData.location;
        totalCash = loadedData.totalCash;
        fishInventory = loadedData.fishInventory;
        cooler = loadedData.cooler;
        currentCaught = loadedData.currentCaught;
        itemsLevel = loadedData.itemsLevel;
        day = loadedData.day;
        dayClock = loadedData.dayClock;
        if (customerSpawner != null) 
        { 
            for (int i = 0; i < loadedData.customerCount; i++)
            {
                customerSpawner.SpawnCustomer();
            }
        }
        time = loadedData.time;
        dailyTotal = loadedData.dailyTotal;
        dailyCustomers = loadedData.dailyCustomers;
        dailyFish = loadedData.dailyFish;
        dailyTravelTime = loadedData.dailyTravelTime;
        dailyHit = loadedData.dailyHit;
        dailyMiss = loadedData.dailyMiss;
        dailyUpgrades = loadedData.dailyUpgrades;
    }
    public void LoadDayData(int selectedDay)
    {
        Data loadedData = saveSystem.LoadDay(selectedDay);

        location = loadedData.location;
        totalCash = loadedData.totalCash;
        fishInventory = loadedData.fishInventory;
        cooler = loadedData.cooler;
        currentCaught = loadedData.currentCaught;
        itemsLevel = loadedData.itemsLevel;
        day = loadedData.day;
        dayClock = loadedData.dayClock;
        if (customerSpawner != null)
        {
            for (int i = 0; i < loadedData.customerCount; i++)
            {
                customerSpawner.SpawnCustomer();
            }
        }
        time = loadedData.time;
        dailyTotal = loadedData.dailyTotal;
        dailyCustomers = loadedData.dailyCustomers;
        dailyFish = loadedData.dailyFish;
        dailyTravelTime = loadedData.dailyTravelTime;
        dailyHit = loadedData.dailyHit;
        dailyMiss = loadedData.dailyMiss;
        dailyUpgrades = loadedData.dailyUpgrades;
    }
    public void RestockFish()
    {
        if (customerSpawner != null)
        {
            foreach (GameObject customer in customerSpawner.customers)
            {
                fishInventory =     fishInventory.Union(customer.GetComponent<Customer>().fishBuying).ToList<Vector3>();
            }
        }
    }


    private void OnApplicationQuit()
    {
        RestockFish();

        if (SceneManager.GetActiveScene().name != "Title Screen")
            saveSystem.Save();
    }
}
