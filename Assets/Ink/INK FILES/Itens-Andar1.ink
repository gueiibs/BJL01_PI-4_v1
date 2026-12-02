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
    
- 3:
    Merda.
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



= paredenorte_cofresecretaria
# Personagem: Elias (EU)
{ cofre_aberto:
    Já abri, não tem mais nada.
    -> END
- else:
    Um cofre, melhor eu olhar de perto. #zoom: zoom_cofresecretaria
}
-> END

= paredenorte_saidasecretaria
# sala: 2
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
   Parece que tem um papel atrás do vaso.
}
-> END

= paredeoeste_janelaclima
# Personagem: Elias (EU)
O tempo tá mudando, acho que vai chover.
-> END

= paredeleste_posterturmacaimare
# Personagem: Elias (EU)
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
# pegar: fotopandora
Vou levar isso comigo.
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
O que aconteceu aqui?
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
    Não volto mais aqui. # sala: 3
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
    # sala: 3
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
Não vou descansar agora.
-> END

= paredeleste_esquerda
# Personagem: Elias (EU)
Porra, que bagunça.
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
        Foi... 
        Que isso?

        { antagonista_apareceu:
            Porra, ele tava certo. Tem uma chave escondida na mesa.
        - else:
            Tem uma chave escondida aqui. Interessante.
        }

        Essa deve ser a chave da sala do zelador.
        # pegar: chavezelador
        Vou precisar disso.
        -> END

    - else:
        Trancado, parece que preciso de algum tipo de identificação para acessar. Posso ver se acho por aí.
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
Aqui parece ser um corredor. # sala: 3
    -> END
    
= paredeoeste_quadro
# Personagem: Elias (EU)
Não parece ter nada de importante.
-> END

= paredeoeste_mesaoutro
# Personagem: Elias (EU)
{ TemItem("chavezelador"):
Não tem nada pra mim.

    - else:
    Parece ser a mesa de algum professor.
    }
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
    Diretoria. Tá trancada.
    -> END
}
A chave encaixou.
    ~ porta_diretoria_aberta = true
    # Personagem: Elias (EU)
    Talvez tenha mais alguma coisa aqui. # sala: 6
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
{ TemItem("chavezelador"):
Não tem mais nada aqui.

    - else:
    Parece ser a mesa de algum professor.
    }
-> END


// ================================================
// 6 - DIRETORIA
// ================================================

=== 6_diretor ===

= paredenorte_porta
# Personagem: Elias (EU)
# sala: 5
Voltei pra sala dos professores.
-> END

= paredenorte_poltronadireita
# Personagem: Elias (EU)
Não vou conseguir descansar agora.
-> END

= paredenorte_poltronaesquerda
# Personagem: Elias (EU)
Não vou conseguir descansar agora.
-> END

= paredenorte_tv
# Personagem: Elias (EU)
Nossa, uma Tela plana... chique.
-> END

= paredeoeste_armario
# Personagem: Elias (EU)
Só algumas tralhas.
-> END

= paredeoeste_janela
# Personagem: Elias (EU)
Agora posso abrir. //fazer jumpscare antagonista
-> END

= paredesul_computador
# Personagem: Elias (EU)
Posso dar uma olhada.
-> END

= paredeleste_pratileiraleste
# Personagem: Elias (EU)
{ TemItem("chavemesadiretor"):
Não parece ter mais nada aqui.
    - else:
    Posso olhar mais de perto. # zoom: zoom_pratilheiradiretoria
    }
-> END


= paredeleste_tocafitas
# Personagem: Elias (EU)
Um toca-fitas... # zoom: zoom_tocafitas
-> END

// ================================================
// 7 - CORREDOR
// ================================================

=== 7_corredor ===

= paredenorte_porta
A porta parece emperrada...
-> END

= paredeoeste_passagemsala8
Vou dar uma olhada aqui.
# sala: 8
-> END

= paredeoeste_portaesq
Algumas portas na esquerda... o que é aquilo perto da porta?
-> END

= paredeoeste_portadir
Tem algumas portas na direita.
-> END

= paredesul_porta
Tá trancada, pela janela não parece ter nada útil dentro.
-> END

= paredesul_pelucia
A pelucia dela...
-> END

= paredeleste_passagemsala2
# sala: 2
-> END

// ================================================
// 8 - LOBBY
// ================================================

=== 8_lobby ===

= paredenorte_passagemsalarefeitorio
# sala: 9
-> END

= paredenorte_identificacaorefeitorio
Tá escrito que é o refeitório.
-> END

= paredeoeste_tabuas
Tá tampado com um monte de tabuas de madeira.
O que tem alí dentro?
-> END

= paredeoeste_passagemcelas
Tá trancada.
-> END

= paredeoeste_leitor
{ portalobby_aberta:
    Não tenho mais o que fazer aqui.
    -> END
    
- else:
# zoom: zoom_leitorlobby
-> END
}


= paredesul_passagemsalamedica
# sala: 10
-> END

= paredesul_identificacaomedica
Tá escrito que é a sala médica.
-> END

= paredeleste_passagecorredor
# sala: 7
-> END

// ================================================
// 9 - REFEITORIO
// ================================================

=== 9_refeitorio ===

= paredenorte_bagunca
# Personagem: Elias (EU)
Que bagunça... Parece ter rolado uma briga aqui.
-> END

= paredenorte_quadromenu
Tem um cardápio com menu de comidas da semana. A data é <b>xxx</b>.
-> END

= paredenorte_mesa
Uma mesa de refeitório, nada por aqui.
-> END

= paredeoeste_geladeira
Não tem nada aqui dentro, mesmo se tivesse, eu não conseguiria comer nada.
-> END

= paredeoeste_fogao
Tá muito sujo, parece um fogão industrial.
-> END

= paredeoeste_mesa
A mesa tá cheia de poeira.
-> END


= paredesul_quadro
Não parece ter nada de importante aqui.
-> END

= paredesul_passagemsala8
# sala: 8
-> END

= paredeleste_lixeiras
Algumas tem restos organixos que nem se decomporam ainda, outras tão vazias e com cheiro azedo.
-> END

= paredeleste_quadro
Um quadro sobre a reciclagem... 
Chega a ser ironico um lugar assim se importar com o mundo.
-> END

= paredeleste_cacamba
# zoom: zoom_cacambarefeitorio
-> END

// ================================================
// 8 - MEDICA
// ================================================


// ================================================
// 10 - MEDICA
// ================================================

// ================================================
// 10 - MEDICA
// ================================================

=== 10_medica ===

= paredenorte_bagunca
Que bagunça... o que rolou aqui?
-> END

= paredenorte_passagemsala8
# sala: 8
-> END

= paredeoeste_kit
Uns curativos velhos, tem uma agulha quebrada também.
Não acho que vai ser útil pra mim.
-> END

= paredeoeste_prateleira
Não tem nada além de poeira...
-> END

= paredesul_mesa
Parece que alguém passou por aqui a pouco tempo, quase não tem poeira por aqui.
Tem um papel aqui em cima.
# pegar: prontuario082
É um prontuario médico.
-> END

= paredesul_maca
*UGH-*... que fedor.
Porra, tem sangue velho espalhado na maca...
-> END

= paredeleste_escrivaninha
Nada além de um bando de poeira e cheiro de mofo.
-> END

= paredeleste_armario
Não parece ter nad- Calma.
Tem alguma coisa colada na porta.
Outra fita?
# pegar: fita037
-> END

= paredeleste_refrigerador
Tem alguns frascos para injeção, não tenho a menor ideia do que significa.
-> END

// ================================================
// 11 - CELAS
// ================================================

=== 11_celas ===

//senha = 1921

= paredenorte_computador
Um computador... Parece fazer as outras telas funcionarem.
-> END

= paredenorte_monitorum
É uma camera pra secretaria.
Tem o número x marcado na tela.
-> END

= paredenorte_monitordois
É uma camera pra sala do zelador.
Tem o número x marcado na tela.
-> END 

= paredenorte_monitortres
A tela tá toda quebrada, ainda dá pra ver um pouco...
É uma camera pra entrada do porão, bem no quadro.
-> END

= paredenorte_monitorquatro
É uma camera pra sala dos professores.
Tem o número x marcado na tela.
-> END

= paredenorte_monitorcinco
É uma camera pra diretoria.
Tem o número x marcado na tela.
-> END

= paredeoeste_cela
Dialogo com filha.
-> END

= paredeoeste_leitor
Tem senha.
-> END

= paredesul_lousa
Planos do antagonista
-> END

= paredesul_quadro
Não parece ter nada de útil aqui.
-> END

= paredeleste_tabuas
Tem um monte de tabuas na porta, ele não queria que ela visse algo.
-> END

= paredeleste_porta
# sala: 8
-> END


// ================================================
// ZOOMS E INSPEÇÕES
// ================================================

=== zoom_cacambarefeitorio ===

= cacamba
.
-> END


=== zoom_leitorlobby ===

= leitor
{ portalobby_aberta:
    # Personagem: Elias (EU)
    Posso ir pra lá agora.
    # sala: 11
    -> END
}
# Personagem: Elias (EU)
Tá trancado. Preciso descobrir a combinação.
-> END


= confirmacao
{ codigocofre == "0000":
    ~ cofre_aberto = true
    # Personagem: Elias (EU)
    Foi.
    -> END
- else:
    # Personagem: Elias (EU)
    Não foi... tenho que tentar outra combinação.
}
-> END

=== zoom_tocafitas ===

= tocafitas
{ TemItem("fita105") or TemItem("fita037") or TemItem("fita082"):
    Qual fita eu quero ouvir?

    { TemItem("fita105"):
        + [Reproduzir fita 105]
            ~ fita_tocada = "105"
            -> reproduzir_fita
    }

    { TemItem("fita037"):
        + [Reproduzir fita 037]
            ~ fita_tocada = "037"
            -> reproduzir_fita
    }

    { TemItem("fita082"):
        + [Reproduzir fita 082]
            ~ fita_tocada = "082"
            -> reproduzir_fita
    }

- else:
    Não tenho nenhuma fita para colocar aqui.
    -> END
}

= reproduzir_fita
# Personagem: Elias (EU)

{ fita_tocada == "105":
    Vou ver o que tem nessa fita...
    -> END
- else:
    { fita_tocada == "037":
        Vou ver o que tem nessa fita...
        -> END
    - else:
        Vou ver o que tem nessa fita...
        -> END
    }
}


=== zoom_cofresecretaria ===

= cofresecretaria
{ cofre_aberto:
    # Personagem: Elias (EU)
    Não parece ter mais nada aqui.
    -> END
}
# Personagem: Elias (EU)
Tá trancado. Preciso descobrir a combinação.
-> END


= confirmacao
{ codigocofre == "1715":
    ~ cofre_aberto = true
    # Personagem: Elias (EU)
    Abriu!
    Tem uma chave aqui dentro.
    # pegar: chavediretoria
    Não parece ter mais nada aqui.
- else:
    # Personagem: Elias (EU)
    Não foi, deve tá errado.
}
-> END

=== zoom_cofrecelas ===

= cofrecelas
{ cofre_aberto:
    # Personagem: Elias (EU)
    Não parece ter mais nada aqui.
    -> END
}
# Personagem: Elias (EU)
Tá trancado. Preciso descobrir a combinação.
Onde será que tá?
-> END


= confirmacao
{ codigocofre == "0000":
    ~ cofre_aberto = true
    # Personagem: Elias (EU)
    Finalmente, abriu.
    Uma fita... mais uma.
    # pegar: fita082
    Não parece ter mais nada aqui.
- else:
    # Personagem: Elias (EU)
    Tá errado.
}
-> END

=== zoom_pratilheiradiretoria ===

= livroum
"Arte Digital, Faculdade Séilèm", parece um livro sobre arte e jogos.
Nada de importante nisso.
-> END
= livrodois
""
Nada de importante nisso.
-> END

= livrotres
""
Nada de importante ni=== knotName ===
This is the content of the knot.
-> END
sso.
-> END

= livroquatro
""
Nada de importante nisso.
-> END

= livrofalso
"A luta contra a desigu- espera, por que esse livro tá tão leve?
Parece oco...
Tem algo dentro.
#pegar: chavemesadiretoria
Parece com a fechadura da mesa daqui.
-> END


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
    MERDA.
    FODA-SE, EU VOU LIGAR PRA POLÍCIA.

    # Personagem: ???
    NÃO.
    ELES NÃO ENTENDEM.
    NÃO.
    ELES NÃO ENTENDEM.
    NÃO.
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
