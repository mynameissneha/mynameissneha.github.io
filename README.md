# Sneha Umrit

Backend engineer at Yelp in London, working on the APIs behind mobile search.

**https://usneha.com**

This repo holds my portfolio, blog and a resume you can query with GraphQL.

## Query my resume

My resume is a real GraphQL schema. Try this in the [playground](https://usneha.com/playground/):

```graphql
{
  currentJob {
    title
    company
    projects(limit: 3) { name impact }
  }
}
```

You can also filter by company, skill category or blog tag. The [schema](src/lib/schema.ts) uses the words a recruiter would search for: `currentJob`, `skills`, `education` and `sideProjects`. The same data is available as JSON at [`/api/resume.json`](https://usneha.com/api/resume.json).

## What's here

- **Projects:** write-ups, including [RecipeHouse](https://usneha.com/projects/recipehouse/), a live recipe app built with Next.js, FastAPI and PostgreSQL.
- **Blog:** technical notes, starting with [how the GraphQL resume works](https://usneha.com/blog/my-resume-has-a-graphql-api/).
- **Resume:** the [readable version](https://usneha.com/resume/), generated from the same data as the API.

## How it's built

- [Astro](https://astro.build) generates static pages, with posts and projects as Markdown content collections.
- `graphql-js` runs the schema at build time for the home page, and in the browser for the playground. No server is needed.
- GitHub Actions type-checks, builds and deploys to GitHub Pages on every push to `main`.
