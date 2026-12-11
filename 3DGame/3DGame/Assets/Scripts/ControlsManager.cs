using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.Controls;

public class ControlsManager : MonoBehaviour
{
    [HideInInspector] public PlayerControls controls;

    [HideInInspector] public bool usingController;

    [HideInInspector] public InputAction move;
    [HideInInspector] public InputAction look;
    [HideInInspector] public InputAction pause;

    [HideInInspector] public InputAction aim;
    [HideInInspector] public InputAction fire;
    [HideInInspector] public InputAction reel;
    [HideInInspector] public InputAction A;
    [HideInInspector] public InputAction B;
    [HideInInspector] public InputAction X;
    [HideInInspector] public InputAction Y;
    [HideInInspector] public InputAction interact;
    [HideInInspector] public InputAction MenuNavBackwards;
    [HideInInspector] public InputAction MenuNavForwards;

    private GameManager gameManager;

    private void Awake()
    {
        controls = new PlayerControls();

        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();
        usingController = gameManager.usingController;
    }

    private void OnEnable()
    {
        controls.PlayerCT.Enable();
        controls.PlayerKB.Enable();

        move.Enable();
        look.Enable();
        pause.Enable();

        aim.Enable();
        fire.Enable();
        reel.Enable();
        A.Enable();
        B.Enable();
        X.Enable();
        Y.Enable();
        interact.Enable();
        MenuNavBackwards.Enable();
        MenuNavForwards.Enable();
        A = controls.PlayerCT.A;
        B = controls.PlayerCT.B;
        X = controls.PlayerCT.X;
        Y = controls.PlayerCT.Y;
        MenuNavBackwards = controls.PlayerCT.MenuNavBackwards;
        MenuNavForwards = controls.PlayerCT.MenuNavForwards;

        InputSystem.onDeviceChange += OnDeviceChanged;
        InputSystem.onActionChange += OnMovePerformed;

        ChangeInputType(usingController);
    }
    private void OnDisable()
    {
        controls.PlayerCT.Disable();
        controls.PlayerKB.Disable();

        move.Disable();
        look.Disable();
        pause.Disable();

        aim.Disable();
        fire.Disable();
        reel.Disable();
        A.Disable();
        B.Disable();
        X.Disable();
        Y.Disable();
        interact.Disable();
        MenuNavBackwards.Disable();
        MenuNavForwards.Disable();

        InputSystem.onDeviceChange -= OnDeviceChanged;
        InputSystem.onActionChange -= OnMovePerformed;
    }

    public void ChangeInputType(bool usingController)
    {
        if (usingController)
        {
            move = controls.PlayerCT.Move;
            look = controls.PlayerCT.Look;
            pause = controls.PlayerCT.Pause;

            aim = controls.PlayerCT.Aim;
            fire = controls.PlayerCT.Fire;
            reel = controls.PlayerCT.Reel;

            interact = controls.PlayerCT.Interact;
        }
        else if (!usingController)
        {
            move = controls.PlayerKB.Move;
            look = controls.PlayerKB.Look;
            pause = controls.PlayerKB.Pause;

            aim = controls.PlayerKB.Aim;
            fire = controls.PlayerKB.Fire;
            reel = controls.PlayerKB.Reel;

            interact = controls.PlayerKB.Interact;
        }
        gameManager.usingController = usingController;
    }
    public void OnMovePerformed(object obj, InputActionChange change)
    {
        // Only trigger when an action is actively performed
        if (change == InputActionChange.ActionStarted || change == InputActionChange.ActionPerformed)
        {
            var action = (InputAction)obj;
            var control = action.activeControl;
            InputDevice device = action.activeControl.device;

            if (device is Gamepad && !usingController && !IsStickInput(control))
            {
                usingController = true;
                ChangeInputType(usingController);
            }
            else if ((device is Keyboard || device is Mouse) && usingController && !IsMouseInput(control))
            {
                usingController = false;
                ChangeInputType(usingController);
            }
        }
    }
    private void OnDeviceChanged(InputDevice device, InputDeviceChange change)
    {
        if (device is Gamepad)
        {
            switch (change)
            {
                case InputDeviceChange.Disconnected:
                    break;
                case InputDeviceChange.Reconnected:
                    break;
                case InputDeviceChange.Added:
                    break;
                case InputDeviceChange.Removed:
                    break;
            }
            ChangeInputType(usingController);
        }
    }
    private bool IsStickInput(InputControl control)
    {
        while (control != null)
        {
            if (control is StickControl)
                return true;

            control = control.parent;
        }

        return false;
    }
    private bool IsMouseInput(InputControl control)
    {
        while (control != null)
        {
            if (control is Mouse)
                return true;

            control = control.parent;
        }

        return false;
    }
}
