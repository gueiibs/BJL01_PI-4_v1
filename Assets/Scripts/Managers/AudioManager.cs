using System.Collections;
using UnityEngine;
using UnityEngine.Audio;

public class AudioManager : MonoBehaviour
{
    public static AudioManager Instance { get; private set; }

    [SerializeField] private AudioMixer mixer;
    [SerializeField] private AudioSource musica;
    [SerializeField] private AudioSource sfx;

    private Coroutine fade;

    //cria o AudioManager sozinho antes da primeira cena (funciona em qualquer cena, inclusive no Editor)
    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    private static void Criar()
    {
        if (Instance == null)
            Instantiate(Resources.Load<AudioManager>("AudioManager"));
    }

    private void Awake()
    {
        if (Instance != null && Instance != this)
        {
            Destroy(gameObject);
            return;
        }
        Instance = this;
        DontDestroyOnLoad(gameObject);
    }

    private void Start()
    {
        //aplica os volumes salvos (o mixer só aceita SetFloat depois do Awake)
        foreach (string p in new[] { "VolMaster", "VolMusic", "VolSFX" })
            DefinirVolume(p, Volume(p));
    }

    // VOLUME (slider de 0 a 1)
    public float Volume(string parametro) => PlayerPrefs.GetFloat(parametro, 1f);

    public void DefinirVolume(string parametro, float valor)
    {
        mixer.SetFloat(parametro, Mathf.Log10(Mathf.Max(valor, 0.0001f)) * 20f);
        PlayerPrefs.SetFloat(parametro, valor);
    }

    // EFEITOS
    public void Efeito(AudioClip clip, float volume = 1f)
    {
        if (clip != null)
            sfx.PlayOneShot(clip, volume);
    }

    // MÚSICA
    //se o clip já está tocando, só continua (é isso que sincroniza entre cenas)
    public void TocarMusica(AudioClip clip, float tempoFade = 1f)
    {
        if (clip == musica.clip && musica.isPlaying)
            Iniciar(Fade(1f, tempoFade)); //garante volume cheio caso tenha sido silenciada
        else
            Iniciar(Trocar(clip, tempoFade));
    }

    //silencia ou devolve a música sem parar (use nas cutscenes com vídeo)
    public void Silenciar(bool silenciar, float tempoFade = 0.5f) =>
        Iniciar(Fade(silenciar ? 0f : 1f, tempoFade));

    private void Iniciar(IEnumerator rotina)
    {
        if (fade != null)
            StopCoroutine(fade);
        fade = StartCoroutine(rotina);
    }

    private IEnumerator Trocar(AudioClip clip, float t)
    {
        yield return Fade(0f, t);
        musica.clip = clip;

        if (clip != null)
            musica.Play();
        else
            musica.Stop();

        yield return Fade(1f, t);
    }

    private IEnumerator Fade(float alvo, float t)
    {
        float inicio = musica.volume;
        for (float x = 0; x < t; x += Time.unscaledDeltaTime)
        {
            musica.volume = Mathf.Lerp(inicio, alvo, x / t);
            yield return null;
        }
        musica.volume = alvo;
    }
}