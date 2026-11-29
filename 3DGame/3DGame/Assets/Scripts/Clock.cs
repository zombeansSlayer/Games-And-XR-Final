using UnityEngine;
using TMPro;

public class Clock : MonoBehaviour
{
    private GameManager gameManager;

    void Awake()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();

        gameManager.clock = GetComponent<TextMeshProUGUI>();
    }
}
