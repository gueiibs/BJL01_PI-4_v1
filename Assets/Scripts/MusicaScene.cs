using UnityEngine;

public class MusicaScene : MonoBehaviour
{
    [SerializeField] private AudioClip clip;   //vazio = para a música
    [SerializeField] private float tempoFade = 1f;

    private void Start() => AudioManager.Instance.TocarMusica(clip, tempoFade);
}