using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.LowLevel;
using UnityEngine.InputSystem.UI;
using UnityEngine.SceneManagement;
using System.Collections.Generic;

public class PlayerMovement : MonoBehaviour
{
    public Camera mainCam;
    public Animator anim;
    public GameObject pauseMenu;
    public GameObject endOfDayScreen;
    public Rigidbody rb;
    public float moveSpeed;
    public float accel;
    public GUN gun;
    public ControllerMenuNav menuNav;

    public List<GameObject> extraMenus = new List<GameObject>();

    private Vector2 mouse = Vector2.zero;

    Vector2 moveDirection = Vector2.zero;
    Vector2 lookDirection = Vector2.zero;
    bool paused = false;
    private bool hadMouseWhenPaused = false;
    private bool usingController = false;
    private bool dayOver;

    private GameManager gameManager;
    private AudioManager audioManager;
    private ControlsManager controlsManager;

    private void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();

        if (GameObject.FindWithTag("Controls Manager") != null)
        {
            controlsManager = GameObject.FindWithTag("Controls Manager").GetComponent<ControlsManager>();
        }

        if (GameObject.FindWithTag("Audio Manager") != null) 
        { 
            audioManager = GameObject.FindWithTag("Audio Manager").GetComponent<AudioManager>();
        }

        gameManager.CursorLock(true);
        gameManager.warned = false;
    }
    private void Update()
    {
        usingController = controlsManager.usingController;

        if (gameManager.dayClock >= 660 && !dayOver && (gun == null || gun.reeling == false))
        {
            endOfDayScreen.SetActive(true);
            gameManager.CursorLock(false);
            dayOver = true;
        }
        // PLAYER AND CAMERA MOVEMENT

        anim.SetBool("Walking", Mathf.Abs(moveDirection.x) + Mathf.Abs(moveDirection.y) > 0 && !Cursor.visible);
        moveDirection = controlsManager.move.ReadValue<Vector2>();

        if (Cursor.visible == false)
        {
            rb.constraints = RigidbodyConstraints.FreezeRotation;


            if (usingController && (gun == null || !gun.aiming))
                lookDirection = controlsManager.look.ReadValue<Vector2>() * 6;
            else
                lookDirection = controlsManager.look.ReadValue<Vector2>();

            mouse.x += lookDirection.x * gameManager.lookSpeed;
            mouse.y += lookDirection.y * gameManager.lookSpeed;
            mouse.y = Mathf.Clamp(mouse.y, -90, 90);

            //Debug.Log(controlsManager.look.ReadValue<Vector2>());

            transform.rotation = Quaternion.Euler(0, mouse.x, 0);
            mainCam.transform.rotation = Quaternion.Euler(-mouse.y, mouse.x, 0);
        }
        else if (Cursor.visible == true)
        {
            rb.constraints = RigidbodyConstraints.FreezeAll; 
        }

        if (controlsManager.pause.WasPressedThisFrame() && !paused) // Pause
        {
            bool menuWasActive = false;
            foreach (GameObject menu in extraMenus)
            {
                if (menu.activeInHierarchy)
                {
                    menu.SetActive(false);
                    menuWasActive = true;
                    gameManager.CursorLock(true);
                }
            }
            if (menuWasActive) return;
            paused = true;
            //Time.timeScale = 0f;
            gameManager.paused = true;
            pauseMenu.SetActive(paused);

            if (Cursor.visible)
                hadMouseWhenPaused = true;
            else if (!Cursor.visible)
                hadMouseWhenPaused = false;

            gameManager.CursorLock(false);

            if (audioManager != null)
                audioManager.EnableOrDisableAudio(false);

            menuNav.SelectNewMenu(pauseMenu.transform.GetChild(0).gameObject);
        }

        else if (controlsManager.pause.WasPressedThisFrame() && paused) // Unpause
        {
            Unpause();
        }
    }

    private void FixedUpdate()
    {
        if (Cursor.visible == false)
        {
            Vector2 input = Vector2.ClampMagnitude(moveDirection, 1);
            Vector3 targetVelocity =
                (transform.forward * input.y * moveSpeed) +
                (transform.right * input.x * moveSpeed);

            rb.linearVelocity = Vector3.MoveTowards(rb.linearVelocity, targetVelocity, accel * Time.fixedDeltaTime);
        }
    }
    
    public void Upgrade(int i)
    {
        gameManager.Upgrade(i);
    }
    public void FastTravel(bool i)
    {
        gameManager.FastTravel(i);
    }
    public void setLocation(int i)
    {
        gameManager.setLocation(i);
    }
    public void newDay(bool b)
    {
        gameManager.NewDay(b);
        dayOver = false;
    }
    public void CursorLock(bool i)
    {
        gameManager.CursorLock(i);
    }
    public void Unpause()
    {
        paused = false;
        //Time.timeScale = 1f;
        gameManager.paused = false;
        pauseMenu.SetActive(paused);
        pauseMenu.transform.GetChild(0).gameObject.SetActive(true);
        pauseMenu.transform.GetChild(1).gameObject.SetActive(false);
        if (!hadMouseWhenPaused) gameManager.CursorLock(true);

        if (audioManager != null)
            audioManager.EnableOrDisableAudio(true);

        menuNav.SelectNewMenu(menuNav.gameObject);
    }
    public void ReturnToMain()
    {
        SceneManager.LoadScene("Title Screen");
    }


    private void OnTriggerEnter(Collider other)
    {
        if (other.tag == "WheelBox" && gun != null)
        {
            gun.atWheel = true;
        }
        if (other.tag == "Creak")
        {
            audioManager.PlayAudio(UnityEngine.Random.Range(8, 11));
        }
    }
    private void OnTriggerExit(Collider other)
    {
        if (other.tag == "WheelBox" && gun != null)
        {
            gun.atWheel = false;
        }
    }
}
