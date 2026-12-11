using UnityEngine;

public class KeybindsSwapping : MonoBehaviour
{
    [SerializeField] private GameObject KB;
    [SerializeField] private GameObject CT;

    private ControlsManager gameManager;

    private void Start()
    {
        gameManager = GameObject.FindWithTag("Controls Manager").GetComponent<ControlsManager>();

        Switch(!gameManager.usingController);
    }

    public void SwitchToKeyboard()
    {
        Switch(!gameManager.usingController);
    }

    private void Switch(bool b)
    {
        if (b)
        {
            KB.SetActive(true);
            CT.SetActive(false);
        }
        else
        {
            KB.SetActive(false);
            CT.SetActive(true);
        }
    }
}
