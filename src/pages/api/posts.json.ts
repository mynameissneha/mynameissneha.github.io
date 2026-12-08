import type { APIRoute } from 'astro';
import { getApiData } from '../../lib/content';

export const GET: APIRoute = async () => {
  const { posts } = await getApiData();
  return new Response(JSON.stringify(posts, null, 2), {
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
  });
};
