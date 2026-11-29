import React, { useEffect, useState } from "react";

const API_URL = import.meta.env.VITE_API_URL || "/api";

function App() {
  const [posts, setPosts] = useState([]);
  const [title, setTitle] = useState("");
  const [content, setContent] = useState("");
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  async function loadPosts() {
    try {
      setError("");
      const response = await fetch(`${API_URL}/posts`);

      if (!response.ok) {
        throw new Error("Unable to load blog posts");
      }

      const data = await response.json();
      setPosts(data);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => {
    loadPosts();
  }, []);

  async function addPost(event) {
    event.preventDefault();

    if (!title.trim() || !content.trim()) {
      setError("Please enter both title and content.");
      return;
    }

    try {
      setError("");

      const response = await fetch(`${API_URL}/posts`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ title, content })
      });

      if (!response.ok) {
        throw new Error("Unable to create blog post");
      }

      setTitle("");
      setContent("");
      await loadPosts();
    } catch (err) {
      setError(err.message);
    }
  }

  return (
    <div className="app">
      <header className="header">
        <h1>My Blogging Platform</h1>
        <p>Share your ideas with the world.</p>
      </header>

      <main className="container">
        <section className="form-section">
          <h2>Create a New Blog</h2>

          <form onSubmit={addPost}>
            <input
              type="text"
              placeholder="Enter blog title"
              value={title}
              onChange={(event) => setTitle(event.target.value)}
            />

            <textarea
              placeholder="Write your blog content..."
              value={content}
              onChange={(event) => setContent(event.target.value)}
              rows="5"
            />

            <button type="submit">Publish Blog</button>
          </form>
        </section>

        <section className="posts-section">
          <h2>Latest Blog Posts</h2>

          {error && <p className="error">{error}</p>}

          {loading ? (
            <p>Loading posts...</p>
          ) : posts.length === 0 ? (
            <p>No blog posts available. Create your first post!</p>
          ) : (
            posts.map((post) => (
              <article className="post-card" key={post.id}>
                <h3>{post.title}</h3>
                <p>{post.content}</p>
                <small>
                  {post.created_at
                    ? new Date(post.created_at).toLocaleString()
                    : ""}
                </small>
              </article>
            ))
          )}
        </section>
      </main>
    </div>
  );
}

export default App;
