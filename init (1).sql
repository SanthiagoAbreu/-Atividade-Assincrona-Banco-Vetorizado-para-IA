-- Script de inicialização do banco de dados
-- Executado automaticamente na primeira inicialização do container

-- Habilitar a extensão pgvector
CREATE EXTENSION IF NOT EXISTS vector;

-- Tabela de exemplo para armazenar documentos com embeddings
CREATE TABLE IF NOT EXISTS documents (
    id        SERIAL PRIMARY KEY,
    title     VARCHAR(255),
    content   TEXT,
    embedding vector(1536),          -- Dimensão padrão dos embeddings OpenAI
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índice IVFFlat para buscas por similaridade de cosseno (recomendado para RAG)
CREATE INDEX IF NOT EXISTS idx_documents_embedding
    ON documents USING ivfflat (embedding vector_cosine_ops)
    WITH (lists = 100);
