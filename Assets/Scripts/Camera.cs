using UnityEngine;

public class Camera : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public GameObject target;
    public float offset;
    public float distance;
    void Start()
    {
        offset = 15.5f;
    }

    // Update is called once per frame
    void Update()
    {
        transform.LookAt(target.transform.position + Vector3.up * offset + (Vector3.back * distance));
    }
}
