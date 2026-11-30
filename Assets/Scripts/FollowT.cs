using UnityEngine;

public class FollowT : MonoBehaviour
{
    [SerializeField] private RectTransform alvo; //o objeto que ele acompanha 

    private Vector3 desvio;

    private void Start() => desvio = transform.position - alvo.position;

    private void LateUpdate() => transform.position = alvo.position + desvio;
}
