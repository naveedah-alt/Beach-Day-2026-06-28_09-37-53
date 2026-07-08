using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.UI;

public class PlayerMovement : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    private Rigidbody rb;
    private float movementX;
    private float movementY;
    private float movementZ;
    public float speed = 1;
    public float jumpY = 0.0f;
    public PlayerInput inputAction;
    [SerializeField]
    private bool canJump = false;

    public SphereCollider interactCollider;

    public bool canInteract;
    //public Collider bottomCollider;
    void Start()
    {
        canInteract = false;
        rb = GetComponent<Rigidbody>();
        inputAction = GetComponent<PlayerInput>();
    }

    // Update is called once per frame
    void Update()
    {
        // if (inputAction.actions) {
        //     Jump();
        // }
    }


    void FixedUpdate()
    {
        Vector3 movement = new Vector3(movementX, 0.0f, movementY);
        //rb.AddForce(movement * speed, ForceMode.VelocityChange);
        gameObject.transform.Translate(movement*speed);
    }

    private void OnMove(InputValue movementValue)
    {
    Vector2 movementVector = movementValue.Get<Vector2>();
    
        movementX = movementVector.x;
        movementY = movementVector.y;
    }

    private void OnJump() {
        // *Do your jump here*
        // if (bottomCollider.)
        // {
            
        // }
        if (canJump)
        {
           Vector3 jumpMovement = new Vector3(0.0f, jumpY, 0.0f);
           rb.AddForce(jumpMovement, ForceMode.Impulse); 
           
        }
        
    }

    void OnInteract()
    {
        Debug.Log("e hit, will interact");
        if (canInteract)
        {
            if (interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Swimmer>() != null)
            {
                interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Swimmer>().interact();
            } else if (interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Tanner>() != null)
            {
                interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Tanner>().interact();
            } else if (interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Trash>() != null)
            {
                interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Trash>().interact();
            }
            //interactCollider.GetComponent<Interact>().interactedObject
        }
    }

    public void allowJump()
    {
        Debug.Log("jump allowed");
        canJump = true;
    }

    public void denyJump()
    {
        Debug.Log("jump denied");
        canJump = false;
    }
                
    // private void OnEnable() {
    //     gameObject.GetComponent<InputAction>().Enable();
    // }
                
    // private void OnDisable() {
    //     gameObject.GetComponent<InputAction>().Disable();
    // }
    //

}
