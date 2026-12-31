using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.UI;

public class PlayerMovement : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    private Rigidbody rb;
    public bool allowMovement;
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
    private Animator anim;
    private Vector2 rotationCurrent;
    public bool hasMoved;
    public bool hasInteracted;
    //public Collider bottomCollider;
    void Start()
    {
        hasMoved = false;
        allowMovement = true;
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
        // if (movement != Vector3.zero)
        // {
        //     anim.SetBool("Walking", true);
        // } else
        // {
        //     anim.SetBool("Walking", false);
        // }
        
        if (movement != Vector3.zero && allowMovement)
        {
            hasMoved = true;
            Vector3 newPos = transform.position + (movement.normalized*speed);
            gameObject.GetComponent<Rigidbody>().MovePosition(newPos);
            //gameObject.transform.Translate(movement*speed);
            // transform.rotation = Quaternion.LookRotation(movement);
        }
        //transform.position = Vector3.MoveTowards(transform.position, movement, 1.0f);
        //gameObject.transform.Translate(movement*speed);
        //Vector3.RotateTowards(gameObject.transform.position, movement, 1.0f, 1.0f);
        
        

    }

    private void OnMove(InputValue movementValue)
    {
        Vector2 movementVector;
        if (allowMovement)
        {
            movementVector = movementValue.Get<Vector2>();
        } else
        {
            movementVector = Vector2.zero;
        }
        

        // RaycastHit hit;
        // if (Physics.Raycast(transform.position, -Vector3.up, out hit)) {
		// 	if (hit.collider.gameObject.name == "Ground") {
        //         Debug.Log("touching ground");
		// 		float distanceToGround = hit.distance;
		// 		transform.Translate(new Vector3(transform.position.x, transform.position.y + distanceToGround, transform.position.z));
        //         // Vector3 position = transform.position;
        //         // position.y = hit.point.y + 2.0f;
		// 	}
		// }
        // else if (Physics.Raycast(transform.position, Vector3.up, out hit)) {
		// 	if (hit.collider.gameObject.name == "Ground") {
        //         Debug.Log("ground above me");
		// 		float distanceToGround = hit.distance;
        //         transform.Translate(new Vector3(transform.position.x, transform.position.y + distanceToGround, transform.position.z));
		// 		// Vector3 position = transform.position;
        //         // position.y = hit.point.y + 2.0f;
		// 	}
		// }
        movementX = movementVector.x;
        movementY = movementVector.y;
        //rotationCurrent.x = movementX;
        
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

    public void OnInteract()
    {
        //Debug.Log("e hit, will interact");
        if (canInteract)
        {
            hasInteracted = true;
            //Debug.Log("can interact");
            if (interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Swimmer>() != null)
            {
                interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Swimmer>().interact();
            } else if (interactCollider.GetComponent<Interact>().interactedObject.GetComponent<Tanner>() != null)
            {
                //Debug.Log("tanner interact");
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
        //Debug.Log("jump allowed");
        canJump = true;
    }

    public void denyJump()
    {
        //Debug.Log("jump denied");
        canJump = false;
    }

    public Vector3 getMovement()
    {
        Vector3 movement = new Vector3(movementX, 0.0f, movementY);
        return movement;
    }

    // private void OnEnable() {
    //     gameObject.GetComponent<InputAction>().Enable();
    // }

    // private void OnDisable() {
    //     gameObject.GetComponent<InputAction>().Disable();
    // }
    //

    // void OnCollisionEnter(Collision collision)
    // {
    //     if (collision.collider.gameObject.tag == "Wall")
    //     {
    //         movementX = 0.0f;
    //         movementY = 0.0f;
    //     }
    // }

}
