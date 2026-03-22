# Quick Start Guide

Your personal portfolio website is ready! Here's how to get started.

## ✅ What's Been Set Up

- ✅ Astro 6.x with React integration
- ✅ TinaCMS for content management
- ✅ Shadcn UI components (Card, Badge, Button, NavigationMenu, Separator)
- ✅ Tailwind CSS v4 with dark mode support
- ✅ All pages: Home, Blog, Portfolio, About, and 404
- ✅ 2 sample blog posts
- ✅ 3 sample portfolio projects
- ✅ Digital Ocean deployment configuration

## 🚀 Start Development

```bash
npm run dev
```

This starts both:
- **Astro dev server**: http://localhost:4321
- **TinaCMS editor**: http://localhost:4321/admin

## 📝 Next Steps

### 1. Customize Your Information

Edit these files to add your personal information:

- **`src/components/Header.astro`** - Change "Your Name" to your actual name
- **`src/components/Footer.astro`** - Update social media links
- **`src/pages/index.astro`** - Update hero section and bio
- **`src/pages/about.astro`** - Update your background and skills

### 2. Add Your Content

#### Via TinaCMS (Recommended)
1. Visit http://localhost:4321/admin
2. Click "Blog Posts" or "Portfolio Items"
3. Edit existing items or create new ones
4. Changes save automatically to `src/content/`

#### Manually
1. Add blog posts to `src/content/blog/`
2. Add portfolio items to `src/content/portfolio/`
3. Follow the frontmatter format from the sample files

### 3. Update Styling (Optional)

- **Theme colors**: Edit `src/styles/global.css`
- **Component styles**: Modify individual component files
- **Add Shadcn components**: Copy from https://ui.shadcn.com

### 4. Deploy to Digital Ocean

See `deploy/DEPLOYMENT.md` for detailed instructions.

Quick deploy:
```bash
chmod +x deploy/deploy.sh
# Edit deploy.sh with your droplet IP
./deploy/deploy.sh
```

## 📚 Key Files & Directories

```
src/
├── components/         # React & Astro components
│   ├── ui/            # Shadcn UI components
│   ├── Header.astro   # Site header
│   ├── Footer.astro   # Site footer
│   └── ThemeToggle.tsx # Dark mode toggle
├── content/           # Your content (Markdown)
│   ├── blog/         # Blog posts
│   └── portfolio/    # Portfolio items
├── layouts/          # Page layouts
│   └── Layout.astro  # Main layout
├── pages/            # Routes
│   ├── blog/        # Blog pages
│   ├── portfolio/   # Portfolio page
│   ├── about.astro  # About page
│   └── index.astro  # Home page
└── styles/
    └── global.css   # Global styles & theme
```

## 🎨 Features Overview

### Dark Mode
- Automatic theme detection based on system preference
- Toggle button in header
- Persistent theme choice in localStorage

### Blog
- Markdown-based posts with frontmatter
- Tag support
- Reading time estimates
- SEO meta tags

### Portfolio
- Project cards with tech tags
- Live demo and GitHub links
- Featured projects

### TinaCMS
- Local mode for development (no cloud needed)
- Visual content editing
- Git-based content storage
- Optional Tina Cloud for production

## 🔧 Available Commands

```bash
npm run dev       # Start dev server + TinaCMS
npm run build     # Build for production
npm run preview   # Preview production build
```

## 📖 Documentation

- [Astro Docs](https://docs.astro.build)
- [TinaCMS Docs](https://tina.io/docs)
- [Shadcn UI](https://ui.shadcn.com)
- [Tailwind CSS](https://tailwindcss.com)

## 🐛 Troubleshooting

### Dev server won't start
```bash
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### Content not showing
- Check that markdown files are in the correct directory
- Verify frontmatter matches the schema in `src/content.config.ts`

### Styles not applying
- Restart dev server
- Check Tailwind classes are correct
- Verify `src/styles/global.css` is imported in layout

## 💡 Tips

1. **Use TinaCMS for content** - It's easier than manually editing markdown
2. **Test dark mode** - Click the moon/sun icon in the header
3. **Customize colors** - Edit CSS variables in `global.css`
4. **Add more Shadcn components** - They're already set up, just copy & paste
5. **Keep it simple** - Focus on content first, styling later

Happy building! 🎉
