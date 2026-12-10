using UnityEngine;
using TMPro;

public class EndScreen : MonoBehaviour
{
    private GameManager gameManager;
    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
    }

    void Update()
    {
        if (Cursor.visible == false)
        {
            gameManager.CursorLock(false);
        }
    }

    public void showDeets()
    {
        foreach (Transform child in transform)
        {
            child.gameObject.SetActive(true);
        }
        gameObject.transform.GetChild(0).gameObject.GetComponent<TextMeshProUGUI>().text = $"DAY {gameManager.day} COMPLETED!\n";
        gameObject.transform.GetChild(1).gameObject.GetComponent<TextMeshProUGUI>().text = $"Money made today: ${gameManager.dailyTotal:0.00}\n" +
            $"Customers sold to today: {gameManager.dailyCustomers}\n" +
            $"Fish Caught: {gameManager.dailyFish}\n" +
            $"Time spent travelling: {gameManager.dailyTravelTime} minutes\n" +
            $"Shots Hit: {gameManager.dailyHit}\n" +
            $"Shots Missed: {gameManager.dailyMiss}\n" +
            $"Upgrades Purchased: {gameManager.dailyUpgrades}";
    }
}
