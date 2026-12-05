using UnityEngine;
using UnityEngine.SceneManagement;
using System.Collections.Generic;

public class ExpositionScreen : MonoBehaviour
{
    private GameManager gameManager;
    private ControlsManager controlsManager;

    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        controlsManager = GameObject.FindWithTag("Controls Manager").GetComponent<ControlsManager>();
        gameManager.LoadData();
    }

    void Update()
    {
        if (controlsManager.A.WasPressedThisFrame())
        {
            OpenBoat();
        }
    }

    public void OpenBoat()
    {
        gameManager.paused = false;

        SceneManager.LoadScene("Boat");
    }
}
