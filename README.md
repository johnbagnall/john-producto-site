# Personal Portfolio & Blog

A modern, fast, and beautiful personal portfolio website built with Astro, TinaCMS, and Shadcn UI.

## 🚀 Features

- **Astro** - Fast, modern static site generation
- **TinaCMS** - Git-based content management system
- **Shadcn UI** - Beautiful, accessible React components
- **Tailwind CSS** - Utility-first CSS framework
- **Dark Mode** - Built-in theme toggle with persistent preferences
- **SEO Optimized** - Meta tags, Open Graph, and Twitter cards
- **Responsive** - Mobile-first design that works everywhere
- **TypeScript** - Type-safe development

## 📁 Project Structure

```
/
├── deploy/              # Deployment configuration and scripts
├── public/              # Static assets
├── src/
│   ├── components/      # Astro and React components
│   │   └── ui/         # Shadcn UI components
│   ├── content/        # Blog posts and portfolio items (Markdown)
│   │   ├── blog/
│   │   └── portfolio/
│   ├── layouts/        # Page layouts
│   ├── lib/            # Utilities (cn helper)
│   ├── pages/          # Routes
│   │   ├── blog/
│   │   ├── portfolio/
│   │   ├── about.astro
│   │   ├── index.astro
│   │   └── 404.astro
│   └── styles/         # Global CSS
├── tina/               # TinaCMS configuration
└── package.json
```

## 🛠️ Local Development Setup

### Prerequisites

- Node.js 20+ installed
- npm or yarn package manager

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd <your-repo-name>
```

2. Install dependencies:
```bash
npm install
```

3. Set up environment variables (optional for local dev):
```bash
cp .env.example .env
```

For local development, TinaCMS works without cloud credentials.

4. Start the development server:
```bash
npm run dev
```

This will start both Astro dev server (http://localhost:4321) and TinaCMS local server.

5. Access the CMS:
- Visit http://localhost:4321/admin to access the TinaCMS editor
- Edit your blog posts and portfolio items visually

## 📝 Content Management

### Local Mode (Development)

During development, TinaCMS runs in local mode. You can:
- Edit content at `/admin`
- Changes are saved directly to your filesystem
- Commit changes to Git as you would with code

### TinaCMS Cloud (Production)

For production deployments with a hosted CMS:

1. Sign up at [https://app.tina.io](https://app.tina.io)
2. Create a new project
3. Get your credentials:
   - Client ID
   - Read-only token
4. Add to your `.env`:
```bash
TINA_CLIENT_ID=your_client_id_here
TINA_TOKEN=your_token_here
```

5. Connect your Git repository in Tina Cloud dashboard
6. Invite team members to edit content

### Adding Content

#### Blog Posts

Create a new file in `src/content/blog/` with frontmatter:

```markdown
---
title: "Your Post Title"
date: 2024-03-20
description: "A brief description"
tags: ["tag1", "tag2"]
draft: false
---

Your content here...
```

#### Portfolio Items

Create a new file in `src/content/portfolio/` with frontmatter:

```markdown
---
title: "Project Name"
description: "Brief project description"
tags: ["React", "TypeScript"]
liveUrl: "https://example.com"
githubUrl: "https://github.com/username/repo"
featured: true
---

Detailed project information...
```

## 🎨 Customization

### Update Personal Information

1. Edit `src/components/Header.astro` - Update name/logo
2. Edit `src/components/Footer.astro` - Update social links
3. Edit `src/pages/index.astro` - Update hero section and bio
4. Edit `src/pages/about.astro` - Update about page content

### Styling

- Global styles: `src/styles/global.css`
- Theme colors: CSS variables in `global.css`
- Component styles: Individual component files
- Tailwind config: `tailwind.config.js` (if needed)

## 🏗️ Build

Build the site for production:

```bash
npm run build
```

Preview the production build:

```bash
npm run preview
```

## 🚀 Deployment to Digital Ocean Droplet

See [deploy/DEPLOYMENT.md](deploy/DEPLOYMENT.md) for detailed deployment instructions.

### Quick Deploy

1. Make deploy script executable:
```bash
chmod +x deploy/deploy.sh
```

2. Update `deploy/deploy.sh` with your droplet IP

3. Run deployment:
```bash
./deploy/deploy.sh
```

## 📋 Available Commands

| Command | Action |
| :------ | :----- |
| `npm install` | Install dependencies |
| `npm run dev` | Start dev server with TinaCMS |
| `npm run build` | Build TinaCMS admin + Astro site |
| `npm run preview` | Preview production build |
| `npm run astro ...` | Run Astro CLI commands |

## 🔧 Tech Stack

- **Framework**: Astro 6.x
- **UI Components**: Shadcn UI (Radix UI + Tailwind)
- **CMS**: TinaCMS
- **Styling**: Tailwind CSS 4.x
- **Icons**: Lucide React
- **Language**: TypeScript

## 📄 License

MIT

## 🤝 Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.

## 📞 Support

For issues or questions:
- Check the [Astro documentation](https://docs.astro.build)
- Check the [TinaCMS documentation](https://tina.io/docs)
- Check the [Shadcn UI documentation](https://ui.shadcn.com)
