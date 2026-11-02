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
        Vector3 position = swimmer.getRandomPosition();
        RaycastHit hit;
        float yValueSand = 0.0f;
        // Does the ray intersect any objects excluding the player layer
        if (Physics.Raycast(position, transform.TransformDirection(Vector3.down), out hit, Mathf.Infinity, 3))
        {
            if (hit.transform.gameObject.layer == 8)
            {
                position = swimmer.getRandomPosition();
            }
            if (hit.transform.gameObject.layer == 4)
            {
                yValueSand = hit.transform.position.y;
            }
        }
        for (int i = 0; i < activeSwimmers.Count; i++)
        {
            if (position==activeSwimmers[i].transform.position)
            {
                position = swimmer.getRandomPosition();
            }
        }
        //Swimmer newSwimmer = new Swimmer();
        activeSwimmers.Add(Instantiate(swimmer, position, Quaternion.identity));
        // activeSwimmers.Add(newSwimmer);
        timeLastSwimmer = Time.time;
        activeSwimmers[activeSwimmers.Count - 1].timeSpawned = Time.time;
        
    }

    void spawnNewTanner()
    {
        Vector3 position = tanner.getRandomPosition();
        for (int i = 0; i < activeTanners.Count; i++)
        {
            if (position.x==activeTrash[i].transform.position.x && position.z==activeTrash[i].transform.position.z)
            {
                position = tanner.getRandomPosition();
            }
        }
        RaycastHit hit;
        float yValueSand = 0.0f;
        // Does the ray intersect any objects excluding the player layer
        if (Physics.Raycast(position, Vector3.down, out hit, Mathf.Infinity))
        {
            Debug.Log(hit.transform.gameObject + "tanner");
            if (hit.transform.gameObject.layer == 8)
            {
                position = tanner.getRandomPosition();
            }
            if (hit.transform.gameObject.layer == 9)
            {
                yValueSand = hit.point.y + tanner.transform.localScale.y;
                Debug.Log(yValueSand + "tanner");
                position.y = yValueSand;
            }
        }
        

        //Tanner newTanner = new Tanner();
        activeTanners.Add(Instantiate(tanner, position, Quaternion.identity));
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
            Debug.Log(hit.transform.gameObject + "trash");
            if (hit.transform.gameObject.layer == 8)
            {
                position = trash.getRandomPosition();
            }
            if (hit.transform.gameObject.layer == 9)
            {
                yValueSand = hit.point.y + trash.transform.localScale.y;
                Debug.Log(yValueSand + "trash");
                position.y = yValueSand;
            }
        }
        //Debug.Log(yValueSand);

        //Trash newTrash = new Trash();
        activeTrash.Add(Instantiate(trash, position, Quaternion.identity));
        //activeTrash.Add(newTrash);
        timeLastTrash = Time.time;
    }
}
