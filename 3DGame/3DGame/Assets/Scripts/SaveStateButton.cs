using UnityEngine;

public class SaveStateButton : MonoBehaviour
{
    private GameManager gameManager;
    private ControllerMenuNav menuNav;
    public GameObject confirmationMenu;
    public int state;

    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        menuNav = GameObject.Find("MenuNav").GetComponent<ControllerMenuNav>();
    }

    public void loadStateData()
    {
        switch (state)
        {
            case -1:
                gameManager.LoadData();
                break;
            case 0:
                gameManager.saveDataAtGunpoint = true;
                break;
            case 1:
                gameManager.LoadDayData(1);
                break;
            case 2:
                gameManager.LoadDayData(2);
                break;
            case 3:
                gameManager.LoadDayData(3);
                break;
            case 4:
                gameManager.LoadDayData(4);
                break;
            case 5:
                gameManager.LoadDayData(5);
                break;
            case 6:
                gameManager.LoadDayData(6);
                break;
            case 7:
                gameManager.LoadDayData(7);
                break;
            case 8:
                gameManager.LoadDayData(8);
                break;
        }
        confirmationMenu.SetActive(true);
        menuNav.SelectNewMenu(confirmationMenu);
    }
}
