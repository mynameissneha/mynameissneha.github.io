// Single source of truth for the resume.
// The /resume page, /api/resume.json and the GraphQL playground all read from here,
// so edit this file and every view updates.
//
// Privacy: no phone number or home address, ever. Email is fine.

export interface Link { label: string; url: string }
/** A measurable outcome, e.g. { metric: 'p99 latency', value: '~300ms → ~120ms' } */
export interface Result { metric: string; value: string }
/** Something delivered in a job */
export interface WorkProject {
  name: string;
  /** One plain-English sentence on what changed because of this work */
  impact: string;
  summary: string;
  details: string[];
  results: Result[];
}
export interface Job {
  company: string;
  title: string;
  team: string | null;
  location: string;
  startDate: string; // YYYY-MM
  endDate: string | null; // null = current job
  projects: WorkProject[];
}
/** A university project (module coursework or dissertation) */
export interface UniversityProject {
  name: string;
  role: string;
  module: string;
  startDate: string;
  endDate: string;
  details: string[];
  award: string | null;
  /** Write-up on this site, if there is one */
  writeUpUrl: string | null;
}
export interface Education {
  school: string;
  degree: string;
  location: string;
  startDate: string;
  endDate: string;
  notes: string[];
  projects: UniversityProject[];
}
export interface SkillGroup { category: string; items: string[] }

export const person = {
  name: 'Sneha Umrit',
  title: 'Backend Engineer',
  team: 'Mobile Search',
  company: 'Yelp',
  headline: 'Backend engineer working on mobile search APIs',
  location: 'London, UK',
  email: 'snehaumrit@gmail.com',
  github: 'https://github.com/mynameissneha',
  linkedin: 'https://www.linkedin.com/in/sneha-umrit/',
  get links(): Link[] {
    return [
      { label: 'GitHub', url: this.github },
      { label: 'LinkedIn', url: this.linkedin },
    ];
  },
  languages: ['English', 'French', 'Hindi', 'Creole'],
  interests: ['Tennis', 'Graphic design', 'Volunteering'],
  bio: [
    "Hi, I'm Sneha! I'm a backend engineer at Yelp in London, building the APIs behind mobile search.",
    'Grab a cuppa and have a look around at my projects and notes, or try querying my resume.',
  ],
};

export const jobs: Job[] = [
  {
    company: 'Yelp UK Ltd',
    title: 'Backend Engineer',
    team: 'Mobile Search',
    location: 'London, UK',
    startDate: '2022-09',
    endDate: null,
    projects: [
      {
        name: 'GraphQL migration of mobile search',
        impact: 'Moved mobile search from REST to GraphQL, leading 5 teams over more than a year.',
        summary: 'Project lead for more than a year, working across 5 teams. Moved mobile search results from REST to GraphQL.',
        details: [
          'Wrote the core tech spec, planned the milestones, and balanced tech debt against delivery to stay on schedule.',
          'Delivered the migration step by step through A/B experiments and staged rollouts, checking each step against engagement and guardrail metrics.',
          'Redesigned backend data loading to run in parallel, which unblocked new product features on the search page.',
          'Built automated production parity testing with Claude Code to check changes across iOS and Android before launch.',
          'Mentored engineers from partner teams as they started working with GraphQL.',
        ],
        results: [],
      },
      {
        name: 'Video API performance',
        impact: 'Halved video fetch times, with p99 latency down from ~300ms to ~120ms.',
        summary: 'Built a RESTful API that fetches videos by combining data from two underlying endpoints, making video retrieval simpler.',
        details: [
          'Led a three-month performance project with the Content Data team, halving video fetch times so the improved video experience could roll out safely at large scale.',
        ],
        results: [
          { metric: 'Fetch time', value: '−50%' },
          { metric: 'p99 latency', value: '~300ms → ~120ms' },
        ],
      },
      {
        name: 'Infinite scroll on search results',
        impact: '+40% search pageviews and +8% ad clicks, increasing ARR.',
        summary: 'Led the Infinite Scroll project to support a higher ads load on the search results page (SERP).',
        details: ['Worked with iOS developers, the Ad Supply team and product managers to solve layout and compliance challenges.'],
        results: [
          { metric: 'Search pageviews', value: '+40%' },
          { metric: 'Ad clicks', value: '+8%' },
          { metric: 'ARR', value: 'Increased' },
        ],
      },
      {
        name: 'Search annotation infrastructure',
        impact: '+60K searches a month and more clicks in the restaurants vertical.',
        summary: "Led a cross-team project to modernise Yelp's search annotation infrastructure.",
        details: [
          'Wrote the technical documentation, streamlined the cohort logic, and created a runbook that informed roadmap planning and made onboarding easier for downstream teams.',
        ],
        results: [
          { metric: 'Searches', value: '+60K / month' },
          { metric: 'Clicks in the restaurants vertical', value: 'Increased' },
        ],
      },
      {
        name: 'Backend-driven mobile layout (SDUI)',
        impact: 'Teams ship mobile search changes faster and run experiments straight from the backend.',
        summary: 'Designed and refactored a backend-driven framework that controls the layout of components on the mobile search results page.',
        details: ['Improved developer velocity across multiple teams and made it possible to run quick experiments driven from the backend.'],
        results: [],
      },
      {
        name: 'Community and culture',
        impact: 'Brought engineers together through Hackathon 40, social events and virtual offsites.',
        summary: 'Led pre-networking and project formation for Hackathon 40, helping build community and innovation.',
        details: [
          'Organised and hosted social events and virtual offsites, which got positive feedback and increased engagement across engineering.',
          'Member of the AWE (Awesome Women in Engineering) Connections group. Organised a speed networking session at the AWE Summit.',
        ],
        results: [],
      },
    ],
  },
  {
    company: 'Blanche Birger Company Limited',
    title: 'RPA Developer Intern',
    team: null,
    location: 'Port Louis, Mauritius',
    startDate: '2021-07',
    endDate: '2021-08',
    projects: [
      {
        name: 'Invoice automation',
        impact: 'Automated pulling details out of invoices and filing documents, replacing manual work.',
        summary: 'Deployed an automation that extracts details such as customer name and reference number from dot-matrix invoices, using Document Understanding and Optical Character Recognition (OCR) on UiPath.',
        details: [
          'Engineered C# processes that automatically classify files based on the extracted data and store them accordingly.',
          'Completed the RPA Developer Foundation certification from UiPath Academy.',
        ],
        results: [],
      },
    ],
  },
];

export const education: Education[] = [
  {
    school: 'University of Nottingham',
    degree: 'BSc Computer Science with Artificial Intelligence, First Class Honours',
    location: 'Nottingham, UK',
    startDate: '2019-09',
    endDate: '2022-07',
    notes: ['Awarded the High Achievers Scholarship in 2019'],
    projects: [
      {
        name: 'Empathetic Conversational Agent in Mental Health Apps',
        role: 'Individual dissertation',
        module: 'COMP 3003',
        startDate: '2021-09',
        endDate: '2022-05',
        details: [
          'Developed a text-based conversational agent that uses deep learning for emotion recognition and sentence synthesis, with Python, TensorFlow Keras and an SQLite database.',
          'Hosted the bot in a web app built with HTML, CSS and JavaScript.',
          'Did exploratory data analysis and visualisation of the Facebook AI Empathetic Dialogues and Counsel Chat corpora to guide pre-processing.',
        ],
        award: null,
        writeUpUrl: '/projects/empathetic-conversational-agent/',
      },
      {
        name: 'Software Engineering Group Project',
        role: 'Team lead',
        module: 'COMP 2019',
        startDate: '2020-09',
        endDate: '2021-04',
        details: [
          'Developed an Android app in Java that uses Bluetooth Low Energy for proximity detection and data exchange, synchronising nearby phones into one hi-fi sound system using the Network Time Protocol.',
          'Led the team and managed the workload with agile development, using the Scrum framework.',
        ],
        award: 'Best Demo Team, for a meritorious project in second year',
        writeUpUrl: '/projects/software-engineering-group-project/',
      },
    ],
  },
];

// Categories as on the resume doc. "Also used in side projects" lists what
// RecipeHouse is built with (see src/content/projects/recipehouse.md).
export const skills: SkillGroup[] = [
  { category: 'Programming languages', items: ['Python'] },
  { category: 'Version control', items: ['Git'] },
  { category: 'IDEs', items: ['VS Code', 'Xcode'] },
  { category: 'Databases', items: ['NoSQL: Cassandra'] },
  { category: 'APIs and data querying', items: ['REST', 'GraphQL'] },
  { category: 'Monitoring and observability', items: ['Splunk', 'SignalFx', 'Grafana'] },
  { category: 'Prototyping', items: ['Figma'] },
  { category: 'AI tools', items: ['Claude Code (custom skills; MCP integrations with Jira, Slack, Sourcegraph, Splunk and Grafana)'] },
  { category: 'Also used in side projects', items: ['TypeScript', 'React', 'Next.js', 'FastAPI', 'PostgreSQL'] },
];

const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
export const formatMonth = (ym: string | null) => {
  if (!ym) return 'Present';
  const [y, m] = ym.split('-');
  return `${months[Number(m) - 1]} ${y}`;
};
