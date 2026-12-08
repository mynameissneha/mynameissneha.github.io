import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const projects = defineCollection({
  loader: glob({ pattern: '**/*.{md,mdx}', base: './src/content/projects' }),
  schema: z.object({
    title: z.string(),
    date: z.coerce.date(),
    summary: z.string(),
    cover: z.string().optional(),
    // Where the post first lived (old WordPress site), kept for reference.
    origin: z.url().optional(),
    liveUrl: z.url().optional(),
    stack: z.array(z.string()).default([]),
    featured: z.boolean().default(false),
    // Emoji shown on the project's card
    icon: z.string().default('✨'),
  }),
});

const blog = defineCollection({
  loader: glob({ pattern: '**/*.{md,mdx}', base: './src/content/blog' }),
  schema: z.object({
    title: z.string(),
    date: z.coerce.date(),
    summary: z.string(),
    tags: z.array(z.string()).default([]),
    // Drafts render in `npm run dev` but are left out of the built site.
    draft: z.boolean().default(false),
    updated: z.coerce.date().optional(),
    // Emoji shown on the post's card
    icon: z.string().default('📝'),
  }),
});

export const collections = { projects, blog };
