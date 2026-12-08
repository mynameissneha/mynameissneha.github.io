import { getCollection } from 'astro:content';
import type { PostSummary, ProjectSummary } from './schema';

export async function getProjects() {
  const all = await getCollection('projects');
  return all.sort(
    (a, b) => Number(b.data.featured) - Number(a.data.featured) || b.data.date.getTime() - a.data.date.getTime(),
  );
}

export async function getPosts() {
  const all = await getCollection('blog', ({ data }) => import.meta.env.DEV || !data.draft);
  return all.sort((a, b) => b.data.date.getTime() - a.data.date.getTime());
}

export const isoDate = (d: Date) => d.toISOString().slice(0, 10);
export const displayDate = (d: Date) =>
  d.toLocaleDateString('en-GB', { day: 'numeric', month: 'long', year: 'numeric', timeZone: 'UTC' });

export async function getApiData(): Promise<{ projects: ProjectSummary[]; posts: PostSummary[] }> {
  const [projects, posts] = await Promise.all([getProjects(), getPosts()]);
  return {
    projects: projects.map((p) => ({
      slug: p.id,
      name: p.data.title,
      year: p.data.date.getUTCFullYear(),
      summary: p.data.summary,
      writeUpUrl: `/projects/${p.id}/`,
      liveUrl: p.data.liveUrl ?? null,
      techStack: p.data.stack,
      featured: p.data.featured,
    })),
    posts: posts.map((p) => ({
      slug: p.id,
      title: p.data.title,
      date: isoDate(p.data.date),
      summary: p.data.summary,
      tags: p.data.tags,
      url: `/blog/${p.id}/`,
    })),
  };
}
