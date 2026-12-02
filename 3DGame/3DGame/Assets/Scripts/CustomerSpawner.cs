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

    private void Awake()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        gameManager.customerSpawner = this;
        customerSpawnCooldown = 20 - (gameManager.itemsLevel[0] * 4);
    }
    private void Update()
    {
        if (gameManager.paused)
            return;

        customerSpawnCooldown -= Time.deltaTime * (((Math.Pow(2, gameManager.itemsLevel[0]).ConvertTo<float>() - 1) / 2) + 1);
        if (customerSpawnCooldown <= 0 && gameManager.fishInventory.Count > 0)
        {
            SpawnCustomer();
            customerSpawnCooldown = 20 - (gameManager.itemsLevel[0] * 4);
        }

        if (customers.Count > 0 && customers[0].GetComponent<Customer>().facingPlayer && customers[0].GetComponent<Customer>().posToMoveTowards == customers[0].transform.position)
            RegisterResult.text = $"${customers[0].GetComponent<Customer>().totalFishCost:.00}";
        else
            RegisterResult.text = string.Empty;
    }
    public void SpawnCustomer()
    {
        GameObject spawnedCustomer = Instantiate(customerPrefab, new Vector3(frontOfLinePosition.position.x + (customerSpacing * customers.Count) + 8f, frontOfLinePosition.position.y, frontOfLinePosition.position.z), Quaternion.identity);
        customers.Add(spawnedCustomer);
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
}
