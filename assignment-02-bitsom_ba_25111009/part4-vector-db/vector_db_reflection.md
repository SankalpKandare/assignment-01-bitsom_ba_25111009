# Vector DB Reflection — Part 4

## Vector DB Use Case

A traditional keyword-based database search would not be sufficient for a law firm wanting to search 500-page contracts using plain English questions like "What are the termination clauses?". Here is why.

Keyword search works by matching exact or near-exact terms. If a lawyer searches for "termination clauses" but the contract uses phrases like "conditions for contract dissolution" or "grounds for ending the agreement", a keyword search returns nothing — even though the meaning is identical. Legal documents are notorious for using varied, archaic, or jurisdiction-specific language, making exact keyword matching fundamentally unreliable for semantic retrieval.

A vector database solves this by operating on meaning rather than words. Each sentence or paragraph of the contract is converted into a high-dimensional numerical vector using an embedding model (such as `all-MiniLM-L6-v2` or a legal-domain fine-tuned model). These vectors capture the semantic meaning of the text. When a lawyer asks "What are the termination clauses?", that question is also converted into a vector, and the system retrieves the contract passages whose vectors are closest in the embedding space — regardless of the exact words used.

From the cosine similarity matrix in this assignment, we can observe this behavior directly: sentences about the same topic (e.g., two cricket sentences) have high similarity scores (close to 1.0), while sentences from different topics (e.g., a cricket sentence vs. a cybersecurity sentence) have low scores (close to 0.0). This demonstrates that embeddings cluster semantically related content together, enabling meaningful similarity search.

In the law firm system, the architecture would involve: chunking each contract into paragraphs, embedding each chunk, storing the vectors in a vector database (such as Pinecone, Weaviate, or pgvector), and at query time, embedding the lawyer's question and retrieving the top-k most similar chunks. This enables fast, accurate, semantically-aware search across thousands of contracts.
