# Sneha Umrit

Backend engineer at Yelp in London, working on the APIs behind mobile search.

**https://mynameissneha.github.io**

This repo holds my portfolio, blog and a resume you can query with GraphQL.

## Query my resume

My resume is a real GraphQL schema. Try this in the [playground](https://mynameissneha.github.io/playground/):

```graphql
{
  currentJob {
    title
    company
    projects(limit: 3) { name impact }
  }
}
```

You can also filter by company, skill category or blog tag. The [schema](src/lib/schema.ts) uses the words a recruiter would search for: `currentJob`, `skills`, `education` and `sideProjects`. The same data is available as JSON at [`/api/resume.json`](https://mynameissneha.github.io/api/resume.json).

## What's here

- **Projects:** write-ups, including [RecipeHouse](https://mynameissneha.github.io/projects/recipehouse/), a live recipe app built with Next.js, FastAPI and PostgreSQL.
- **Blog:** technical notes, starting with [how the GraphQL resume works](https://mynameissneha.github.io/blog/my-resume-has-a-graphql-api/).
- **Resume:** the [readable version](https://mynameissneha.github.io/resume/), generated from the same data as the API.

## How it's built

- [Astro](https://astro.build) generates static pages, with posts and projects as Markdown content collections.
- `graphql-js` runs the schema at build time for the home page, and in the browser for the playground. No server is needed.
- GitHub Actions type-checks, builds and deploys to GitHub Pages on every push to `main`.
