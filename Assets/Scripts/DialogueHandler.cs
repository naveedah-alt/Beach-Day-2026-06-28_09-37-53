using System.ComponentModel.Design;
using System.Collections.Generic;
using UnityEngine;

public class DialogueHandler : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public CurrentDialogue currentDialogue;
    public List<string> dialogueBank;
    public List<int> speakerBank;
    //have a bank of strings and a speaker bank, both the same length.
    //with each general click on the screen, change the text of the current dialogue to the next in the dialogue bank and the sprite dependent on who is speaking due to speaker bank
    //this only works on a scene by scene basis and if there is no break, we can check for the word break and close the dialogue as a result of this i suppose and then the tutorial game manager can open it back up pending a certain action or another is completed. the tutorial game manager will have references to the dialogue handler and start it upon loading the scene, pausing other ui elements 
    public bool displayingDialogue;
    public GameManager gameManager;
    public List<GameObject> uiItems;
    public int currentIndex;
    public int pauseIndex;
    public bool screenTapped;
    void Start()
    {
        currentIndex = 0;
        pauseIndex = 50;
        initialDialogue();
        screenTapped = false;
    }

    // Update is called once per frame
    void Update()
    {

        if (displayingDialogue)
        {
            currentDialogue.gameObject.SetActive(true);
            gameManager.pauseTimer();
            for (int i = 0; i < uiItems.Count; i++)
            {
                uiItems[i].gameObject.SetActive(false); 
            };
            // currentDialogue.updateText(dialogueBank[0], speakerBank[0]);
            if (screenTapped && currentIndex != pauseIndex)
            {
                currentIndex++;
                currentDialogue.updateText(dialogueBank[currentIndex], speakerBank[currentIndex]);
                screenTapped = false;
            }

        } else
        {
            currentDialogue.gameObject.SetActive(false);
            gameManager.resumeTimer();
            for (int i = 0; i < uiItems.Count; i++)
            {
                uiItems[i].gameObject.SetActive(true); 
            }
        }
    }

    public void initialDialogue()
    {
        currentDialogue.updateText(dialogueBank[0], speakerBank[0]);
    }

    public void tapScreen()
    {
        screenTapped = true;
    }
}
