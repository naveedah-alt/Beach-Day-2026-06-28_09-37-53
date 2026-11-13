using UnityEngine;

public class PlayerRotate : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public PlayerMovement parent;
    public Animator anim;
    void Start()
    {
        anim = GetComponent<Animator>();
    }

    // Update is called once per frame
    void Update()
    {
        if (!parent.getMovement().Equals(Vector3.zero) && parent.allowMovement)
        {
            anim.SetBool("Running", true);
            transform.rotation = Quaternion.Slerp (transform.rotation, Quaternion.LookRotation (parent.getMovement()), Time.deltaTime * 5f);
        }
        else
        {
            anim.SetBool("Running", false);
        }
        
    }
}
