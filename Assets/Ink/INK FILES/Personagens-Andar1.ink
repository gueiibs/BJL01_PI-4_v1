


=== npc_antagonista ===
# Personagem: Zelador
Ei! O que você tá fazendo aqui? # aparecer: antagonista

# Personagem: Elias (EU)
CARALH-! Que susto... Não te ouvi chegar.
Não faz mais isso, tá?

# Personagem: Zelador
A escola tá fechada, pode ir saindo.

+ [Quem é você?]
    # Personagem: Elias (EU)
    Desculpe, mas o senhor seria o zelador?

    # Personagem: Zelador
    Sim, mas quem pergunta?

    # Personagem: Elias (EU)
    Meu nome é Elias. Tô procurando minha filha... Ela desapareceu.

    # Personagem: Zelador
    Ah... Entendo.
    Você fala da Pandora?

    # Personagem: Elias (EU)
    Sim, minha garotinha.

    # Personagem: Zelador
    Sinto muito, não vejo ela há alguns dias.
    Posso ajudar com mais alguma coisa?
    -> npc_pandora

+ [Só estou dando uma olhada.]
    # Personagem: Elias (EU)
    Calma, não precisa ser grosso. Só estou dando uma olhada.

    # Personagem: Zelador
    Já disse que a escola está fechada.
    Não é a primeira vez que tenho problemas com gente mexendo onde não deve...

    # Personagem: Elias (EU)
    Problemas?

    # Personagem: Zelador
    Aquele professor insuportável, o Marcelo.
    Vive se metendo onde não é chamado.
    Agora até minha chave resolveu esconder!

    # Personagem: Elias (EU)
    Sua chave?

    # Personagem: Zelador
    Da minha sala, é claro!
    Alguém pegou e escondeu. Aposto que foi aquele sujeito.
    -> npc_chave

+ [Desistir]
    # Personagem: Elias (EU)
    Tudo bem, estou saindo.

    # Personagem: Zelador
    É bom mesmo.
    -> END

=== npc_pandora ===
+ [Preciso entrar lá]
    # Personagem: Elias (EU)
    Na verdade, preciso dar uma olhada na sua sala. Tem algum problema?

    # Personagem: Zelador
    Nenhum, mas não estou com a chave agora.

    # Personagem: Elias (EU)
    Como assim está sem a chave? Você perdeu?

    # Personagem: Zelador
    Eu? Perder a chave? Nunca!
    Alguém pegou e escondeu de mim.
    Deve ter sido aquele professor insuportável.
    -> npc_chave

+ [Você não viu mais nada?]
    # Personagem: Elias (EU)
    Não viu nada de estranho por aqui?
    Qualquer coisa que possa me ajudar?

    # Personagem: Zelador
    Já disse que não vejo a Pandora há alguns dias.
    Não tenho mais nada a acrescentar.
    -> END

=== npc_chave ===
+ [Quem é ele?]
    # Personagem: Elias (EU)
    Que professor?

    # Personagem: Zelador
    Marcelo. Aquele sujeito é um verdadeiro pé no saco.
    Vive se metendo onde não é chamado.
    -> npc_marcelo

+ [Posso entrar lá?]
    # Personagem: Elias (EU)
    Se eu encontrar essa chave, posso dar uma olhada na sua sala?

    # Personagem: Zelador
    Claro que pode. Não tenho nada a esconder.
    -> npc_fim

+ [Ir embora]
    # Personagem: Elias (EU)
    Certo, obrigado... Vou procurar por ela.

    # Personagem: Zelador
    Faça isso. E não mexa em nada que não seja seu.
    -> END


=== npc_marcelo ===
+ [Ele escondeu ela?]
    # Personagem: Elias (EU)
    Acha que ele pode ter escondido sua chave?

    # Personagem: Zelador
    Tenho certeza. Aquele professor vive rondando por aqui, não sai do meu pé.
    Enfim... agora, se me der licença, tenho coisas pra fazer.
    -> END

+ [Entendi. Vou procurar.]
    # Personagem: Elias (EU)
    Certo, vou dar uma olhada por aí.

    # Personagem: Zelador
    É o melhor que você faz.
    -> END


=== npc_fim ===
# Personagem: Elias (EU)
Certo, então. Vou procurar a chave.

# Personagem: Zelador
Não fique muito.

# Personagem: Elias (EU)
Ok, obrigado pela ajuda.
-> END
