<script lang="ts">
	import { Sparkles, BookOpen, Code, Rocket, Settings } from 'lucide-svelte';
</script>

<svelte:head>
	<title>Documentation - HealthConnector.ai</title>
	<meta name="description" content="Get started with HealthConnector.ai. Integration guides, API reference, and more." />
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

	<!-- Documentation -->
	<section class="section-padding">
		<div class="container mx-auto">
			<div class="mb-12">
				<h1 class="mb-4 text-4xl font-bold text-gray-900 dark:text-white">Documentation</h1>
				<p class="text-xl text-gray-600 dark:text-gray-300">
					Everything you need to integrate HealthConnector.ai with your Epic environment
				</p>
			</div>

			<div class="grid gap-8 md:grid-cols-2 lg:grid-cols-3">
				<!-- Getting Started -->
				<a href="/docs/getting-started" class="healthcare-card group hover:border-blue-500">
					<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-blue-100 transition-colors group-hover:bg-blue-600 dark:bg-blue-900">
						<Rocket class="h-6 w-6 text-blue-600 transition-colors group-hover:text-white dark:text-blue-400" />
					</div>
					<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Getting Started</h3>
					<p class="text-gray-600 dark:text-gray-300">
						Quick start guide to set up your first integration
					</p>
				</a>

				<!-- Epic Integration -->
				<a href="/docs/epic-integration" class="healthcare-card group hover:border-blue-500">
					<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-teal-100 transition-colors group-hover:bg-teal-600 dark:bg-teal-900">
						<Settings class="h-6 w-6 text-teal-600 transition-colors group-hover:text-white dark:text-teal-400" />
					</div>
					<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Epic Integration</h3>
					<p class="text-gray-600 dark:text-gray-300">
						Step-by-step Epic FHIR configuration and testing
					</p>
				</a>

				<!-- API Reference -->
				<a href="/docs/api-reference" class="healthcare-card group hover:border-blue-500">
					<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-purple-100 transition-colors group-hover:bg-purple-600 dark:bg-purple-900">
						<Code class="h-6 w-6 text-purple-600 transition-colors group-hover:text-white dark:text-purple-400" />
					</div>
					<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">API Reference</h3>
					<p class="text-gray-600 dark:text-gray-300">
						Complete API documentation and examples
					</p>
				</a>

				<!-- Guides -->
				<a href="/docs/guides" class="healthcare-card group hover:border-blue-500">
					<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-orange-100 transition-colors group-hover:bg-orange-600 dark:bg-orange-900">
						<BookOpen class="h-6 w-6 text-orange-600 transition-colors group-hover:text-white dark:text-orange-400" />
					</div>
					<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Guides</h3>
					<p class="text-gray-600 dark:text-gray-300">
						In-depth guides for advanced configurations
					</p>
				</a>
			</div>

			<!-- Quick Links -->
			<div class="mt-16">
				<h2 class="mb-6 text-2xl font-bold text-gray-900 dark:text-white">Popular Topics</h2>
				<div class="grid gap-4 md:grid-cols-2">
					<a href="/docs/epic-credentials" class="rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
						<h3 class="font-semibold text-gray-900 dark:text-white">Setting Up Epic Credentials</h3>
						<p class="text-sm text-gray-600 dark:text-gray-400">Learn how to obtain and configure your Epic FHIR credentials</p>
					</a>
					<a href="/docs/testing" class="rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
						<h3 class="font-semibold text-gray-900 dark:text-white">Testing in Sandbox</h3>
						<p class="text-sm text-gray-600 dark:text-gray-400">Test your integration safely before going live</p>
					</a>
					<a href="/docs/troubleshooting" class="rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
						<h3 class="font-semibold text-gray-900 dark:text-white">Troubleshooting</h3>
						<p class="text-sm text-gray-600 dark:text-gray-400">Common issues and how to resolve them</p>
					</a>
					<a href="/docs/security" class="rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
						<h3 class="font-semibold text-gray-900 dark:text-white">Security & Compliance</h3>
						<p class="text-sm text-gray-600 dark:text-gray-400">HIPAA compliance, encryption, and best practices</p>
					</a>
				</div>
			</div>
		</div>
	</section>
</div>

