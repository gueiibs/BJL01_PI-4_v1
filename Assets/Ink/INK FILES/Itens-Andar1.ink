// ================================================
// 0 - SALÃO PRINCIPAL
// ================================================

=== 0_salao_principal ===

= paredenorte_mapa
# Personagem: Elias (EU)
{ tem_mapanormal:
    Não preciso mais disso.
    -> END
}
Acho que é um mapa, deveria olhar.
-> END

= paredenorte_escadaandar2
# Personagem: Elias (EU)
Não consigo subir, tem umas faixas e a escada parece solta.
-> END

= paredenorte_hall
# Personagem: Elias (EU)
Não consigo descansar agora.
-> END

= paredeoeste_vidrosecretaria
# Personagem: Elias (EU)
Não parece ter ninguém lá agora, talvez eu possa dar uma olhada por lá.
-> END

= paredeoeste_passagementradaporao
# Personagem: Elias (EU)
Posso ir pra lá se eu quiser...
+ [Ir para lá] # sala: 2
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Melhor dar mais uma olhada por aí.
    -> END

= paredeleste_placaprofessores
# Personagem: Elias (EU)
Tá escrito "<b>APENAS AUTORIZADOS</b>" na placa.
-> END

= paredeleste_janeladiretor
# Personagem: Elias (EU)
Não dá pra ver nada com essa cortina na frente.
-> END

= paredeleste_mapaquadro
# Personagem: Elias (EU)
{ tem_mapanormal:
    Não preciso mais disso.
    -> END
}
Acho que é o mapa da escola, posso dar uma olhada.
+ [Verificar]
    # Personagem: Elias (EU)
    Deixa eu ver direito. # zoom: zoom_mapaescolanormal
    -> END
+ [Agora não]
    # Personagem: Elias (EU)
    Vou andar por aí antes.
    -> END

= paredesul_entradasaidaescola
# Personagem: Elias (EU)
~ tentativas_saida++
{ tentativas_saida:
- 1:
    Eu não devia sair até resolver <b>tudo isso</b>...
- 2:
    Ainda não... Eu realmente não deveria sair.
- else:
    PORRA.
    CHEG- Eu vou embora daqui, eu não posso. 
    Eu não consigo.
}
-> END

= paredesul_bebedouro
# Personagem: Elias (EU)
Não tô com sede.
-> END


// ================================================
// 1 - SECRETARIA
// ================================================

=== 1_secretaria ===





= paredenorte_saidasecretaria
# Personagem: Elias (EU)

{ viu_pc_navegador == true and viu_pc_email_pascoa == true and viu_pc_email_desconhecido == true and viu_pc_arquivo1 == true and viu_pc_arquivo2 == true and viu_pc_arquivo3 == true and viu_pc_lixeira == true:
    + [Sair agora] # zoom: zoom_eventosaidasecretaria
        -> END
- else:
    + [Sair agora] # sala: 2
        -> END
}

+ [Ficar aqui]
    # Personagem: Elias (EU)
    Talvez tenha mais alguma coisa aqui.
    -> END

= paredenorte_poster
# Personagem: Elias (EU)
<b>"Na campanha contra a violência"</b>.
-> END

= paredenorte_relogiosecretaria
# Personagem: Elias (EU)
Esse relógio tá estranho, parece parado.
-> END

= paredeoeste_plantasecretaria
# Personagem: Elias (EU)
{ TemItem("recadosecretaria"):
    A planta é bonita.
- else:
    Tem um papel atrás do vaso.
}
-> END

= paredeoeste_janelaclima
# Personagem: Elias (EU)
O tempo tá mudando, acho que vai chover.
-> END

= paredeleste_posterturmacaimare
# Personagem: Elias (EU)
"<b>Banheiro Feminino</b>".
"<b>Turma Caimaré, Campeões da liga XXX</b>"...
Que nome estranho pra uma turma.
-> END

= paredeleste_computadorsecretaria
# Personagem: Elias (EU)
O computador tá ligado, posso tentar dar uma olhada.
-> END

= paredeleste_posteres2
# Personagem: Elias (EU)
Mais posters sobre o colégio.
-> END

= paredesul_comododir
# Personagem: Elias (EU)
Tá trancado.
-> END

= paredesul_comodoesq
# Personagem: Elias (EU)
Tá trancado.
-> END

= paredesul_copiadora
# Personagem: Elias (EU)
É uma copiadora.
-> END

= paredesul_fotofilha
# Personagem: Elias (EU)
Uma foto da Pandora!?
...O que isso tá fazendo aqui?
Será que tinha alguém espalhando cartazes dela?
-> END

= paredesul_posters
# Personagem: Elias (EU)
Mais posters sobre o colégio.
-> END

= paredesul_ventilador
# Personagem: Elias (EU)
Esse ventilador tá todo empoeirado, esse lugar tá precisando de uma limpeza.
-> END


// ================================================
// 2 - ENTRADA DO PORÃO
// ================================================

=== 2_entrada_porao ===

= paredenorte_banheiromasc
# Personagem: Elias (EU)
Não tô afim de usar o banheiro.
-> END

= paredenorte_banheirofem
# Personagem: Elias (EU)
"<b>Banheiro Feminino</b>". Melhor eu não entrar aqui...
-> END

= paredenorte_plantaesq
# Personagem: Elias (EU)
Ela ama a natureza...
-> END

= paredenorte_plantadir
# Personagem: Elias (EU)
Ela ama a natureza...
-> END

= paredeoeste_quadrofundador
# Personagem: Elias (EU)
O Fundador, esse quadro me dá arrepios.
-> END

= paredeoeste_placafundador
# Personagem: Elias (EU)
<b>"João Carlos da Costa, 2001, Fundador da XXX"</b>.
-> END

= paredeoeste_alunomes
# Personagem: Elias (EU)
O aluno do mês, parece esforçado.
-> END

= paredeoeste_painelfotos
# Personagem: Elias (EU)
Tem algumas fotos sobre quem estuda aqui.
-> END

= paredeoeste_painelnoticias
# Personagem: Elias (EU)
Tem as atualizações e notícias da semana.
-> END

= paredeleste_passagemcorredor
# Personagem: Elias (EU)
Posso ir ver o que tem ali.
+ [Ir] # sala: 3
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Talvez tenha mais alguma coisa aqui.
    -> END

= paredeleste_passagemsalaoprincipal
# Personagem: Elias (EU)
Eu posso voltar pro salão principal.
+ [Voltar] # sala: 0
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Talvez tenha mais alguma coisa aqui.
    -> END

= paredesul_entradasecretaria
# Personagem: Elias (EU)
{ porta_secretaria_aberta:
    Melhor eu olhar aqui.
    -> END
}
{ not TemItem("chavedasecretaria"):
    Tá trancada.
    -> END
}
A chave parece ter encaixado.
+ [Entrar]
    ~ porta_secretaria_aberta = true
    # Personagem: Elias (EU)
    Vou dar uma olhada. # sala: 1
    -> END
+ [Ainda não]
    # Personagem: Elias (EU)
    Melhor deixar pra depois.
    -> END

= paredesul_plantaportasecretaria
# Personagem: Elias (EU)
{ TemItem("identidadevigilante"):
    Parece não ter mais nada aqui.
- else:
    # zoom: zoom_plantaportasecretaria
}
-> END


// ================================================
// 3 - CORREDOR
// ================================================

=== 3_corredor ===

= paredenorte_banco
# Personagem: Elias (EU)
Não tô afim de descansar agora.
-> END


= paredenorte_portazelador
# Personagem: Elias (EU)
{ not antagonista_apareceu:
    ~ antagonista_apareceu = true
    -> npc_antagonista
    
- else:
    { not TemItem("chavezelador"):
        É a sala do zelador. Tá trancada.
        -> END
    - else:
        Realmente, era a chave certa. Finalmente.
        + [Destrancar e entrar]
            # Personagem: Elias (EU)
            Abriu, agora posso dar uma olhada.
            # sala: 4
            Que cheiro é esse? Tá fedendo... muito
            -> END
    }
}

= paredeoeste_voltarsalaoprincipal
# Personagem: Elias (EU)
Posso voltar se eu quiser.
+ [Ir] # sala: 0
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Melhor eu dar mais uma olhada aqui.
    -> END

= paredesul_janela
# Personagem: Elias (EU)
Não consigo ver nada lá dentro.
-> END

= paredesul_mapa
# Personagem: Elias (EU)
{ tem_mapanormal:
    Não preciso mais disso.
    -> END
}
Parece um mapa, posso ir lá ver.
-> END

= paredesul_passagem
# Personagem: Elias (EU)
Posso voltar se eu quiser.
+ [Ir] # sala: 0
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Melhor eu dar mais uma olhada aqui.
    -> END

= paredeleste_mapa
# Personagem: Elias (EU)
{ tem_mapanormal:
    Não preciso mais disso.
    -> END
}
Acho que é o mapa da escola, posso dar uma olhada.
+ [Verificar]
    # Personagem: Elias (EU)
    Deixa eu ver direito. # zoom: zoom_mapaescolanormal
    -> END
+ [Agora não]
    # Personagem: Elias (EU)
    Vou andar por aí antes.
    -> END

= paredeleste_passagem
# Personagem: Elias (EU)
É a sala dos professores, pode ter algo importante por lá.
+ [Ir] # sala: 5
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Melhor eu dar mais uma olhada aqui.
    -> END


// ================================================
// 5 - SALA DOS PROFESSORES
// ================================================

// ================================================
// 4 - ZELADOR
// ================================================

=== 4_zelador ===

= paredenorte_meio
# Personagem: Elias (EU)
Porra, que bagunça.
-> END

= paredenorte_esquerda
# Personagem: Elias (EU)
Tá completamente torto.
-> END

= paredeoeste_prateleira
# Personagem: Elias (EU)
Não tem nada de importante aqui.
-> END

= paredeoeste_porta
{ not viu_corpozelador:
    # Personagem: ???
    NÃO.
    
    # Personagem: Elias (EU)
    Não posso sair ainda. Preciso entender o que aconteceu aqui.
    -> END
- else:
    + [Sair] # sala: 3
        -> END
    + [Ficar aqui]
        # Personagem: Elias (EU)
        Talvez tenha mais alguma coisa aqui.
        -> END
}

= paredesul_meio
# Personagem: Elias (EU)
Porra, que bagunça.
-> END

= paredesul_porta
{ not viu_corpozelador:
    # Personagem: ???
    NÃO.
    
    # Personagem: Elias (EU)
    Não posso sair ainda. Preciso entender o que aconteceu aqui.
    -> END
- else:
    + [Sair] # sala: 3
        -> END
    + [Ficar aqui]
        # Personagem: Elias (EU)
        Talvez tenha mais alguma coisa aqui.
        -> END
}
  
= paredesul_pratileiras
# Personagem: Elias (EU)
Parece tá tudo revirado.
-> END

= paredesul_sofa
# Personagem: Elias (EU)
Não posso descansar agora.
-> END

= paredeleste_sofa
# Personagem: Elias (EU)
Não posso descansar agora.
-> END

= paredeleste_esquerda
# Personagem: Elias (EU)
Tá completamente torto.
-> END

= paredeleste_quadro
# Personagem: Elias (EU)
Tá completamente torto.
-> END

= paredeleste_corpozelador
# zoom: zoom_corpozelador
-> END

=== 5_professores ===

= paredenorte_mesamarcelo

# Personagem: Elias (EU)

{ TemItem("chavezelador"):
    Já peguei o que tinha aqui.
    -> END
- else:
    { TemItem("cartaomarcelo"):
        Talvez eu consiga usar o cartão aqui...
        Foi... Que isso?

        { antagonista_apareceu:
            Porra, ele tava certo. Tem uma chave escondida na mesa.
        - else:
            Tem uma chave escondida aqui. Interessante.
        }

        Essa deve ser a chave da sala do zelador.

        + [Pegar a chave]
            # pegar: chavezelador
            Vou precisar disso.
            -> END

    - else:
        Tá trancado aqui. Parece que preciso de algum tipo de identificação para acessar.
        Posso ver se acho por aí.
        -> END
    }
}


= paredenorte_mesaoutro
# Personagem: Elias (EU)
{ TemItem("cartaomarcelo"):
    Talvez eu consiga usar o cartão aqui...
    Não funciona.
- else:
    Não parece ter nada de interessante aqui.
}
-> END


= paredenorte_itens
# Personagem: Elias (EU)
Um café cairia bem agora.
-> END

= paredenorte_quadro
# Personagem: Elias (EU)
Não parece ter nada de importante.
-> END

= paredeoeste_passagemsalaoprincipal
# Personagem: Elias (EU)
Posso voltar se eu quiser.
+ [Ir] # sala: 3
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Melhor eu dar mais uma olhada aqui.
    -> END

= paredeoeste_quadro
# Personagem: Elias (EU)
Não parece ter nada de importante.
-> END

= paredeoeste_mesaoutro
# Personagem: Elias (EU)
Parece ser a mesa de algum professor.
-> END

= paredesul_sofa
# Personagem: Elias (EU)
Não consigo descansar agora.
-> END

= paredesul_poltrona
# Personagem: Elias (EU)
Não consigo descansar agora.
-> END

= paredesul_portadiretoria
# Personagem: Elias (EU)
{ porta_diretoria_aberta:
    Preciso olhar aqui.
    -> END
}
{ not TemItem("chavediretoria"):
    Sala da Diretoria. Tá trancada.
    -> END
}
A chave encaixou.
+ [Entrar]
    ~ porta_diretoria_aberta = true
    # Personagem: Elias (EU)
    Talvez tenha mais alguma coisa. # sala: 6
    -> END
+ [Ainda não]
    # Personagem: Elias (EU)
    Vou olhar por aí antes.
    -> END

= paredeleste_quadroesq
# Personagem: Elias (EU)
Não parece ter nada de importante.
-> END

= paredeleste_quadrodir
# Personagem: Elias (EU)
Não parece ter nada de importante.
-> END

= paredeleste_bateponto
# Personagem: Elias (EU)
{ TemItem("cartaomarcelo"):
    Já peguei. Não tem mais nada aqui.
    -> END
- else:
    É um relógio cartográfico. Serve pro funcionário bater ponto, faz séculos que não vejo um desses.
    Tem um cartão preso na parte de baixo...
    + [Pegar cartão]
        # Personagem: Elias (EU)
        # pegar: cartaomarcelo
        Um cartão de identificação dos professores, tá escrito Marcelo Silva. Pode ser útil.
        -> END
    + [Deixar]
        # Personagem: Elias (EU)
        Isso não me interessa.
        -> END
}

= paredeleste_mesamarcelo
# Personagem: Elias (EU)
Parece ser a mesa de algum professor.
-> END


// ================================================
// 6 - DIRETORIA
// ================================================

=== 6_diretor ===

= paredenorte_porta
# Personagem: Elias (EU)
Posso voltar pra lá se eu quiser.
+ [Ir] # sala: 5
    -> END
+ [Ficar aqui]
    # Personagem: Elias (EU)
    Melhor eu dar mais uma olhada aqui.
    -> END

= paredenorte_poltronadireita
# Personagem: Elias (EU)
Não posso descansar agora.
-> END

= paredenorte_poltronaesquerda
# Personagem: Elias (EU)
Não posso descansar agora.
-> END

= paredenorte_quadro
# Personagem: Elias (EU)
.
-> END

= paredeoeste_armario
# Personagem: Elias (EU)
.
-> END

= paredeoeste_janela
# Personagem: Elias (EU)
Não tenho motivo pra abrir aqui.
-> END

= paredesul_computador
# Personagem: Elias (EU)
Posso dar uma olhada.
-> END

= paredeleste_pratileiraleste
# Personagem: Elias (EU)
.
-> END

= paredeleste_escrivaninhaleste
# Personagem: Elias (EU)
.
-> END

= paredeleste_tocafitas
# Personagem: Elias (EU)
Um toca-fitas...
+ [Ver de perto] # zoom: zoom_tocafitas
    -> END
+ [Ignorar]
    # Personagem: Elias (EU)
    Agora não.
    -> END


// ================================================
// ZOOMS E INSPEÇÕES
// ================================================

=== zoom_plantaportasecretaria ===

= plantaportasecretaria
# Personagem: Elias (EU)
É uma planta bonita...
-> END

= identidadevigilante
# Personagem: Elias (EU)
Que?
Porra, o que minha identidade da vigilância noturna tá fazendo aqui?

# Personagem: ???
A CULPA É SUA.

# Personagem: Elias (EU)
Isso é algum tipo de piada?
# pegar: identidadevigilante
-> END

=== zoom_mapaescolanormal ===

= mapaescolanormal
# Personagem: Elias (EU)
É o mapa da escola.
+ [Pegar]
    ~ tem_mapanormal = true
    # Personagem: Elias (EU)
    Isso pode ser útil. # mapa
    -> END


=== zoom_recadosecretaria ===

= recadosecretaria
# Personagem: Elias (EU)
Um bilhete, dos bravos. 
# pegar: recadosecretaria
-> END


=== zoom_relogiosecretaria ===

= relogiosecretaria

# Personagem: Elias (EU)
Hmm... 
Estranho, o relógio parece tá travado às 14:30.
-> END

=== zoom_computadorsecretaria ===

= computadorsecretaria
# Personagem: Elias (EU)
{ computadorsecretaria_desbloqueado:
    Posso dar uma olhada agora.
    -> END
}
-> END

= verificarsenha
# Personagem: Elias (EU)
{ senhacomputador == "1430":
    ~ computadorsecretaria_desbloqueado = true
    Posso dar uma olhada agora. # zoom: zoom_compdesbloqueado
- else:
    "Senha incorreta. Tente novamente". Não é essa.
}
-> END


=== zoom_compemail ===


= clickpascoa
~ viu_pc_email_pascoa = true
# Personagem: Elias (EU)
# zoom: zoom_emailpascoa
É só um aviso sobre a Páscoa.
-> END

= clickdesconhecido
~ viu_pc_email_desconhecido = true
# Personagem: Elias (EU)
# zoom: zoom_emaildesconhecido
...
Que porra é essa?

# Personagem: ???
ENGRAÇADO.
-> END



=== zoom_compdesbloqueado ===


= navegadorcomputador
~ viu_pc_navegador = true
# Personagem: Elias (EU)
Talvez tenha algo aqui.
# zoom: zoom_compemail
Alguns emails...
-> END

= arquivo_1
~ viu_pc_arquivo1 = true
# Personagem: Elias (EU)
Alguns relatórios escolares.
-> END

= arquivo_2
~ viu_pc_arquivo2 = true
# Personagem: Elias (EU)
A lista dos alunos...
Talvez tenha algo aqui, mas nada que eu precise agora.
-> END

= arquivo_3
~ viu_pc_arquivo3 = true
# Personagem: Elias (EU)
Tá vazio.
-> END

= lixeiracomputador
~ viu_pc_lixeira = true
# Personagem: Elias (EU)
Está vazia.
-> END

 === zoom_eventosaidasecretaria  ===
= eventosaidasecretaria
-> END

=== zoom_corpozelador ===
= corpozelador
{ not viu_corpozelador:
    ~ viu_corpozelador = true

    # Personagem: Elias (EU)
    Que porra é essa?
    Caralho... o que tá acontecendo?
    FODA-SE, EU VOU LIGAR PRA POLÍCIA.

    # Personagem: ???
    NÃO.
    NÃO.
    NÃO.
    ELES NÃO ENTENDEM.
    ELES NÃO ENTENDEM.
    ELES NÃO ENTENDEM.

    # Personagem: Elias (EU)
    Que?
    Porra.
    Eu vou vomitar.
    -> END

- else:
    # Personagem: Elias (EU)
    Como alguém tem coragem de fazer algo assim?
    Eu não consigo mais olhar pra isso.
    -> END
}

= chavedasecretaria
# Personagem: Elias (EU)
Uma chave.
# pegar: chavedasecretaria
Foda-se, quero sair daqui.
-> END
