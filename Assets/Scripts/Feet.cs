using UnityEngine;

public class Feet : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public PlayerMovement body;
    //public Collider feetCollider;
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        
    }

    void OnTriggerEnter(Collider other)
    {
        if (other.gameObject.tag == "Ground")
        {
            Debug.Log("entering collision");
            body.allowJump();
        }
    }

    void OnTriggerExit(Collider other)
    {
        if (other.gameObject.tag == "Ground")
        {
            Debug.Log("leaving collision");
            body.denyJump();
        }
    }
    // void OnCollisionEnter(Collision collision)
    // {
    //     //Debug.Log("entering collision");
        
    //     // body.allowJump();
    //     if (collision.gameObject.tag == "Ground")
    //     {
    //         Debug.Log("entering collision");
    //         body.allowJump();
    //     }
    // }

    // void OnCollisionExit(Collision collision)
    // {
    //     //Debug.Log("leaving collision");
        
    //     // body.denyJump();
        
    //     if (collision.gameObject.tag == "Ground")
    //     {
    //         Debug.Log("leaving collision");
    //         body.denyJump();
    //     }
        
    // }
}
