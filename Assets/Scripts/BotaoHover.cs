using DG.Tweening;
using UnityEngine;
using UnityEngine.EventSystems;

public class BotaoHover : MonoBehaviour, IPointerEnterHandler
{
    public enum Modo { Tremer, Descer, Subir }

    [SerializeField] private Modo modo = Modo.Tremer;
    [SerializeField] private float duracao = 0.1f;

    [Header("TREMER")]
    [SerializeField] private float forca = 6f;   //quanto balança (em graus)
    [SerializeField] private int vibracao = 15;  //quanto oscila

    [Header("DESCER / SUBIR")]
    [SerializeField] private float distancia = 10f; //deslocamento em pixels

    private Vector3 posicaoOriginal;
    private Vector3 rotacaoOriginal;
    private bool animando;

    private void Awake()
    {
        posicaoOriginal = transform.localPosition;
        rotacaoOriginal = transform.localEulerAngles;
    }

    public void OnPointerEnter(PointerEventData eventData)
    {
        if (animando)
            return; //deixa a animação atual terminar

        animando = true;

        switch (modo)
        {
            case Modo.Tremer:
                transform.DOShakeRotation(duracao, new Vector3(0, 0, forca), vibracao, 90f, true)
                         .SetUpdate(true)
                         .OnComplete(Terminar);
                break;

            case Modo.Descer:
                IdaEVolta(-distancia);
                break;

            case Modo.Subir:
                IdaEVolta(distancia);
                break;
        }
    }

    //vai até o deslocamento e volta sozinho, sem depender do mouse
    private void IdaEVolta(float deslocamentoY)
    {
        Sequence s = DOTween.Sequence().SetUpdate(true).SetTarget(transform);
        s.Append(transform.DOLocalMove(posicaoOriginal + new Vector3(0, deslocamentoY, 0), duracao).SetEase(Ease.OutQuad));
        s.Append(transform.DOLocalMove(posicaoOriginal, duracao).SetEase(Ease.InQuad));
        s.OnComplete(Terminar);
    }

    //garante a posição exata e libera uma nova animação
    private void Terminar()
    {
        transform.localPosition = posicaoOriginal;
        transform.localEulerAngles = rotacaoOriginal;
        animando = false;
    }

    //se o botão for desativado no meio, restaura e libera
    private void OnDisable()
    {
        transform.DOKill();
        Terminar();
    }
}