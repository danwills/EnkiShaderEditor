import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';
import { faqLoader } from './loaders/faq.ts';

const icon = z.enum([
	'zap',
	'palette',
	'wallpaper',
	'camera',
	'layers',
	'code',
	'hand',
	'volume-2',
	'clock',
	'cpu',
	'settings',
	'download',
	'play',
	'chevron-down',
	'chevron-left',
	'chevron-right',
	'x',
	'copy',
	'external-link',
	'book-open',
	'file-code',
	'terminal',
	'keyboard',
	'alert-triangle',
	'library',
	'image',
	'sliders-horizontal',
	'sparkles',
]);

const walkthroughs = defineCollection({
	loader: glob({
		base: './src/content/walkthroughs',
		pattern: '**/*.md',
	}),
	schema: z.object({
		group: z.enum(['basics', 'input', 'camera', 'backbuffer', 'advanced']),
		order: z.number().int().positive(),
		name: z.string(),
		desc: z.string(),
		video: z.string().optional(),
		poster: z.string().optional(),
		links: z.array(z.object({
			label: z.string(),
			href: z.string().url(),
		})).default([]),
		code: z.string(),
	}),
});

const faq = defineCollection({
	loader: faqLoader(),
	schema: z.object({
		order: z.number().int().positive(),
		question: z.string(),
		questionHtml: z.string(),
	}),
});

const features = defineCollection({
	loader: glob({
		base: './src/content/features',
		pattern: '**/*.json',
	}),
	schema: z.object({
		order: z.number().int().positive(),
		icon,
		title: z.string(),
		desc: z.string(),
	}),
});

const showcase = defineCollection({
	loader: glob({
		base: './src/content/showcase',
		pattern: '**/*.json',
	}),
	schema: z.object({
		order: z.number().int().positive(),
		name: z.string(),
		desc: z.string(),
		tags: z.array(z.string()).default([]),
		poster: z.string(),
		video: z.string().optional(),
		position: z.string().optional(),
		// a landscape version for the first, two-column card
		widePoster: z.string().optional(),
		wideVideo: z.string().optional(),
		hero: z.boolean().default(true),
	}),
});

export const collections = {
	walkthroughs,
	faq,
	features,
	showcase,
};
