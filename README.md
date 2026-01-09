# 🎬 Movies & Series Graph - Neo4j

Este projeto consiste na modelagem de um banco de dados em grafos utilizando Neo4j,
desenvolvido para um novo serviço de streaming de filmes e séries.

O objetivo principal é explorar relacionamentos entre usuários, conteúdos e pessoas envolvidas na produção,
servindo como base para a criação de um sistema de recomendação.

# 🧠 Problema Proposto

Você foi contratado por um novo serviço de streaming de filmes e séries e sua primeira tarefa é projetar o banco de dados.
A empresa deseja focar fortemente nos relacionamentos para viabilizar um sistema de recomendação poderoso.

# 🧩 Solução Adotada

A solução foi modelar o domínio de streaming utilizando nós e relacionamentos, permitindo análise como:
- Conteúdos assistidos por usuários com gostos semelhantes
- Filmes e séries compartilhando gêneros
- Recomendação baseadas em comportamento e preferências

# 🧱 Modelagem do Grafo

Tipos de nós (labels) propostos pelo desafio:
- **User** — Usuário da plataforma
- **Movie** — Filme no catálogo
- **Series** — Série no catálogo
- **Genre** — Gênero do filme/série
- **Actor** — Ator que participou do filme
- **Director** — Diretor que dirigiu o filme

Relacionamentos (relationships):
- (:User)-[:**WATCHED**{rating}]->(:Movie | :Series)
- (:Actor)-[:**ACTED_IN**]->(:Movie | :Series)
- (:Director)-[:**DIRECTED**]->(:Movie | :Series)
- (:Movie | :Series)-[:**IN_GENRE**]->(:Genre)

# 🔎 Quais as Possíveis Recomendações?

Com esse modelo de análise, podemos responder perguntas como:
- Quais filmes ou séries os usuários com gostos semelhantes assistem?
- Qual usuário tende a assistir um outro tipo de filme baseado na nota(rating)?
- Como sugerir filmes e séries igual ao gosto do usuário?
