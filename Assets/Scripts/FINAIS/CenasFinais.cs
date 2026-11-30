using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.Video;

public class CenaFinais : MonoBehaviour
{
    [SerializeField] private VideoPlayer video;
    [SerializeField] private string cenaMenu = "MenuInicial";

    private void Start()
    {
        FinalData f = FinalAtual.Dados;

        if (f == null || f.video == null)
        {
            Debug.LogWarning("Nenhum final definido");
            Voltar();
            return;
        }

        if (f.zerarSave)
            SaveManager.ApagarSave();

        video.clip = f.video;
        video.loopPointReached += _ => Voltar();
        video.Play();
    }

    public void Voltar()
    {
        Time.timeScale = 1f;
        SceneManager.LoadScene(cenaMenu);
    }
}