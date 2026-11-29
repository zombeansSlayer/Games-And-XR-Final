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
    public List<Vector2> fishInventory = new List<Vector2>();
    public List<Vector2> cooler = new List<Vector2>();
    public int currentCaught;
    public List<int> itemsLevel = new List<int>();
    public int day;
    public float dayClock;
    public List<GameObject> customers = new List<GameObject>();
    public float time;
    public float dailyTotal;
}
