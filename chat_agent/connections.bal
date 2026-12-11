import ballerina/ai;
import ballerinax/ai.openai;
import ballerinax/ai.pinecone;

final pinecone:VectorStore pineconeVectorstore = check new (pineconeServiceUrl, pineconeApiKey);
final openai:EmbeddingProvider openaiEmbeddingprovider = check new (openaiApiKey, openai:TEXT_EMBEDDING_3_SMALL);
final ai:VectorKnowledgeBase productKb = new (pineconeVectorstore, openaiEmbeddingprovider);
