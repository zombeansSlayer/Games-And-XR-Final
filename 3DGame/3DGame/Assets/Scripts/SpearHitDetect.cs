using UnityEngine;

public class SpearHitDetect : MonoBehaviour
{
    public bool hitFish;
    public bool hitOther;
    public bool hitWater;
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
    }
}
