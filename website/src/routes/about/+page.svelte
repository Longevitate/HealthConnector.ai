<script lang="ts">
	import { Sparkles, Target, Users, Lightbulb } from 'lucide-svelte';
</script>

<svelte:head>
	<title>About - HealthConnector.ai</title>
	<meta name="description" content="Learn about HealthConnector.ai and our mission to modernize healthcare provider discovery." />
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

	<!-- About Content -->
	<section class="section-padding">
		<div class="container mx-auto max-w-4xl">
			<h1 class="mb-6 text-4xl font-bold text-gray-900 dark:text-white sm:text-5xl">
				About HealthConnector.ai
			</h1>
			<p class="mb-12 text-xl text-gray-600 dark:text-gray-300">
				We're modernizing how patients discover and book with healthcare providers.
			</p>

			<div class="space-y-12">
				<!-- Mission -->
				<div class="healthcare-card">
					<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-blue-100 dark:bg-blue-900">
						<Target class="h-6 w-6 text-blue-600 dark:text-blue-400" />
					</div>
					<h2 class="mb-4 text-2xl font-bold text-gray-900 dark:text-white">Our Mission</h2>
					<p class="text-gray-600 dark:text-gray-300">
						Finding the right doctor shouldn't be frustrating. We believe patients should be able to describe their needs in natural language and instantly connect with the perfect provider - without downloading apps, filling out forms, or making phone calls.
					</p>
				</div>

				<!-- The Problem -->
				<div>
					<h2 class="mb-4 text-2xl font-bold text-gray-900 dark:text-white">The Problem We're Solving</h2>
					<p class="mb-4 text-gray-600 dark:text-gray-300">
						Traditional "find a doctor" tools are broken:
					</p>
					<ul class="space-y-2 text-gray-600 dark:text-gray-300">
						<li>• Patients navigate 10+ dropdown filters to find providers</li>
						<li>• Information is often outdated (providers no longer accepting patients)</li>
						<li>• No way to see real-time availability</li>
						<li>• Patients still have to call to book appointments</li>
						<li>• Call centers spend 40% of time on "help me find a doctor" requests</li>
					</ul>
				</div>

				<!-- The Solution -->
				<div class="healthcare-card gradient-healthcare p-8 text-white">
					<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-white/20">
						<Lightbulb class="h-6 w-6 text-white" />
					</div>
					<h2 class="mb-4 text-2xl font-bold">Our Solution</h2>
					<p class="text-blue-50">
						HealthConnector.ai brings provider search into ChatGPT - where patients already are. They describe their needs naturally ("I have knee pain and need a specialist this week"), and our AI matches them with in-network providers who have availability. Then they book instantly through Epic.
					</p>
				</div>

				<!-- Contact -->
				<div>
					<h2 class="mb-4 text-2xl font-bold text-gray-900 dark:text-white">Get in Touch</h2>
					<p class="mb-4 text-gray-600 dark:text-gray-300">
						Interested in bringing AI-powered provider search to your organization?
					</p>
					<a href="/contact" class="btn-primary">Contact Us</a>
				</div>
			</div>
		</div>
	</section>
</div>

