using UnityEngine;
using System.Collections.Generic;

public class Data
{
    public float masterVol;
    public float sfxVol;
    public float ambientVol;
    public float FOV;
    public float lookSpeed;
    public bool fullScreen;
    public bool controlDisplays;

    public int location;
    public float totalCash;
    public List<Vector3> fishInventory = new List<Vector3>();
    public List<Vector3> cooler = new List<Vector3>();
    public int currentCaught;
    public List<int> itemsLevel = new List<int>();
    public int day;
    public float dayClock;
    public int customerCount;
    public float time;
    public float dailyTotal;
    public int dailyCustomers;
    public int dailyFish;
    public int dailyTravelTime;
    public int dailyHit;
    public int dailyMiss;
    public int dailyUpgrades;
}
