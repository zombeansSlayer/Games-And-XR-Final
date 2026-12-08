using UnityEngine;
using System.Collections.Generic;
using System.IO;

public class SaveSystem : MonoBehaviour
{
    private float masterVolume;
    private float sfxVolume;
    private float ambientVolume;

    public GameManager gameManager;

    private void Awake()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();

        gameManager.saveSystem = this;
    }

    public void Save()
    {
        string json = "";


        if (gameManager != null)
        {
            List<GameObject> customersStore = new List<GameObject>();
            if (gameManager.customerSpawner != null)
                customersStore = gameManager.customerSpawner.customers;

            float LS = gameManager.lookSpeed;
            float FV = gameManager.FOVVariable;

            if (LS == 0)
                LS = 0.25f;
            if (FV == 0)
                FV = 60;

            json = JsonUtility.ToJson(new Data
            {
                masterVol = gameManager.masterVol,
                sfxVol = gameManager.sfxVol,
                ambientVol = gameManager.ambientVol,
                FOV = FV,
                lookSpeed = LS,
                fullScreen = Screen.fullScreen,
                controlDisplays = gameManager.controlDisplays,

                location = gameManager.location,
                totalCash = gameManager.totalCash,
                fishInventory = gameManager.fishInventory,
                cooler = gameManager.cooler,
                currentCaught = gameManager.currentCaught,
                itemsLevel = gameManager.itemsLevel,
                day = gameManager.day,
                dayClock = gameManager.dayClock,
                customerCount = customersStore.Count,
                time = gameManager.time,
                dailyTotal = gameManager.dailyTotal,
                dailyCustomers = gameManager.dailyCustomers,
                dailyFish = gameManager.dailyFish,
                dailyTravelTime = gameManager.dailyTravelTime,
                dailyHit = gameManager.dailyHit,
                dailyMiss = gameManager.dailyMiss,
                dailyUpgrades = gameManager.dailyUpgrades,
            });

            Directory.CreateDirectory(Application.persistentDataPath + "/TMSSaves/");
            File.WriteAllText(Application.persistentDataPath + "/TMSSaves/autosave.fish", json);
            Debug.Log("Saved");
        }
        else
        {
            Debug.LogError("Something went wrong. Data was not saved.");
        }
    }
    public Data Load()
    {
        string json = "";
        if (File.Exists(Application.persistentDataPath + "/TMSSaves/autosave.fish"))
        {
            json = File.ReadAllText(Application.persistentDataPath + "/TMSSaves/autosave.fish");
            Data data = JsonUtility.FromJson<Data>(json);

            Debug.Log("Loaded");
            return data;
        }
        else
        {
            return new Data();
        }
    }

    public void SaveDay(int day)
    {
        string json = "";


        if (gameManager != null)
        {
            List<GameObject> customersStore = new List<GameObject>();
            if (gameManager.customerSpawner != null)
                customersStore = gameManager.customerSpawner.customers;

            float LS = gameManager.lookSpeed;
            float FV = gameManager.FOVVariable;

            if (LS == 0)
                LS = 0.25f;
            if (FV == 0)
                FV = 60;

            json = JsonUtility.ToJson(new Data
            {
                masterVol = gameManager.masterVol,
                sfxVol = gameManager.sfxVol,
                ambientVol = gameManager.ambientVol,
                FOV = FV,
                lookSpeed = LS,
                fullScreen = Screen.fullScreen,
                controlDisplays = gameManager.controlDisplays,

                location = gameManager.location,
                totalCash = gameManager.totalCash,
                fishInventory = gameManager.fishInventory,
                cooler = gameManager.cooler,
                currentCaught = gameManager.currentCaught,
                itemsLevel = gameManager.itemsLevel,
                day = gameManager.day,
                dayClock = gameManager.dayClock,
                customerCount = customersStore.Count,
                time = gameManager.time,
                dailyTotal = gameManager.dailyTotal,
                dailyCustomers = gameManager.dailyCustomers,
                dailyFish = gameManager.dailyFish,
                dailyTravelTime = gameManager.dailyTravelTime,
                dailyHit = gameManager.dailyHit,
                dailyMiss = gameManager.dailyMiss,
                dailyUpgrades = gameManager.dailyUpgrades,
            });

            Directory.CreateDirectory(Application.persistentDataPath + "/TMSSaves/");
            File.WriteAllText(Application.persistentDataPath + $"/TMSSaves/day{day}.fish", json);

            for (int i = day + 1; i <= 5; i++)
            {
                if (File.Exists(Application.persistentDataPath + $"/TMSSaves/day{i}.fish"))
                    File.Delete(Application.persistentDataPath + $"/TMSSaves/day{i}.fish");
            }
        }
        else
        {
            Debug.LogError("Something went wrong. Data was not saved.");
        }
    }
    public Data LoadDay(int day)
    {
        string json = "";
        if (File.Exists(Application.persistentDataPath + $"/TMSSaves/day{day}.fish"))
        {
            json = File.ReadAllText(Application.persistentDataPath + $"/TMSSaves/day{day}.fish");
            Data data = JsonUtility.FromJson<Data>(json);

            return data;
        }
        else
        {
            return new Data();
        }
    }
}
