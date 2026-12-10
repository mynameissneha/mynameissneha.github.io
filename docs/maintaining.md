# Maintaining the site

Notes for updating the site.

## Everyday tasks

| I want to… | Do this |
|---|---|
| Check changes before publishing | `npm run dev`, then open http://localhost:4321. This copy runs only on your computer. |
| Write a blog post | Add `src/content/blog/my-post.md` (copy the front matter from an existing post). Set `draft: true` to keep it off the live site. |
| Add a project | Add `src/content/projects/my-project.md`. Use `featured: true` and `liveUrl` for live products. |
| Update my resume | Edit `src/data/resume.ts`. The resume page, `/api/resume.json` and the GraphQL playground all update. |
| Add the resume PDF | Save it as `public/resume.pdf`. A download button appears automatically. |
| Add images | Put them in `public/images/...` and reference them as `/images/...`. |
| Publish | Commit and push to `main`. GitHub Actions builds and deploys in about a minute. |
