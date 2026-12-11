using UnityEngine;
using UnityEngine.SceneManagement;
using System.IO;
using System.Collections.Generic;
using TMPro;
using System;

public class MainMenu : MonoBehaviour
{
    [SerializeField] private GameObject TitleMenu;
    [SerializeField] private GameObject SettingsMenu;
    [SerializeField] private GameObject SavesMenu;
    [SerializeField] private GameObject KeybindsMenu;
    [SerializeField] private GameObject Buttons;
    [SerializeField] private GameObject ConfirmMenu;
    [SerializeField] private Animator transitionAnim;

    private List<GameObject> saveStateButtons = new List<GameObject>();
    private int selectedSaveStateButton;
    [SerializeField] private GameObject saveStateButtonPrefab;

    private Animator titleAnim;
    private Animator settingsAnim;
    private Animator savesAnim;
    private Animator keybindsAnim;

    private GameManager gameManager;
    private ControlsManager controlsManager;

    void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        controlsManager = GameObject.FindWithTag("Controls Manager").GetComponent<ControlsManager>();

        titleAnim = TitleMenu.GetComponent<Animator>();
        settingsAnim = SettingsMenu.GetComponent<Animator>();
        savesAnim = SavesMenu.GetComponent<Animator>();
        keybindsAnim = KeybindsMenu.GetComponent<Animator>();

        titleAnim.SetTrigger("Enter");



        if (File.Exists(Application.persistentDataPath + $"/TMSSaves/autosave.fish"))
        {
            saveStateButtons.Add(Instantiate(saveStateButtonPrefab, Buttons.transform));
            saveStateButtons[0].GetComponent<RectTransform>().anchoredPosition = Vector2.zero;

            saveStateButtons[0].transform.GetChild(1).gameObject.GetComponent<TextMeshProUGUI>().text = "Auto";

            Data loadedData = gameManager.saveSystem.Load();

            saveStateButtons[0].transform.GetChild(2).gameObject.GetComponent<TextMeshProUGUI>().text = InterpretData(loadedData);
            saveStateButtons[0].GetComponent<SaveStateButton>().state = -1;
            saveStateButtons[0].GetComponent<SaveStateButton>().confirmationMenu = ConfirmMenu;
        }

        for (int i = 1; i <= 8; i++)
        {
            if (File.Exists(Application.persistentDataPath + $"/TMSSaves/day{i}.fish"))
            {
                GameObject newButton = Instantiate(saveStateButtonPrefab, Buttons.transform);
                saveStateButtons.Add(newButton);
                newButton.GetComponent<RectTransform>().anchoredPosition = Vector2.zero;

                newButton.transform.GetChild(1).gameObject.GetComponent<TextMeshProUGUI>().text = $"day {i}";

                Data loadedData = gameManager.saveSystem.LoadDay(i);

                newButton.transform.GetChild(2).gameObject.GetComponent<TextMeshProUGUI>().text = InterpretData(loadedData);
                newButton.GetComponent<SaveStateButton>().state = i;
                newButton.GetComponent<SaveStateButton>().confirmationMenu = ConfirmMenu;
            }
        }

        saveStateButtons.Add(Instantiate(saveStateButtonPrefab, Buttons.transform));

        GameObject currentButton = saveStateButtons[saveStateButtons.Count - 1];
        currentButton.GetComponent<RectTransform>().anchoredPosition = Vector2.zero;
        currentButton.transform.GetChild(1).gameObject.GetComponent<TextMeshProUGUI>().text = "New Game";

        currentButton.GetComponent<SaveStateButton>().state = 0;
        currentButton.GetComponent<SaveStateButton>().confirmationMenu = ConfirmMenu;

        foreach (GameObject button in saveStateButtons) 
        {
            button.SetActive(false);
        }
        selectedSaveStateButton = 0;
        saveStateButtons[0].SetActive(true);
    }

    private void Update()
    {
        if (controlsManager.reel.WasPressedThisFrame())
        {
            Debug.Log("Reel");
        }
    }

    public void OpenSettings()
    {
        titleAnim.SetTrigger("Exit");
        settingsAnim.SetTrigger("Enter");
    }

    public void CloseSettings()
    {
        titleAnim.SetTrigger("Enter");
        settingsAnim.SetTrigger("Exit");
    }

    public void OpenDiff()
    {
        titleAnim.SetTrigger("Exit");
        savesAnim.SetTrigger("Enter");
    }

    public void CloseDiff()
    {
        titleAnim.SetTrigger("Enter");
        savesAnim.SetTrigger("Exit");
    }

    public void OpenKeys()
    {
        settingsAnim.SetTrigger("Exit");
        keybindsAnim.SetTrigger("Enter");
    }

    public void CloseKeys()
    {
        settingsAnim.SetTrigger("Enter");
        keybindsAnim.SetTrigger("Exit");
    }

    //Main Menu Functions
    public void Play()
    {
        if (gameManager.saveDataAtGunpoint == true)
        {
            if (File.Exists(Application.persistentDataPath + $"/TMSSaves/autosave.fish"))
            {
                File.Delete(Application.persistentDataPath + $"/TMSSaves/autosave.fish");
            }
            gameManager.location = 1;
            gameManager.currentCaught = 0;
            gameManager.day = 1;
            gameManager.dayClock = 0;
            gameManager.time = 0;
            gameManager.itemsLevel = new List<int> { 0, 0, 0, 0 };
            gameManager.totalCash = 0;
            gameManager.fishInventory.Clear();
            gameManager.cooler.Clear();
            gameManager.dailyTotal = 0;
            gameManager.dailyCustomers = 0;
            gameManager.dailyFish = 0;
            gameManager.dailyTravelTime = 0;
            gameManager.dailyHit = 0;
            gameManager.dailyMiss = 0;
            gameManager.dailyUpgrades = 0;
            gameManager.saveDataAtGunpoint = false;

            gameManager.saveSystem.Save();

            SceneManager.LoadScene("Exposition");
        }
        else
        {
            gameManager.saveSystem.Save();
            gameManager.paused = false;
            if (gameManager.location > 0)
                SceneManager.LoadScene("Boat");
            else
                SceneManager.LoadScene("Market");
        }
    }

    public void Transition()
    {
        if (gameManager.location == 0 && !gameManager.saveDataAtGunpoint)
            transitionAnim.SetTrigger("Market");
        else
            transitionAnim.SetTrigger("Boat");
    }

    public void Quit()
    {
        Application.Quit();
    }

    public void SetLocation(int i)
    {
        gameManager.setLocation(i);
    }

    public string InterpretData(Data loadedData)
    {
        string clock = "";
        if (loadedData.dayClock < 240)
            clock = $"{MathF.Floor(loadedData.dayClock / 60) + 8}:{(int)(loadedData.dayClock % 60):D2} AM";
        else
        {
            clock = $"{MathF.Floor(loadedData.dayClock / 60) - 3}:{(int)(loadedData.dayClock % 60):D2} PM";
        }

        string locationName = "";
        switch (loadedData.location)
        {
            case 0:
                locationName = "market stand";
                break;
            case 1:
                locationName = "school of minnows";
                break;
            case 2:
                locationName = "big bass reef";
                break;
            case 3:
                locationName = "\"loan\" shark bank";
                break;
            case 4:
                locationName = "waters of the beast";
                break;
            case 5:
                locationName = "chumnobyl";
                break;
            case 6:
                locationName = "cthulhu's watchful gaze";
                break;
            default:
                break;
        }

        return $"${loadedData.totalCash:0.00}\n" +
                $"{loadedData.fishInventory.Count + loadedData.cooler.Count} fish\n\n" +
                $"{clock}\n" +
                $"{locationName}\n\n" +
                $"adv: {loadedData.itemsLevel[0]} str: {loadedData.itemsLevel[1]}\n" +
                $"inc: {loadedData.itemsLevel[2]} mtr: {loadedData.itemsLevel[3]}";
    }

    public void unloadStateData()
    {
        gameManager.LoadData();
        gameManager.saveDataAtGunpoint = false;
    }

    public void SelectDifferentFile(bool ascending)
    {
        if (ascending)
            selectedSaveStateButton++;
        else
            selectedSaveStateButton--;

        if (selectedSaveStateButton < 0)
        {
            selectedSaveStateButton = 0;
        }
        if (selectedSaveStateButton >= saveStateButtons.Count)
        {
            selectedSaveStateButton = saveStateButtons.Count - 1;
        }

        foreach (GameObject button in saveStateButtons)
        {
            button.SetActive(false);
        }
        saveStateButtons[selectedSaveStateButton].SetActive(true);
    }
}
