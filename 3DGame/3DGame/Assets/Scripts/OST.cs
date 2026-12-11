using UnityEngine;
using UnityEngine.Audio;
using System.Collections.Generic;

public class OST : MonoBehaviour
{
    public List<AudioSource> songs = new List<AudioSource>();
    public float durationBetweenSongs = 60;
    public float durationVariation = 20;

    private float timer;

    void Awake()
    {
        if (GameObject.FindGameObjectsWithTag("Music").Length > 1)
            Destroy(gameObject);

        DontDestroyOnLoad(gameObject);

        timer = durationBetweenSongs;
        timer += Random.Range(-durationVariation, durationVariation);
    }

    void Update()
    {
        bool aSongPlaying = false;
        foreach (AudioSource song in songs)
        {
            if (song.isPlaying)
            {
                aSongPlaying = true;
                break;
            }
        }

        if (!aSongPlaying)
            timer -= Time.deltaTime;

        if (timer < 0)
        {
            songs[Random.Range(0, songs.Count)].Play();

            timer = durationBetweenSongs;
            timer += Random.Range(-durationVariation, durationVariation);
        }
    }
}
