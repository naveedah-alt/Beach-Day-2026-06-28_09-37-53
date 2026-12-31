using System.Collections.Generic;
using NUnit.Framework;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class PauseMenu : MonoBehaviour
{
    public List<ItemPause> pauseItems;
    public Image pamphlet;
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        
    }

    public void ClosePause()
    {
        // SceneManager.UnloadSceneAsync(2);
        for (int i = 0; i < pauseItems.Count; i++)
        {
            pauseItems[i].gameObject.SetActive(false);
            Time.timeScale = 1;
        }
    }

    public void LoadMenu()
    {
        SceneManager.LoadScene(0);
    }

    public void LoadPause()
    {
        for (int i = 0; i < pauseItems.Count; i++)
        {
            pauseItems[i].gameObject.SetActive(true);
            Time.timeScale = 0;
        }
        // SceneManager.LoadScene(2);
    }

    public void LoadPamphlet()
    {
        pamphlet.gameObject.SetActive(true);
    }
}
