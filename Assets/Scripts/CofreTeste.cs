using TMPro;
using UnityEngine;

public class CofreTeste : MonoBehaviour
{
    [SerializeField] private TextMeshProUGUI visor;
    [SerializeField] private int tamanhoMaximo = 4;
    [SerializeField] private string variavelInk = "codigocofre";
    [SerializeField] private string caminhoInk = "zoom_cofre.verificar";

    private string digitado = "";

    private void OnEnable() => Limpar();

    //OnClick de cada número (0 a 9)
    public void Digitar(int n)
    {
        if (digitado.Length >= tamanhoMaximo)
            return;

        digitado += n;
        visor.text = digitado;
    }

    public void Apagar()
    {
        if (digitado.Length > 0)
            digitado = digitado.Substring(0, digitado.Length - 1);
        visor.text = digitado;
    }

    public void Confirmar()
    {
        if (digitado.Length < tamanhoMaximo)
            return; //código incompleto: ignora o clique

        DialogueManager.Instance.VerificarCodigo(variavelInk, digitado, caminhoInk);
        Limpar();
    }

    private void Limpar()
    {
        digitado = "";
        visor.text = "";
    }
}