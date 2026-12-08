using System;
using Unity.VisualScripting;
using UnityEngine;
using System.Collections.Generic;
using TMPro;

public class CustomerSpawner : MonoBehaviour
{
    private GameManager gameManager;

    public GameObject customerPrefab;
    public Transform frontOfLinePosition;
    public List<GameObject> customers = new List<GameObject>();

    public float customerSpacing;

    float customerSpawnCooldown;

    public TextMeshPro RegisterResult;

    public PlayerMarketManagement marketManagement;

    private void Awake()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        gameManager.customerSpawner = this;
    }
    private void Start()
    {
        if (gameManager.itemsLevel[0] <= 1)
            customerSpawnCooldown = 20;
        else if (gameManager.itemsLevel[0] <= 3)
            customerSpawnCooldown = 12;
        else
            customerSpawnCooldown = 5;
    }
    private void Update()
    {
        if (gameManager.paused)
            return;

        customerSpawnCooldown -= Time.deltaTime;
        if (customerSpawnCooldown <= 0 && gameManager.fishInventory.Count > 0)
        {
            SpawnCustomer(); 
            if (gameManager.itemsLevel[0] <= 1)
                customerSpawnCooldown = 20;
            else if (gameManager.itemsLevel[0] <= 3)
                customerSpawnCooldown = 12;
            else
                customerSpawnCooldown = 5;
        }
    }
    public void SpawnCustomer()
    {
        GameObject spawnedCustomer = Instantiate(customerPrefab, new Vector3(frontOfLinePosition.position.x + (customerSpacing * customers.Count) + 8f, frontOfLinePosition.position.y, frontOfLinePosition.position.z), Quaternion.identity);
        customers.Add(spawnedCustomer);
        spawnedCustomer.GetComponent<Customer>().mainSpawner = this;
        UpdateLine();
    }
    public void UpdateLine()
    {
        for (int i = 0; i < customers.Count; i++)
        {
            Vector3 newPos = new Vector3(frontOfLinePosition.position.x + (customerSpacing * i), 1.85f, frontOfLinePosition.position.z);

            customers[i].GetComponent<Customer>().posToMoveTowards = newPos;
            customers[i].GetComponent<Animator>().SetInteger("Position In Line", i);
            customers[i].GetComponent<Customer>().walking = true;
            customers[0].GetComponent<Customer>().facingPlayer = true;
        }
    }

    public void CustomerReachesFront()
    {
        RegisterResult.text = $"${customers[0].GetComponent<Customer>().totalFishCost:0.00}";
        marketManagement.UpdateFishDisplay();
        marketManagement.interactText.text = "";
    }
}
