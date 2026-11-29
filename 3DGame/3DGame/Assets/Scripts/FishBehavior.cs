using UnityEngine;
using System.Collections.Generic;

public class FishBehavior : MonoBehaviour
{
    public float flyingSpeed;
    public float angryModifier;
    public float reelModifier;
    public float sizeModifier;
    public int AILevel;
    public GameObject fish;
    [SerializeField] private Animator anim;
    [SerializeField] private Material causticMat;
    [SerializeField] private Material water;

    private List<List<Transform>> FishAreaBounds = new List<List<Transform>>();
    private List<Transform> FishBox;
    private int patience;
    private float moveTimer;
    private Vector3 floatingPosition;
    private Vector3 floatingPosition2;

    private GameManager gameManager;

    private void Start()
    {
        gameManager = GameObject.FindWithTag("Game Manager").GetComponent<GameManager>();

        List<float> sizes = new List<float> { };

        for (int i = 0; i < gameManager.itemsLevel[2] + 1; i++)
        {
            if (gameManager.location == 1) sizes.Add(Random.Range(0.6f, 1f));
            else if (gameManager.location == 2) sizes.Add(Random.Range(0.9f, 1.2f));
            else if (gameManager.location == 3) sizes.Add(Random.Range(1.2f, 2f));
            else if (gameManager.location == 4) sizes.Add(Random.Range(2f, 2.9f));
            else if (gameManager.location == 5) sizes.Add(Random.Range(2.9f, 3.5f));
            else if (gameManager.location == 6) sizes.Add(Random.Range(1f, 1.5f) + gameManager.itemsLevel[2]);
        }
        float currentBiggest = 0;
        foreach (float size in sizes)
        {
            if (size > currentBiggest)
                currentBiggest = size;
        }

        sizeModifier = currentBiggest;

        transform.localScale = Vector3.one * sizeModifier * 10;
        //sizeModifier = (transform.localScale.x + transform.localScale.y + transform.localScale.z) / 45;

        foreach (GameObject t in GameObject.FindGameObjectsWithTag("Bounds"))
        {
            List<Transform> boxBounds = new List<Transform> { t.transform.GetChild(0), t.transform.GetChild(1) };
            FishAreaBounds.Add(boxBounds);
        }
        AILevel = 0;
        FishBox = FishAreaBounds[Random.Range(0, FishAreaBounds.Count)];
        gameObject.transform.position = new Vector3(Random.Range(FishBox[0].position.x, FishBox[1].position.x), -0.6f, Random.Range(FishBox[0].position.z, FishBox[1].position.z));
        floatingPosition2 = new Vector3(Random.Range(FishBox[0].position.x, FishBox[1].position.x), -0.8f, Random.Range(FishBox[0].position.z, FishBox[1].position.z));
        floatingPosition = floatingPosition2;
        moveTimer = 0;
        patience = Random.Range(5, 8);
    }

    private void Update()
    {
        if (gameManager.paused)
            return;

        anim.SetInteger("FishAI", AILevel);

        moveTimer -= Time.deltaTime;

        causticMat.mainTextureOffset = water.mainTextureOffset;

        if (moveTimer <= 0 && AILevel == 1 || floatingPosition2 == floatingPosition && AILevel == 1)
        {
            moveTimer = Random.Range(0.5f, 1.5f);
            floatingPosition2 = new Vector3(Random.Range(FishBox[0].position.x, FishBox[1].position.x), -0.8f, Random.Range(FishBox[0].position.z, FishBox[1].position.z));
            if (patience <= 0) AILevel = 2;
            patience--;
        }
        else if (AILevel == 2)
        {
            floatingPosition2 = new Vector3(0, -10, 0);
            if (moveTimer <= 0)
            {
                Destroy(gameObject);
            }
        }
        else if (AILevel == 3)
        {
            Vector3 playerDir = GameObject.FindWithTag("Player").transform.position;
            floatingPosition = new Vector3(playerDir.x, playerDir.y - 0.6f, playerDir.z);
        }
        else if (floatingPosition2 == floatingPosition && AILevel == 0)
        {
            moveTimer = Random.Range(0.5f, 2f);
            floatingPosition2 = new Vector3(Random.Range(FishBox[0].position.x, FishBox[1].position.x), -0.8f, Random.Range(FishBox[0].position.z, FishBox[1].position.z));
        }

        float nearModifier = 1;

        if (Vector3.Distance(gameObject.transform.position, floatingPosition) < 1 && AILevel != 3)
            nearModifier = Vector3.Distance(gameObject.transform.position, floatingPosition);
        else if (transform.position.y >= -0.4f && AILevel == 3)
            nearModifier = -transform.position.y + 0.6f;

        if (AILevel == 1 || AILevel == 2)
        {
            gameObject.transform.position = Vector3.MoveTowards(gameObject.transform.position, floatingPosition, flyingSpeed * angryModifier * Time.deltaTime * sizeModifier * nearModifier);
            floatingPosition = Vector3.MoveTowards(floatingPosition, floatingPosition2, flyingSpeed * angryModifier * Time.deltaTime * sizeModifier);
        }

        else if (AILevel == 3)
            gameObject.transform.position = Vector3.MoveTowards(gameObject.transform.position, floatingPosition, reelModifier * Time.deltaTime * nearModifier);

        else if (AILevel == 0)
        {
            gameObject.transform.position = Vector3.MoveTowards(gameObject.transform.position, floatingPosition, flyingSpeed * sizeModifier * Time.deltaTime * nearModifier);
            floatingPosition = Vector3.MoveTowards(floatingPosition, floatingPosition2, flyingSpeed * sizeModifier * Time.deltaTime);
        }

        if (AILevel == 3 && Vector3.Distance(transform.position, floatingPosition) > 14)
        {
            AILevel = 2;
            GameObject.FindWithTag("Gun").GetComponent<GUN>().BreakAwayFish();
        }

        transform.LookAt(floatingPosition);
        if (AILevel < 2)
            transform.localEulerAngles = new Vector3(0, transform.localEulerAngles.y + 180, 0);
        else if (AILevel == 2)
            transform.localEulerAngles = new Vector3(90, transform.localEulerAngles.y + 180, 0);
        else
            transform.localEulerAngles = new Vector3(0, transform.localEulerAngles.y, 0);
    }
}
