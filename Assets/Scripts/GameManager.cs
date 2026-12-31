using System;
using System.Collections.Generic;
using System.Dynamic;
using TMPro;
using UnityEngine;
using UnityEngine.UI;



public class GameManager : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    
    public List<Swimmer> activeSwimmers;
    public List<Tanner> activeTanners;
    public List<Trash> activeTrash;
    public List<Swimmer> swimmerPrefabs;
    public List<Tanner> tannerPrefabs;
    public Swimmer swimmer;
    public Tanner tanner;
    public Trash trash;
    private int maxTrashCount;
    private float timeBetweenSpawnSwimmer;
    private float timeBetweenSpawnTanner;
    private float timeBetweenSpawnTrash;
    private float currentTime;
    private float timeLastSwimmer;
    private float timeLastTanner;
    private float timeLastTrash;
    public int score;
    public TextMeshProUGUI numberOfSwimmers;
    public TextMeshProUGUI numberOfTanners;
    public TextMeshProUGUI numberOfTrash;
    public TextMeshProUGUI scoreDisplay;
    public TextMeshProUGUI timer;
    public PlayerMovement player;
    public int swimmersSaved;
    public int tannersSaved;
    public int trashSaved;
    public int duration = 93;
    public int timeRemaining;
    public bool isCountingDown = false;
    public Material franticMaterial;
    [SerializeField] private LayerMask hitLayers;
    public Canvas canvas;
    public bool timerOn;

    //Start with a select number of each
    void Start()
    {
        //timerOn = true;
        Time.timeScale = 1;
        if (!isCountingDown) {
            isCountingDown = true;
            timeRemaining = duration;
            Invoke ( "_tick", 1f );
        } 
        swimmersSaved = 0;
        activeSwimmers = new List<Swimmer>();
        activeTanners = new List<Tanner>();
        activeTrash = new List<Trash>();
        currentTime = Time.time;
        timeBetweenSpawnSwimmer = UnityEngine.Random.Range(5.0f, 15.0f);
        timeBetweenSpawnTanner = UnityEngine.Random.Range(10.0f, 15.0f);
        timeBetweenSpawnTrash = UnityEngine.Random.Range(5.0f, 10.0f);
        int startRandomSpawnIndex = UnityEngine.Random.Range(0, 3);
        if (startRandomSpawnIndex == 0)
        {
            spawnNewSwimmer();
        } else if (startRandomSpawnIndex == 1)
        {
            spawnNewTanner();
        } else if (startRandomSpawnIndex == 2)
        {
            spawnNewSwimmer();
            spawnNewTanner();
        };
        for (int i = 0; i < UnityEngine.Random.Range(6, 12); i++)
        {
            spawnNewTrash();
        }
    }

    // Update is called once per frame
    void Update()
    {
        if (timeRemaining <= 0)
        {
            player.allowMovement = false;
            canvas.GetComponent<GameOver>().LoadGameOver();
        }
        if (timeRemaining%60 < 10)
        {
            timer.text = Math.Floor((double)timeRemaining/60) + ":0" + timeRemaining%60;
        } else
        {
            timer.text = Math.Floor((double)timeRemaining/60) + ":" + timeRemaining%60;
        }
        scoreDisplay.text = score.ToString();
        numberOfSwimmers.text = swimmersSaved.ToString();
        numberOfTanners.text = tannersSaved.ToString();
        numberOfTrash.text = trashSaved.ToString();
        currentTime = Time.time;
        refreshSwimmers();
        refreshTanners();
        refreshTrash();
        if (currentTime - timeLastSwimmer >= timeBetweenSpawnSwimmer)
        {
           spawnNewSwimmer(); 
        };
        if (currentTime - timeLastTanner >= timeBetweenSpawnTanner)
        {
           spawnNewTanner(); 
        };
        if (currentTime - timeLastTrash >= timeBetweenSpawnTrash)
        {
           spawnNewTrash(); 
        };
        
    }

    void refreshSwimmers()
    {
        for (int i = 0; i < activeSwimmers.Count; i++)
        {
            if (activeSwimmers[i].saved)
            {
                swimmersSaved++;
                //Swimmer deleteSwimmer = activeSwimmers[i];
                activeSwimmers[i].kill();
                if (activeSwimmers[i].willDrown)
                {
                    activeSwimmers.Remove(activeSwimmers[i]);
                    score += 20;
                } else
                {
                    activeSwimmers.Remove(activeSwimmers[i]);
                    score += 10;
                }   
            } else if (activeSwimmers[i].willDrown)
            {
                if (currentTime - activeSwimmers[i].timeSpawned >= activeSwimmers[i].lifeSpan)
                {
                    activeSwimmers[i].kill();
                    activeSwimmers.Remove(activeSwimmers[i]);
                    score -= 20;
                }
                if (currentTime - activeSwimmers[i].timeSpawned <= 5.0f)
                {
                    activeSwimmers[i].anim.SetBool("Frantic", true);
                    activeSwimmers[i].mapIcon.GetComponent<MeshRenderer>().material = franticMaterial;
                }
            }
        }
    }

    void refreshTanners()
    {
        for (int i = 0; i < activeTanners.Count; i++)
        {
            if (activeTanners[i].saved)
            {
                tannersSaved++;
                //Tanner deleteTanner = activeTanners[i];
                activeTanners[i].kill();
                if (activeTanners[i].willBurn)
                {
                    activeTanners.Remove(activeTanners[i]);
                    score += 10;
                } else
                {
                    activeTanners.Remove(activeTanners[i]);
                    score += 5;
                }   
            } else if (activeTanners[i].willBurn)
            {
                if (currentTime - activeTanners[i].timeSpawned >= activeTanners[i].lifeSpan)
                {
                    activeTanners[i].kill();
                    activeTanners.Remove(activeTanners[i]);
                    score -= 10;
                }
                if (currentTime - activeTanners[i].timeSpawned <= 5.0f)
                {
                    activeTanners[i].anim.SetBool("Frantic", true);
                    activeTanners[i].mapIcon.GetComponent<MeshRenderer>().material = franticMaterial;
                }
            }
        }
    }

    void refreshTrash()
    {
        for (int i = 0; i < activeTrash.Count; i++)
        {
            if (activeTrash[i].collected)
            {
                trashSaved++;
                //Trash deleteTrash = activeTrash[i];
                activeTrash[i].kill();
                activeTrash.Remove(activeTrash[i]);
                score += 5;
                
            }
        }
    }


    void spawnNewSwimmer()
    {
        Swimmer swimmerTemplate = swimmerPrefabs[UnityEngine.Random.Range(0, swimmerPrefabs.Count)];
        Vector3 position = swimmerTemplate.getRandomPosition();
        position.y = 800.0f;
        RaycastHit hit;
        for (int i = 0; i < activeSwimmers.Count; i++)
        {
            if (position.x==activeSwimmers[i].transform.position.x && position.z==activeSwimmers[i].transform.position.z)
            {
                position = swimmerTemplate.getRandomPosition();
                
            }
        }
        position.y = 800.0f;
        bool hitObstacle = true;
        // Does the ray intersect any objects excluding the player layer
        while (Physics.Raycast(position, transform.TransformDirection(Vector3.down), out hit, Mathf.Infinity, hitLayers) && hitObstacle)
        {
            Debug.Log(hit.collider.gameObject);
            if (hit.collider.gameObject.layer == 8)
            {
                hitObstacle = true;
                Debug.Log("changing swimmer pos");
                position = swimmerTemplate.getRandomPosition();
                position.y = 800.0f;
            } else
            {
                Debug.Log("swimmer pos fine");
                hitObstacle = false;
            }
            
        }
        
        position.y = swimmerTemplate.y;
        //Swimmer newSwimmer = new Swimmer();
        activeSwimmers.Add(Instantiate(swimmerTemplate, position, swimmerTemplate.transform.rotation));
        // activeSwimmers.Add(newSwimmer);
        timeLastSwimmer = Time.time;
        activeSwimmers[activeSwimmers.Count - 1].timeSpawned = Time.time;
        
    }

    void spawnNewTanner()
    {
        Tanner tannerTemplate = tannerPrefabs[UnityEngine.Random.Range(0, tannerPrefabs.Count)];
        Vector3 position = tannerTemplate.getRandomPosition();
        for (int i = 0; i < activeTanners.Count; i++)
        {
            if (position.x==activeTanners[i].transform.position.x && position.z==activeTanners[i].transform.position.z)
            {
                position = tannerTemplate.getRandomPosition();
            }
        }
        RaycastHit hit;
        float yValueSand = 0.0f;
        // Does the ray intersect any objects excluding the player layer
        if (Physics.Raycast(position, Vector3.down, out hit, Mathf.Infinity))
        {
            Debug.Log(hit.transform.gameObject + "tanner");
            while (hit.transform.gameObject.layer == 8)
            {
                position = tannerTemplate.getRandomPosition();
            }
            if (hit.transform.gameObject.layer == 9)
            {
                yValueSand = hit.point.y + tannerTemplate.transform.localScale.y;
                //Debug.Log(yValueSand + "tanner");
                position.y = yValueSand;
            }
        }
        

        //Tanner newTanner = new Tanner();
        activeTanners.Add(Instantiate(tannerTemplate, position, Quaternion.identity));
        //activeTanners.Add(newTanner);
        timeLastTanner = Time.time;
        activeTanners[activeTanners.Count - 1].timeSpawned = Time.time;
    }

    void spawnNewTrash()
    {
        Vector3 position = trash.getRandomPosition();
        for (int i = 0; i < activeTrash.Count; i++)
        {
            if (position.x==activeTrash[i].transform.position.x && position.z==activeTrash[i].transform.position.z)
            {
                position = trash.getRandomPosition();
            }
        }
        RaycastHit hit;
        float yValueSand = 0.0f;
        // Does the ray intersect any objects excluding the player layer
        if (Physics.Raycast(position, Vector3.down, out hit, Mathf.Infinity))
        {
            //Debug.Log(hit.transform.gameObject + "trash");
            while (hit.transform.gameObject.layer == 8)
            {
                position = trash.getRandomPosition();
            }
            if (hit.transform.gameObject.layer == 9)
            {
                yValueSand = hit.point.y + trash.transform.localScale.y;
                //Debug.Log(yValueSand + "trash");
                position.y = yValueSand;
            }
        }
        //Debug.Log(yValueSand);

        //Trash newTrash = new Trash();
        activeTrash.Add(Instantiate(trash, position, Quaternion.identity));
        //activeTrash.Add(newTrash);
        timeLastTrash = Time.time;
    }

    private void _tick() {
        if (timerOn)
        {
            timeRemaining--;
            if(timeRemaining > 0) {
                Invoke ( "_tick", 1f );
            } else {
                isCountingDown = false;
            }
        } else
        {
            timeRemaining = timeRemaining;
            Invoke ("_tick", 1f);
        }
        
    }

    private void _pauseTick()
    {
        timeRemaining = timeRemaining;
    }

    public void pauseTimer()
    {
        timerOn = false;
    }

    public void resumeTimer()
    {
        timerOn = true;
    }
}
