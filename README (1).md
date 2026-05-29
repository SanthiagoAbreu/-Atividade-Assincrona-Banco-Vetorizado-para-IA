# Banco de Dados Vetorizado para IA (PostgreSQL + pgvector)

Infraestrutura **Plug & Play** para projetos que precisam de busca semântica e RAG
(Retrieval-Augmented Generation). Clone, suba com um comando e o banco está pronto.

---

## Pré-requisitos

- [Docker](https://docs.docker.com/get-docker/) instalado
- [Docker Compose](https://docs.docker.com/compose/install/) instalado

---

## Subir a infraestrutura

```bash
docker-compose up -d
```

Aguarde ~5 segundos para o PostgreSQL inicializar completamente.

### Verificar se o pgvector está ativo

```bash
docker exec ia-vector-db psql -U admin -d vector_db -c "\dx"
```

A extensão `vector` deve aparecer na lista.

---

## Destruir a infraestrutura

```bash
# Para e remove containers (mantém os dados)
docker-compose down

# Para, remove containers E apaga os volumes (CUIDADO: deleta os dados)
docker-compose down -v
```

---

## Credenciais padrão

| Parâmetro | Valor |
|-----------|-------|
| Usuário | `admin` |
| Senha | `senha123` |
| Banco | `vector_db` |
| Porta | `5432` |

> ⚠️ Mude a senha antes de usar em produção.

---

## O que está incluído

**`docker-compose.yml`** — sobe o PostgreSQL 16 com pgvector usando a imagem oficial
`pgvector/pgvector:pg16`. Configura persistência de dados via volume Docker e injeta o
`init.sql` automaticamente na primeira inicialização.

**`init.sql`** — habilita a extensão `vector`, cria a tabela `documents` com coluna de
embeddings (`vector(1536)`) e um índice IVFFlat para buscas por similaridade de cosseno.

---

## Troubleshooting

| Erro | Causa | Solução |
|------|-------|---------|
| Porta 5432 já em uso | PostgreSQL local rodando | Mude para `5433:5432` no `docker-compose.yml` |
| Extensão `vector` não encontrada | Imagem errada | Use `pgvector/pgvector:pg16`, não `postgres:latest` |
| `init.sql` não executado | Container já existia | `docker-compose down -v && docker-compose up -d` |
| Banco recusa conexão | PostgreSQL ainda inicializando | Aguarde 5s e tente novamente |

---

## Próximos passos

1. Conecte sua aplicação via `psycopg2` (Python) ou `pg` (Node.js)
2. Gere embeddings com OpenAI, Hugging Face ou modelos locais
3. Insira vetores na tabela `documents` e implemente buscas semânticas com `<=>` (distância de cosseno)

---

**Disciplina:** Arquitetura de Software — UniEVANGÉLICA 2026.1
