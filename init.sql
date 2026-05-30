-- Habilita a extensão pgvector para permitir cálculos de álgebra linear e embeddings
CREATE EXTENSION IF NOT EXISTS vector;

-- Criação de uma tabela de exemplo para armazenar documentos e seus respectivos embeddings
CREATE TABLE IF NOT EXISTS document_embeddings (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    embedding VECTOR(1536), -- 1536 dimensões (Padrão utilizado por modelos como OpenAI text-embedding-3-small)
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Criação de um índice IVFFlat para otimizar buscas semânticas futuras por similaridade de cosseno
CREATE INDEX IF NOT EXISTS document_embedding_cosine_idx 
ON document_embeddings USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);