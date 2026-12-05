using UnityEngine;
using TMPro;

public class GameEndCheck : MonoBehaviour
{
    public TextMeshProUGUI totalResult;
    public GameObject successScreen;
    public GameObject failScreen;

    private GameManager gameManager;
    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();

        totalResult.text = $"cash total: {gameManager.totalCash}";

        if (gameManager.totalCash >= 5000)
        {
            gameManager.saveSystem.SaveDay(6);
            successScreen.SetActive(true);
        }
        else
        {
            failScreen.SetActive(true);
        }
    }
}
