using UnityEngine;
using UnityEngine.Video;

[CreateAssetMenu(menuName = "Jogo/Final")]
public class FinalData : ScriptableObject
{
    public VideoClip video;        //vídeo deste final
    public bool zerarSave = true;  //apaga o save ao entrar (final definitivo)
}