using UnityEngine;
using UnityEngine.SceneManagement;
using System.Collections.Generic;

public class ExpositionScreen : MonoBehaviour
{
    private GameManager gameManager;

    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        gameManager.LoadData();
    }

    public void OpenBoat()
    {
        gameManager.paused = false;

        SceneManager.LoadScene("Boat");
    }
}
