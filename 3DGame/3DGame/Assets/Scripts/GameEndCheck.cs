using UnityEngine;
using TMPro;
using UnityEngine.SceneManagement;

public class GameEndCheck : MonoBehaviour
{
    public TextMeshProUGUI totalResult;
    public GameObject successScreen;
    public GameObject failScreen;

    public float cashCheck;

    private GameManager gameManager;
    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        gameManager.paused = true;
        gameManager.CursorLock(false);

        totalResult.text = $"cash total: {gameManager.totalCash:0.00}";

        if (gameManager.totalCash >= cashCheck)
        {
            gameManager.day++;
            gameManager.saveSystem.Save();
            gameManager.saveSystem.SaveDay(6);
            successScreen.SetActive(true);
        }
        else
        {
            gameManager.LoadDayData(5);
            gameManager.saveSystem.Save();
            failScreen.SetActive(true);
        }
    }
    public void ReturnToMain()
    {
        SceneManager.LoadScene("Title Screen");
    }
    public void StartEndless()
    {
        gameManager.paused = false;
        SceneManager.LoadScene("Market");
    }
}
