using UnityEngine;

public class FastTravel : MonoBehaviour
{
    private GameManager gameManager;
    [SerializeField] private MainMenu mainMenu;
    public bool leaving;

    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
    }

    public void fastTravel()
    {
        gameManager.FastTravel(leaving);
    }
    public void allowTime()
    {
        gameManager.timeMoving = true;
    }
    public void changeLeavingVariable(bool newLeaving)
    {
        leaving = newLeaving;
    }
    public void Play()
    {
        mainMenu.Play();
    }
}
