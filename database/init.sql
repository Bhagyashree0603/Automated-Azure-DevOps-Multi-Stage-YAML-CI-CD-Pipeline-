CREATE TABLE IF NOT EXISTS posts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO posts (title, content)
VALUES
(
    'Welcome to Azure Blogging Platform',
    'This is our first blog post using PostgreSQL.'
),
(
    'Learning Azure DevOps',
    'Building an automated CI/CD pipeline with Azure DevOps.'
);
