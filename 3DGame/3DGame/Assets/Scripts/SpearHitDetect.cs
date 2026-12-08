using UnityEngine;

public class SpearHitDetect : MonoBehaviour
{
    public bool hitFish;
    public bool hitOther;
    public bool hitWater;

    public bool returning;

    private void OnTriggerEnter(Collider other)
    {
        if (other.tag == "Fish")
        {
            hitFish = true;
        }
        else if (other.tag == "Boat" && !hitWater)
        {
            hitOther = true;
        }
        else if (other.tag == "Water")
        {
            hitWater = true;
        }
        else
            return;
        this.enabled = false;
    }
}
