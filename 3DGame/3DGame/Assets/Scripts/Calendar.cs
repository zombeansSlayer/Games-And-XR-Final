using UnityEngine;
using TMPro;

public class Calendar : MonoBehaviour
{
    public TextMeshProUGUI dayText;
    private GameManager gameManager;

    private void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        dayText.text = $"Day {gameManager.day}";
    }
}