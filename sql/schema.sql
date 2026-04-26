CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    summary TEXT, -- Source text for AI Embeddings
    genre VARCHAR(50),
    rating DECIMAL(2,1),
    is_vectorized BOOLEAN DEFAULT FALSE -- Tracks if AI has processed this
);

CREATE TABLE Book_Embeddings (
    embedding_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    vector_id VARCHAR(100), -- Reference to Vector DB (like Pinecone/Milvus)
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);