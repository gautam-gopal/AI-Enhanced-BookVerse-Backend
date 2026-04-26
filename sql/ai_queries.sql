-- 1. Context Retrieval Query for LLM
-- Fetches highly rated summaries to give context to a prompt.
SELECT title, summary 
FROM Books 
WHERE rating > 4.5 AND genre = 'Sci-Fi'
LIMIT 5;

-- 2. Metadata Filtering for Hybrid Search
-- AI agents often need to filter vector results by SQL metadata.
SELECT book_id FROM Books 
WHERE genre = 'Philosophy' AND is_vectorized = TRUE;