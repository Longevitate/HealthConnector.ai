<script lang="ts">
	import { Sparkles, Calendar, Clock } from 'lucide-svelte';

	// TODO: Fetch from Strapi API
	const posts = [
		{
			title: 'Introducing HealthConnector.ai: AI-Powered Provider Search',
			excerpt: 'Learn how we\'re revolutionizing healthcare provider discovery through ChatGPT and Epic FHIR APIs.',
			slug: 'introducing-healthconnector',
			publishedAt: '2026-01-15',
			readTime: '5 min',
			category: 'Product Updates'
		},
		{
			title: 'Understanding Epic FHIR APIs for Provider Search',
			excerpt: 'A technical deep-dive into Epic\'s FHIR resources and how to leverage them for provider discovery.',
			slug: 'epic-fhir-guide',
			publishedAt: '2026-01-10',
			readTime: '8 min',
			category: 'Technical'
		}
	];
</script>

<svelte:head>
	<title>Blog - HealthConnector.ai</title>
	<meta name="description" content="Insights about healthcare technology, Epic FHIR, AI, and provider search." />
</svelte:head>

<div class="min-h-screen bg-gray-50 dark:bg-gray-950">
	<!-- Header -->
	<header class="sticky top-0 z-50 border-b border-gray-200 bg-white/80 backdrop-blur-md dark:border-gray-800 dark:bg-gray-900/80">
		<nav class="container mx-auto flex items-center justify-between px-4 py-4 sm:px-6 lg:px-8">
			<a href="/" class="flex items-center space-x-2">
				<div class="flex h-10 w-10 items-center justify-center rounded-lg bg-gradient-to-br from-blue-600 to-teal-500">
					<Sparkles class="h-6 w-6 text-white" />
				</div>
				<span class="text-xl font-bold text-gray-900 dark:text-white">HealthConnector.ai</span>
			</a>
			<div class="flex items-center space-x-4">
				<a href="/auth/login" class="text-sm font-medium text-gray-700 hover:text-blue-600 dark:text-gray-300">
					Sign In
				</a>
				<a href="/auth/signup" class="btn-primary">Get Started Free</a>
			</div>
		</nav>
	</header>

	<!-- Blog -->
	<section class="section-padding">
		<div class="container mx-auto">
			<div class="mb-12">
				<h1 class="mb-4 text-4xl font-bold text-gray-900 dark:text-white">Blog</h1>
				<p class="text-xl text-gray-600 dark:text-gray-300">
					Insights about healthcare technology, Epic FHIR, and AI-powered provider search
				</p>
			</div>

			<div class="grid gap-8 md:grid-cols-2 lg:grid-cols-3">
				{#each posts as post}
					<a href="/blog/{post.slug}" class="healthcare-card group hover:border-blue-500">
						<div class="mb-4">
							<span class="inline-block rounded-full bg-blue-100 px-3 py-1 text-xs font-semibold text-blue-800 dark:bg-blue-900 dark:text-blue-300">
								{post.category}
							</span>
						</div>
						<h2 class="mb-2 text-xl font-bold text-gray-900 transition-colors group-hover:text-blue-600 dark:text-white">
							{post.title}
						</h2>
						<p class="mb-4 text-gray-600 dark:text-gray-300">
							{post.excerpt}
						</p>
						<div class="flex items-center space-x-4 text-sm text-gray-500 dark:text-gray-400">
							<div class="flex items-center space-x-1">
								<Calendar class="h-4 w-4" />
								<span>{new Date(post.publishedAt).toLocaleDateString()}</span>
							</div>
							<div class="flex items-center space-x-1">
								<Clock class="h-4 w-4" />
								<span>{post.readTime}</span>
							</div>
						</div>
					</a>
				{/each}
			</div>
		</div>
	</section>
</div>

