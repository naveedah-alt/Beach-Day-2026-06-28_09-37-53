using System;
using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.SceneManagement;



public class TutorialGameManager : MonoBehaviour
{
    public DialogueHandler dialogueHandler;
    public GameManager gameManager;
    public PlayerMovement playerMovement;
    public TMP_Text wasdDirections;
    public TMP_Text eDirections;
    void Start()
    {
        dialogueHandler.displayingDialogue = true;
        dialogueHandler.pauseIndex = 9;
        playerMovement.allowMovement = false;
    }

    // Update is called once per frame
    void Update()
    {
        if (dialogueHandler.currentIndex == 9)
        { 
            dialogueHandler.displayingDialogue = false;
            playerMovement.allowMovement = true;
            if (!playerMovement.hasMoved)
            {
                wasdDirections.gameObject.SetActive(true);
            } else
            {
                wasdDirections.gameObject.SetActive(false);
                if (!playerMovement.hasInteracted)
                {
                    eDirections.gameObject.SetActive(true);
                } else
                {
                    eDirections.gameObject.SetActive(false);
                }
            }
            if (gameManager.swimmersSaved + gameManager.tannersSaved >= 2)
            {
                dialogueHandler.pauseIndex = 50;
                dialogueHandler.displayingDialogue = true;
                playerMovement.allowMovement = false;
            }
        } else
        {
            dialogueHandler.displayingDialogue = true;
            dialogueHandler.pauseIndex = 9;
            playerMovement.allowMovement = false;
        }
        if (dialogueHandler.currentIndex == 16)
        {
            SceneManager.LoadScene(1);
        }
        
        
        //  else if (dialogueHandler.currentIndex == 8 )
        // {
        //     dialogueHandler.displayingDialogue = false;
        //     playerMovement.allowMovement = true;
        // }
    }
}
