# Ollama Implementation Example

This directory contains example implementations of the 7-Layer Architecture for local models via Ollama.

## Structure

```
ollama/
├── README.md                    # This file
├── Modelfile                    # Custom model definition
├── src/                         # Python orchestration code
│   ├── __init__.py
│   ├── assistant.py             # Main assistant class
│   ├── context.py               # Context management
│   ├── orchestration.py         # Agent orchestration
│   ├── memory.py                # Checkpoints and persistence
│   ├── workflows.py             # Workflow implementations
│   └── knowledge.py             # Knowledge base operations
├── prompts/                     # System prompts
│   └── ...
├── knowledge/                   # Knowledge base
│   └── ...
├── checkpoints/                 # Session saves
└── config.yaml                  # Configuration
```

## Advantages of Local Models

| Advantage | Benefit |
|-----------|---------|
| **Privacy** | Code never leaves your machine |
| **Cost** | No per-token charges |
| **Customization** | Fine-tune for your domain |
| **Control** | Full control over model behavior |
| **Offline** | Works without internet |

## Custom Modelfile

```dockerfile
# Modelfile
FROM codellama:13b

# Project-specific system prompt
SYSTEM """
You are a development assistant for [project].

## Principles
1. Spec-first development
2. Test-first implementation
3. Simplicity over complexity

## Conventions
- [Your conventions here]
"""

# Model parameters
PARAMETER temperature 0.7
PARAMETER num_ctx 8192
PARAMETER stop "```"
```

Build with:
```bash
ollama create dev-assistant -f Modelfile
```

## Python Orchestration

### Main Assistant Class
```python
# src/assistant.py
import ollama
from .context import ContextManager
from .memory import MemoryManager
from .knowledge import KnowledgeBase

class DevelopmentAssistant:
    def __init__(self, model="dev-assistant"):
        self.model = model
        self.context = ContextManager()
        self.memory = MemoryManager()
        self.knowledge = KnowledgeBase()

    def specify(self, feature_description: str) -> str:
        """Create feature specification."""
        # Search knowledge for relevant patterns
        relevant = self.knowledge.search(feature_description)

        # Build prompt with context
        prompt = self.context.build_prompt(
            role="specification_architect",
            task=f"Create specification for: {feature_description}",
            knowledge=relevant
        )

        # Generate response
        response = ollama.generate(
            model=self.model,
            prompt=prompt
        )

        return response['response']

    def checkpoint(self, name: str):
        """Save current state."""
        self.memory.save_checkpoint(name)

    def compound(self, learning: str):
        """Capture learning to knowledge base."""
        self.knowledge.add_entry(learning)
```

### Context Manager
```python
# src/context.py
from pathlib import Path

class ContextManager:
    def __init__(self):
        self.base_context = self._load_base_context()
        self.token_budget = 8192  # Adjust per model

    def _load_base_context(self) -> str:
        """Load project context."""
        context_file = Path(".ollama/context.md")
        if context_file.exists():
            return context_file.read_text()
        return ""

    def build_prompt(self, role: str, task: str, knowledge: str = "") -> str:
        """Build prompt with context injection."""
        prompt = f"""
{self.base_context}

## Role
{role}

## Relevant Knowledge
{knowledge}

## Task
{task}
"""
        return prompt

    def estimate_tokens(self, text: str) -> int:
        """Rough token estimation."""
        return len(text) // 4
```

### Knowledge Base
```python
# src/knowledge.py
from pathlib import Path
import json

class KnowledgeBase:
    def __init__(self, path: str = "knowledge"):
        self.path = Path(path)

    def search(self, query: str) -> str:
        """Search knowledge base for relevant entries."""
        results = []
        for file in self.path.rglob("*.md"):
            content = file.read_text()
            if self._is_relevant(query, content):
                results.append(content)
        return "\n\n---\n\n".join(results[:3])

    def _is_relevant(self, query: str, content: str) -> bool:
        """Simple relevance check (improve with embeddings)."""
        query_words = set(query.lower().split())
        content_words = set(content.lower().split())
        overlap = len(query_words & content_words)
        return overlap >= 2

    def add_entry(self, entry: dict):
        """Add new knowledge entry."""
        category = entry.get('category', 'general')
        title = entry.get('title', 'untitled')

        file_path = self.path / category / f"{title}.md"
        file_path.parent.mkdir(parents=True, exist_ok=True)
        file_path.write_text(entry['content'])
```

## CLI Interface

```python
# cli.py
import click
from src.assistant import DevelopmentAssistant

assistant = DevelopmentAssistant()

@click.group()
def cli():
    pass

@cli.command()
@click.argument('feature')
def specify(feature):
    """Create feature specification."""
    result = assistant.specify(feature)
    click.echo(result)

@cli.command()
@click.argument('name')
def checkpoint(name):
    """Save checkpoint."""
    assistant.checkpoint(name)
    click.echo(f"Checkpoint saved: {name}")

if __name__ == '__main__':
    cli()
```

## Model Selection Guide

| Model | Size | Use Case |
|-------|------|----------|
| codellama:7b | 7B | Fast, simple tasks |
| codellama:13b | 13B | Balanced |
| codellama:34b | 34B | Complex reasoning |
| deepseek-coder:6.7b | 6.7B | Code-focused |
| mistral:7b | 7B | General purpose |
| mixtral:8x7b | 47B | High quality |

## RAG Integration

For better knowledge retrieval, integrate embeddings:

```python
from sentence_transformers import SentenceTransformer
import chromadb

class VectorKnowledge:
    def __init__(self):
        self.model = SentenceTransformer('all-MiniLM-L6-v2')
        self.client = chromadb.Client()
        self.collection = self.client.create_collection("knowledge")

    def add(self, text: str, metadata: dict):
        embedding = self.model.encode(text).tolist()
        self.collection.add(
            embeddings=[embedding],
            documents=[text],
            metadatas=[metadata],
            ids=[metadata['id']]
        )

    def search(self, query: str, n: int = 3) -> list:
        embedding = self.model.encode(query).tolist()
        results = self.collection.query(
            query_embeddings=[embedding],
            n_results=n
        )
        return results['documents'][0]
```

## Getting Started

1. Install Ollama: `curl -fsSL https://ollama.ai/install.sh | sh`
2. Pull a model: `ollama pull codellama:13b`
3. Create custom Modelfile
4. Build: `ollama create dev-assistant -f Modelfile`
5. Run: `python cli.py specify "user authentication"`

## Notes

Local models give you full control and privacy, but require more implementation work. The Python orchestration layer handles what Claude Code provides built-in.
