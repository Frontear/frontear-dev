import { defineCollection } from "astro/content/config";
import { file, glob } from "astro/loaders";
import { z } from "astro/zod";

const contributions = defineCollection({
  loader: file("content/data/contributions.json"),
  schema: z.object({
    id: z.number(),
    owner: z.string(),
    repo: z.string(),
    number: z.number(),
    description: z.string(),
  }),
});

const links = defineCollection({
  loader: file("content/data/profile.json", {
    parser: (text) => JSON.parse(text).links,
  }),

  schema: z.object({
    id: z.number(),
    label: z.string(),
    href: z.url(),
  })
});

const posts = defineCollection({
  loader: glob({ pattern: "**/*.md", base: "content/posts" }),
  schema: z.object({
    title: z.string(),
    description: z.string(),
    date: z.date(),
    tag: z.string(),
  }),
});

const projects = defineCollection({
  loader: file("content/data/projects.json"),
  schema: z.object({
    id: z.number(),
    name: z.string(),
    href: z.url(),
    description: z.string(),
    language: z.string(),
  }),
});

const status = defineCollection({
  loader: file("content/data/profile.json", {
    parser: (text) => JSON.parse(text).status,
  }),

  schema: z.object({
    id: z.number(),
    label: z.string(),
    primary: z.string(),
    detail: z.string(),
  }),
});

export const collections = {
  contributions,
  links,
  posts,
  projects,
  status,
};