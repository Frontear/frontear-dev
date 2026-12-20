import { getCollection, type CollectionEntry } from "astro:content";

type Post = CollectionEntry<"posts">;

export function formatDate(date: Date) {
  return date.toISOString().slice(0, 10);
}

export async function getPosts() {
  return (await getCollection("posts"))
    .sort((a, b) => b.data.date.getTime() - a.data.date.getTime());
}

export function getReadingTime(post: Post) {
  const wpm = 200; // TODO: reasonable?
  const words = post.body?.trim().split(/\s+/).length ?? 0;

  return Math.ceil(words / wpm);
}