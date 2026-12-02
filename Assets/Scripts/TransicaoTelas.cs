using DG.Tweening;
using UnityEngine;

public class TransicaoTelas : MonoBehaviour
{
    public static TransicaoTelas Instance { get; private set; }

    [SerializeField] private CanvasGroup grupo;
    [SerializeField] private float intensidade = 0.6f; //0 a 1: quão escuro fica no início
    [SerializeField] private float duracao = 0.15f;

    private void Awake() => Instance = this;

    public void Executar()
    {
        grupo.DOKill();
        grupo.alpha = intensidade;
        grupo.DOFade(0f, duracao).SetUpdate(true);
    }
}
