using UnityEngine;
using System.Collections.Generic;
using System;
using Unity.VisualScripting;
using TMPro;
using UnityEngine.Audio;

public class Customer : MonoBehaviour
{
    //public Material customerMaterial;

    private Color customerColor;
    public Animator anim;
    private List<Color> possibleColors = new List<Color> { Color.black, Color.blue, Color.cyan, Color.gray, Color.green, Color.magenta, Color.red, Color.white, Color.yellow};
    private GameManager gameManager;
    public List<Vector2> fishBuying = new List<Vector2> { };
    private List<Vector2> fishToChoose = new List<Vector2> { };
    public float totalFishCost;
    public Vector3 posToMoveTowards;

    public bool walking;
    public bool facingPlayer;
    public bool leaving;
    [SerializeField] private float walkingSpeed;

    [HideInInspector] public bool lookedAtPlayer;
    [HideInInspector] public CustomerSpawner mainSpawner;

    public AudioSource walkingSFX;

    void Start()
    {
        customerColor = possibleColors[UnityEngine.Random.Range(0, possibleColors.Count)];

        transform.GetChild(3).GetComponent<Renderer>().material.color = customerColor;
        //customerMaterial.color = customerColor;
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();

        if (walkingSFX == null)
            walkingSFX = gameObject.GetComponent<AudioSource>();
    }

    private void Update()
    {
        if (gameManager.paused)
            return;

        if (walking)
            transform.position = Vector3.MoveTowards(transform.position, posToMoveTowards, walkingSpeed * Time.deltaTime);

        if ((gameManager.fishInventory.Count == 0 && mainSpawner.customers.Count > 0 && mainSpawner.customers[0].GetComponent<Customer>().fishBuying.Count == 0) || mainSpawner.customers.Count == 0)
        {
            facingPlayer = false;
            posToMoveTowards = new Vector3(-20, 1.752f, 5);
            walking = true;
            leaving = true;

            mainSpawner.customers.Clear();
        }

        if (transform.position == posToMoveTowards)
        {
            walkingSFX.Stop();
            walking = false;
            if (leaving)
            {
                Destroy(gameObject);
            }

            if (facingPlayer)
            {
                transform.LookAt(GameObject.FindWithTag("Player").transform);
                if (!lookedAtPlayer)
                {
                    if (mainSpawner != null)
                    {
                        PickAllFish();
                        if (fishBuying.Count > 0)
                        {
                            mainSpawner.CustomerReachesFront();
                        }
                    }
                    else
                        Debug.LogWarning("how");

                    lookedAtPlayer = true;
                }
            }
        }
        else
        {
            transform.localEulerAngles = new Vector3(0, 270, 0);
        }
            anim.SetBool("Walking", walking);
    }

    private void TakeFish()
    {
        int choice = UnityEngine.Random.Range(0, fishToChoose.Count);
        fishBuying.Add(fishToChoose[choice]);
        fishToChoose.RemoveAt(choice);
    }

    public void PickAllFish()
    {
        fishToChoose = gameManager.fishInventory;

        if (fishToChoose.Count == 0)
            return;

        TakeFish();

        for (int i = 0; i < gameManager.itemsLevel[0]; i++)
        {
            if (gameManager.fishInventory.Count < 1)
                break;
            if (UnityEngine.Random.Range(1, 101) <= 75)
                TakeFish();
        }

        foreach (Vector2 fish in fishBuying)
        {
            totalFishCost += (fish.x * fish.y);
        }
    }
}
