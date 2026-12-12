# Battleship

Este projeto implementa uma versão do jogo Batalha Naval
inspirada na época dos Descobrimentos.

# Discoveries Battleship Game

## Grupo GrupoTp05_LEI-PL-7
**Nickname do grupo:** Tudo Bons Rapazes

| Curso | Número | Nome          |
|-------|--------|---------------|
| LEI   | 129494 | Guilherme Cabo |
| LEI   | 124579 | Jaime Ferreira |
| LEI   | 127523 | Diego Costa   |
| LEI   | 125309 | Diogo Miranda |

## Tipos de Navios

| Batalha Naval | Descobrimentos | English | Dimensão | # Navios |
|---------------|----------------|---------|----------|----------|
| Porta-aviões  | Galeão         | Galleon | 5        | 1        |
| Navio de 4 canhões | Fragata   | Frigate | 4        | 1        |
| Navio de 3 canhões | Nau       | Carrack | 3        | 2        |
| Navio de 2 canhões | Caravela  | Caravel | 2        | 3        |
| Submarino     | Barca          | Barge   | 1        | 4        |



## Links

- [Galeão – Wikipedia](https://pt.wikipedia.org/wiki/Galeão)
- [Fragata – Wikipedia](https://pt.wikipedia.org/wiki/Fragata)
- [Nau – Wikipedia](https://pt.wikipedia.org/wiki/Nau)
- [Caravela – Wikipedia](https://pt.wikipedia.org/wiki/Caravela)
- [Barca – Wikipedia](https://pt.wikipedia.org/wiki/Barca)

## Regras

Cada jogador posiciona a sua frota numa grelha.

Em cada turno, o jogador pode realizar três tiros contra o adversário.

O jogo termina quando todos os navios de um dos jogadores forem afundados.

## +Regras

O jogador tem realizar os três tiros em 30 segundos
Caso o jogador não realize os três tiros no tempo respetivo, passa automaticamente para o proximo jogador

## Gestão de User Stories no GitHub - Resposta à pergunta E-6

- **Escolher uma nova user story:** no menu **Issues**, seleccionar a user story que se pretende realizar. Na secção **Assignees**, seleccionar **Assign yourself**, ficando, desta forma, o issue atribuído ao próprio utilizador.

- **Indicar que uma user story foi implementada:** no menu **Issues**, seleccionar a user story escolhida anteriormente foi implementada e fechá-la através da opção **Close issue**. Como boa prática, é recomendável redigir primeiro um comentário breve que indique que a funcionalidade foi implementada, por exemplo, *"Funcionalidade implementada."*, e, de seguida, fechar o issue através de **Close with comment**. O botão é o mesmo, o texto no mesmo é que muda, caso exista ou não um comentário.

- **Indicar que o Product Owner desistiu de uma user story:** adicionar ao issue uma label que indique que a user story deixou de ser necessária, por exemplo, **`status: WONTFIX`**, e fechar o issue. É também recomendável adicionar um comentário a explicar que a user story foi abandonada por decisão do Product Owner e, sempre que possível, indicar o motivo dessa decisão.

## Imagem Docker

- **Docker Hub:** https://hub.docker.com/r/jarsa3/battleship-game
- **Pull:** `docker pull jarsa3/battleship-game:latest`
- **Run:** `docker run -it --rm jarsa3/battleship-game:latest`
- **Nota:** a aplicação corre no terminal; termina com `Ctrl+C`.

## CI/CD

O workflow em `.github/workflows/docker-publish.yml` é accionado **manualmente**
(Actions → Build and Push Docker Image → Run workflow). Reconstrói a imagem
a partir do `Dockerfile` e publica-a no Docker Hub.

