---
title: Building a Portfolio with TinaCMS
date: 2024-03-10T00:00:00.000Z
description: A comprehensive guide to managing your portfolio content with TinaCMS and Git-based workflows
draft: false
---

~~Managing content for your portfolio shouldn't be complicated. TinaCMS offers a Git-based approach that gives you the best of both worlds: the simplicity of a CMS and the power of version control.~~

| What |      |      |      |      |      |
| ---- | ---- | ---- | ---- | ---- | ---- |
|      | What |      |      |      |      |
|      |      | What |      |      |      |
|      |      |      | What |      |      |
|      |      |      |      | What |      |
|      |      |      |      |      | What |

## What is TinaCMS - get ya cock out?

```mermaid
%% This won't render without implementing a rendering engine (e.g. mermaid on npm)
flowchart TD
    id1(this is an example flow diagram)
    --> id2(modify me to see changes!)
    id2
    --> id3(Click the top button to preview the changes)
    --> id4(Learn about mermaid diagrams - mermaid.js.org)
```

TinaCMS is an open-source content management system that stores your content as Markdown files in your Git repository. This means:

* **Version control**: All your content changes are tracked in Git
* **Developer-friendly**: Content lives alongside your code
* **Visual editing**: Non-technical users can edit content with a user-friendly interface

## Setting Up TinaCMS

Getting started with TinaCMS is straightforward. First, install the dependencies:

```bash
npm install tinacms @tinacms/cli
```

Then create a `tina/config.ts` file to define your content schema. This is where you specify what fields your content has and how they should be edited.

## Content Collections

TinaCMS uses the concept of "collections" to organize your content. For a portfolio, you might have:

* **Blog posts**: Articles and tutorials
* **Projects**: Portfolio items showcasing your work
* **Pages**: Static pages like About or Contact

Each collection has its own schema that defines the fields and their types.

## The Benefits

Using TinaCMS for your portfolio has several advantages:

1. **Local development**: Edit content locally with the Tina local server
2. **Cloud option**: Deploy to Tina Cloud for a hosted editing experience
3. **Markdown-based**: Content is stored as portable Markdown files
4. **Type safety**: Generated TypeScript types for your content

## Deployment

When you're ready to deploy, TinaCMS integrates seamlessly with platforms like Vercel, Netlify, and traditional hosting. Your content is just Markdown files, so any static site generator can use it.

## Conclusion

TinaCMS strikes a great balance between developer experience and content management flexibility. If you're building a portfolio or blog, it's definitely worth considering.

Happy building!
