using System.Collections.Generic;
using UnityEngine;

public class GameManager : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    
    public List<Swimmer> activeSwimmers;
    public List<Tanner> activeTanners;
    public List<Trash> activeTrash;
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

    //Start with a select number of each
    void Start()
    {
        activeSwimmers = new List<Swimmer>();
        activeTanners = new List<Tanner>();
        activeTrash = new List<Trash>();
        currentTime = Time.time;
        timeBetweenSpawnSwimmer = Random.Range(20.0f, 30.0f);
        timeBetweenSpawnTanner = Random.Range(60.0f, 80.0f);
        timeBetweenSpawnTrash = Random.Range(60.0f, 80.0f);
        int startRandomSpawnIndex = Random.Range(0, 3);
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
        for (int i = 0; i < Random.Range(2, 6); i++)
        {
            spawnNewTrash();
        }
    }

    // Update is called once per frame
    void Update()
    {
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
                
                //Swimmer deleteSwimmer = activeSwimmers[i];
                activeSwimmers[i].kill();
                activeSwimmers.Remove(activeSwimmers[i]);
                score += 20;
                
            } else if (activeSwimmers[i].willDrown)
            {
                if (currentTime - activeSwimmers[i].timeSpawned >= activeSwimmers[i].lifeSpan)
                {
                    activeSwimmers[i].kill();
                    activeSwimmers.Remove(activeSwimmers[i]);
                    score -= 20;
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
                
                //Tanner deleteTanner = activeTanners[i];
                activeTanners[i].kill();
                activeTanners.Remove(activeTanners[i]);
                score += 10;
                
            } else if (activeTanners[i].willBurn)
            {
                if (currentTime - activeTanners[i].timeSpawned >= activeTanners[i].lifeSpan)
                {
                    activeTanners[i].kill();
                    activeTanners.Remove(activeTanners[i]);
                    score -= 10;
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
                
                //Trash deleteTrash = activeTrash[i];
                activeTrash[i].kill();
                activeTrash.Remove(activeTrash[i]);
                score += 5;
                
            }
        }
    }

    void spawnNewSwimmer()
    {
        //Swimmer newSwimmer = new Swimmer();
        activeSwimmers.Add(Instantiate(swimmer, swimmer.getRandomPosition(), Quaternion.identity));
        // activeSwimmers.Add(newSwimmer);
        timeLastSwimmer = Time.time;
        activeSwimmers[activeSwimmers.Count - 1].timeSpawned = Time.time;
        
    }

    void spawnNewTanner()
    {
        //Tanner newTanner = new Tanner();
        activeTanners.Add(Instantiate(tanner, tanner.getRandomPosition(), Quaternion.identity));
        //activeTanners.Add(newTanner);
        timeLastTanner = Time.time;
        activeTanners[activeTanners.Count - 1].timeSpawned = Time.time;
    }

    void spawnNewTrash()
    {
        //Trash newTrash = new Trash();
        activeTrash.Add(Instantiate(trash, trash.getRandomPosition(), Quaternion.identity));
        //activeTrash.Add(newTrash);
        timeLastTrash = Time.time;
    }
}
