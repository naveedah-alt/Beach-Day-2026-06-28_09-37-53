//using Microsoft.Unity.VisualStudio.Editor;
using UnityEngine.UI;
using UnityEngine;
using TMPro;

public class CurrentDialogue : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public GameObject textgameobject;
    public Sprite lifeguardSprite;
    public Sprite bossSprite;
    public Sprite infoSheet;
    public UnityEngine.UI.Image canvas;
    
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        
    }

    public void updateText(string dialogue, int speaker)
    {
        if (speaker == 1)
        {
            canvas.sprite = lifeguardSprite;
            canvas.rectTransform.anchoredPosition = new Vector3(0, 80, 0);
        } else if (speaker == 0)
        {
            canvas.sprite = bossSprite;
            canvas.rectTransform.anchoredPosition = new Vector3(0, 80, 0);
        } else if (speaker == 2)
        {
            canvas.rectTransform.anchoredPosition = new Vector3(0, 264, 0);
            canvas.sprite = infoSheet;
            //transform.position.Set(0, 574, 0);
        }
        TMP_Text text = textgameobject.GetComponent<TMP_Text>();
        text.text = dialogue;
    }
}
