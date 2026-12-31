using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class GameOver : MonoBehaviour
{
    public List<GameOverItem> gameOverItems;
    public List<Button> otherUI;
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        
    }
    public void LoadGame()
    {
        
        // for (int i = 0; i < gameOverItems.Count; i++)
        // {
        //     gameOverItems[i].gameObject.SetActive(false);
            
        // }
        Time.timeScale = 1;
        SceneManager.LoadScene(SceneManager.GetActiveScene().buildIndex);
    }

    public void LoadMenu()
    {
        SceneManager.LoadScene(0);
    }

    public void LoadGameOver()
    {
        for (int i = 0; i < otherUI.Count; i++)
        {
            otherUI[i].enabled = false;
        }
        for (int i = 0; i < gameOverItems.Count; i++)
        {
            gameOverItems[i].gameObject.SetActive(true);
            Time.timeScale = 0;
        }
    }
}
