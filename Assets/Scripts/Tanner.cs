using UnityEngine;

public class Tanner : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    private float lifeSpan;
    public float maxX;
    public float minX;
    public float maxZ;
    public float minZ;
    public float y;
    public bool saved;
    // public float maxX;
    // public float minX;
    void Start()
    {
        saved = false;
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
