// The resume as a GraphQL API. Runs at build time (home page) and in the
// browser (playground). No server: the schema executes against static data.
//
// Naming rule: use the words someone hiring would use. Ask "what would a
// recruiter type?", not "what is the data called internally?".
import { buildSchema, graphql, type ExecutionResult } from 'graphql';
import { person, jobs, education, skills } from '../data/resume';

export interface ProjectSummary {
  slug: string;
  name: string;
  year: number;
  summary: string;
  writeUpUrl: string;
  liveUrl: string | null;
  techStack: string[];
  featured: boolean;
}
export interface PostSummary {
  slug: string;
  title: string;
  date: string;
  summary: string;
  tags: string[];
  url: string;
}

export const typeDefs = /* GraphQL */ `
"""
Sneha Umrit's resume as a GraphQL API. Start with profile or currentJob.
"""
type Query {
  "Who Sneha is: name, current title, company and location."
  profile: Profile!
  "How to get in touch."
  contact: Contact!
  "The job Sneha has right now."
  currentJob: Job
  "Every job, newest first. Filter by company (case-insensitive, partial match)."
  jobs(company: String): [Job!]!
  education: [Education!]!
  "Skills grouped by category, e.g. skills(category: \\"APIs\\")."
  skills(category: String): [SkillGroup!]!
  "Things Sneha has built outside work. featured: true for the highlights."
  sideProjects(featured: Boolean): [SideProject!]!
  "Posts from the blog, newest first."
  blogPosts(tag: String, limit: Int): [BlogPost!]!
}

type Profile {
  name: String!
  "Job title, e.g. Backend Engineer."
  title: String!
  team: String
  company: String!
  location: String!
  "One-line summary."
  summary: String!
  spokenLanguages: [String!]!
  interests: [String!]!
}

type Contact {
  email: String!
  github: String!
  linkedin: String!
}

type Job {
  company: String!
  title: String!
  team: String
  location: String!
  "YYYY-MM"
  startDate: String!
  "YYYY-MM, or null for the current job."
  endDate: String
  isCurrent: Boolean!
  "What Sneha delivered in this job, most significant first."
  projects(limit: Int): [WorkProject!]!
}

type WorkProject {
  name: String!
  "What changed because of this work, in one sentence. Start here."
  impact: String!
  summary: String!
  details: [String!]!
  "Individual measured outcomes, for when you want the numbers on their own."
  results: [Result!]!
}

type Result {
  "What was measured, e.g. p99 latency."
  metric: String!
  "The outcome, e.g. ~300ms → ~120ms."
  value: String!
}

type Education {
  school: String!
  degree: String!
  location: String!
  startDate: String!
  endDate: String!
  "Awards and other notes."
  notes: [String!]!
  "Dissertation and module projects."
  projects: [UniversityProject!]!
}

type UniversityProject {
  name: String!
  "e.g. Team lead, Individual dissertation."
  role: String!
  "Module code, e.g. COMP 3003."
  module: String!
  startDate: String!
  endDate: String!
  details: [String!]!
  award: String
  "Write-up on this site, if there is one."
  writeUpUrl: String
}

type SkillGroup {
  category: String!
  items: [String!]!
}

type SideProject {
  name: String!
  year: Int!
  summary: String!
  techStack: [String!]!
  "The product itself, if it's live."
  liveUrl: String
  "Write-up on this site."
  writeUpUrl: String!
  featured: Boolean!
}

type BlogPost {
  title: String!
  date: String!
  summary: String!
  tags: [String!]!
  url: String!
}
`;

const schema = buildSchema(typeDefs);

const includes = (a: string, b: string) => a.toLowerCase().includes(b.toLowerCase());
const take = <T>(list: T[], limit?: number | null) => (limit == null ? list : list.slice(0, Math.max(0, limit)));

const toJob = (j: (typeof jobs)[number]) => ({
  ...j,
  isCurrent: j.endDate === null,
  projects: ({ limit }: { limit?: number }) => take(j.projects, limit),
});

export function createRoot(projects: ProjectSummary[], posts: PostSummary[]) {
  return {
    profile: () => ({
      name: person.name,
      title: person.title,
      team: person.team,
      company: person.company,
      location: person.location,
      summary: person.headline,
      spokenLanguages: person.languages,
      interests: person.interests,
    }),
    contact: () => ({ email: person.email, github: person.github, linkedin: person.linkedin }),
    currentJob: () => {
      const j = jobs.find((x) => x.endDate === null);
      return j ? toJob(j) : null;
    },
    jobs: ({ company }: { company?: string }) =>
      jobs.filter((j) => !company || includes(j.company, company)).map(toJob),
    education: () => education,
    skills: ({ category }: { category?: string }) =>
      skills.filter((s) => !category || includes(s.category, category)),
    sideProjects: ({ featured }: { featured?: boolean }) =>
      projects.filter((p) => featured == null || p.featured === featured),
    blogPosts: ({ tag, limit }: { tag?: string; limit?: number }) =>
      take(posts.filter((p) => !tag || p.tags.some((t) => t.toLowerCase() === tag.toLowerCase())), limit),
  };
}

export function execute(
  source: string,
  root: ReturnType<typeof createRoot>,
  variableValues?: Record<string, unknown>,
): Promise<ExecutionResult> {
  return graphql({ schema, source, rootValue: root, variableValues });
}
