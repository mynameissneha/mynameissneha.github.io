---
title: "My resume has a GraphQL API"
date: 2026-12-08
summary: "How this site serves my resume as a GraphQL schema with no server, and why I built it that way."
tags: ["graphql", "this-site"]
icon: "🔍"
---

I spend most of my working day designing GraphQL schemas for mobile search, so when I rebuilt this site it felt natural to make the resume queryable too. You can [try the playground](/playground/).

## No server

The whole site is static files on GitHub Pages, but the playground really does run your query. It uses [`graphql-js`](https://github.com/graphql/graphql-js), the reference implementation, which runs fine in a browser:

```ts
import { buildSchema, graphql } from 'graphql';

const schema = buildSchema(typeDefs);
const result = await graphql({ schema, source: query, rootValue: root });
```

`typeDefs` is the schema in SDL, and `root` is an object of resolver functions over a TypeScript file that holds my resume. The same file builds the readable [resume page](/resume/) and [`/api/resume.json`](/api/resume.json), so the three views can't get out of sync.

The query at the top of the home page also runs through this schema. That happens once, at build time, so the home page needs no JavaScript to show its result.

## Schema choices

A few small choices, made for the same reasons I'd make them at work:

- **Name things the way the reader would.** The first version had a `me` field and work `highlights`. Those made sense to me, but nobody hiring thinks in those words. Now it's `profile`, `contact`, `currentJob`, and work `projects` with their `results`, so a query reads like the question you're actually asking:

  ```graphql
  {
    currentJob {
      title
      projects(limit: 3) { name impact }
    }
  }
  ```

- **A readable field first, structured data second.** Each project has `impact`, one plain sentence like "Halved video fetch times, with p99 latency down from ~300ms to ~120ms." If you want the raw numbers, `results { metric value }` is still there.

- **Shortcuts for common questions.** `currentJob` exists even though `jobs` already includes it, because "what does she do now?" is the first thing people ask.
- **Arguments where people actually filter.** `jobs(company:)`, `skills(category:)` and `blogPosts(tag:, limit:)`. I didn't add generic filtering for every field.
- **Nullable where null means something.** `Job.endDate` is `null` for my current job, and `isCurrent: Boolean!` is there so clients don't have to work that out themselves.
- **Descriptions on everything.** The playground's schema panel is generated from the SDL, so the docs are the descriptions.

If you want to see how it's built, the source is [on GitHub](https://github.com/mynameissneha/mynameissneha.github.io).
