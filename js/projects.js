export const projects = [
    {
        title: "AI Document Platform",
        image: "images/ai-document-platform.png?v=c2a109e9b07b",
        imageAlt: "AI Document Platform showing document upload, AI answers, and source citations",
        technologies: "Python | FastAPI | PostgreSQL | pgvector | React | Hybrid Search | RAG | AI Tool Calling",
        description: "An AI-powered document knowledge application built with FastAPI and React. Upload documents, extract and chunk text, generate embeddings, and retrieve relevant information using hybrid vector and PostgreSQL full-text search. Ask questions and receive grounded answers with source citations. Features AI tool calling, automated RAG evaluation, and the ability to recognize when information is unavailable.",
        details: [
            { label: "Test results:", text: "45 backend tests passed. RAG evaluation: 4/4 tests passed." }
        ],
        links: [
            { label: "Live Demo", url: "/ai-document-platform/" },
            { label: "Backend Source", url: "https://github.com/leblancr/ai-document-platform/tree/main/backend" },
            { label: "React Source", url: "https://github.com/leblancr/ai-document-platform/tree/main/frontend" }
        ]
    },
    {
        title: "Crypto Charts",
        image: "images/crypto-charts.png?v=2168c07c5289",
        imageAlt: "Crypto Charts application screenshot",
        technologies: "FastAPI | PostgreSQL | React | Svelte | Chart.js",
        description: "A cryptocurrency tracking application with JWT authentication, user accounts, saved watchlists, live price charts, and an AI assistant. The AI assistant uses tool calling to analyze market movers, individual cryptocurrencies, and historical price performance. Features an independent FastAPI backend and separately developed React and Svelte frontends.",
        links: [
            { label: "Live Demo", url: "/crypto-charts/" },
            { label: "Backend Source", url: "https://github.com/leblancr/crypto-charts-backend" },
            { label: "React Source", url: "https://github.com/leblancr/crypto-charts-react" }
        ]
    },
    {
        title: "Django Portfolio / Polls App",
        image: "images/django-polls.png?v=a27b28305eca",
        imageAlt: "Django application screenshot",
        technologies: "Django | Python | PostgreSQL | HTML/CSS",
        description: "A deployed Django application hosted on FreeBSD using Gunicorn and Nginx. Demonstrates relational data models, CRUD operations, templates, static assets, and production deployment.",
        links: [
            { label: "Live Demo", url: "/polls/" },
            { label: "Source", url: "https://github.com/leblancr/django-apps" }
        ]
    },
    {
        title: "Crypto Realtime",
        image: "images/crypto-realtime.png?v=f6da18713e8c",
        imageAlt: "Crypto Realtime live blockchain dashboard",
        technologies: "Elixir | Phoenix | LiveView | Blockchain | Cryptocurrency",
        description: "A real-time blockchain and cryptocurrency dashboard built with Elixir and Phoenix. Streams newly observed blockchain blocks and displays live charts for Bitcoin, Ethereum, and the top 50 cryptocurrencies.",
        links: [
            { label: "Live Demo", url: "/crypto-realtime/" },
            { label: "Source", url: "https://github.com/leblancr/crypto-realtime" }
        ]
    }
];
