using UnityEngine;

public class Swimmer : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public bool willDrown;
    public float lifeSpan;
    public float timeSpawned;
    public float maxX;
    public float minX;
    public float maxZ;
    public float minZ;
    public float y;
    public bool saved;
    public Animator anim;
    public GameObject mapIcon;
    
    void Start()
    {
        anim = gameObject.GetComponent<Animator>();
        // timeSpawned = 0.0f;
        saved = false;
        int drownChance = Random.Range(0, 2);
        willDrown = drownChance==1;
        lifeSpan = Random.Range(20.0f, 40.0f);
    }

    // Update is called once per frame
    void Update()
    {
        
    }

    public void interact()
    {
        saved = true;
    }

    public Vector3 getRandomPosition()
    {
        return new Vector3(Random.Range(minX, maxX), y, Random.Range(minZ, maxZ));
    }

    public void kill()
    {
        DestroyImmediate(gameObject);
    }

}
