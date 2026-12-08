import type { APIRoute } from 'astro';
import { person, jobs, education, skills } from '../../data/resume';
import { getApiData } from '../../lib/content';

export const GET: APIRoute = async () => {
  const { projects } = await getApiData();
  const { headline, languages, interests, name, title, team, company, location } = person;
  const profile = { name, title, team, company, location, summary: headline, spokenLanguages: languages, interests };
  const contact = { email: person.email, github: person.github, linkedin: person.linkedin };
  return new Response(
    JSON.stringify({ profile, contact, jobs, education, skills, sideProjects: projects }, null, 2),
    { headers: { 'Content-Type': 'application/json; charset=utf-8' } },
  );
};
