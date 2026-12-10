# Grau B - Pesquisa Aplicada de State Machine avançada

## Equipe
- Gabriel Arboitte

---

## Descrição do Projeto

> Este projeto foi desenvolvido como parte da disciplina *Animação Computadorizada* com o objetivo mostrar como animações de um modelo estilo 'low poly' feitas a partir de Rigging no Blender, com transição suave usando blend time do Godot 4
> Funcionam junto de uma Finite State Machine avançada, baseada em callables do Godot 4.7
> Fiz o processo completo: Modelagem, UV wrapping e texturing, Rigging e face-rig com script para alterar a textura da face baseado em um osso controlador.
> Foram feitas quatro animações diferentes: Caminhar, Ocioso, Dançando e Socos que alternam entre quatro estados interligados.
---

## Estrutura do Projeto


| Arquivo              | Descrição                                                    |
|----------------------|--------------------------------------------------------------|
| `lowpolychar.gd` | Gerencia os controles da troca de estados e da play nas animações|
|----------------------|--------------------------------------------------------------|
| `State.gd` | Classe base para o funcionamento de estados(FSM) como callables        |


---
## Informações Técnicas

- **Engine:** Godot 4.7
- **Linguagem:** GDscript
- **Plataforma-alvo:** WebGL e Windows  

---

## Checklist de Requisitos

- [x] Sistema de troca de animações da personagem, baseada nos controles e input do jogador
- [x] Transição suave entre animações com Blend Times de 0.5 segundos.

---

## Link para a Build

🔗 [Link da build web do jogo](https://gabrielarboitte.itch.io/low-poly-character-com-advanced-fsm)

---


## Referências e/ou créditos

 Caso o projeto utilize assets com licença ou baseados em tutoriais, cite as fontes aqui.

 - Tutorial seguido para a modelagem e rigging — [[Link](https://www.youtube.com/playlist?list=PLcaQc6eQjXCxWXmn5jxE_GTOft9ZxChu1)]
 - Tutorial seguido para animação de caminhar (as outras não fiz com tutorial) — [[Link](https://www.youtube.com/watch?v=_DLSWiZ6NHo)]
 - Tutorial de state machines com callables (Opção 2 do vídeo) - [[link](https://www.youtube.com/watch?v=jTIlZLGTA0M)]
 - Referência de imagem — https://schoolofmotion.com/blog/walk-cycle-inspiration

---
