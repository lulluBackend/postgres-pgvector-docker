# Plug & Play Vector Database for AI (PostgreSQL + pgvector)

Este repositório fornece uma infraestrutura pronta, isolada e conteinerizada de um banco de dados relacional PostgreSQL com suporte nativo a operações matemáticas vetoriais utilizando a extensão **pgvector**. O ambiente foi desenhado seguindo os princípios de portabilidade e infraestrutura como código (KISS e 12-Factor App), ideal para sustentar arquiteturas de **RAG (Retrieval-Augmented Generation)** e busca semântica.

## Tecnologias Utilizadas
* [Docker & Docker Compose](https://www.docker.com/)
* [PostgreSQL 16](https://www.postgresql.org/)
* [pgvector Extension](https://github.com/pgvector/pgvector)

## Credenciais Padrão (Ambiente de Desenvolvimento)
* **Host:** `localhost`
* **Porta:** `5432`
* **User:** `dev_admin`
* **Password:** `SecureVectorPass2026`
* **Database:** `ai_knowledge_db`

---

## Como Executar o Ambiente

### 1. Inicializar a Infraestrutura
Para construir, inicializar o container e executar o script de migração automática (`init.sql`) em segundo plano, execute:
```bash
docker-compose up -d