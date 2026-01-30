<script lang="ts">
	import { Check, X, ArrowRight, Sparkles } from 'lucide-svelte';
</script>

<svelte:head>
	<title>Pricing - HealthConnector.ai</title>
	<meta
		name="description"
		content="Simple, transparent pricing for healthcare organizations. Start free, scale as you grow."
	/>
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

	<!-- Pricing Section -->
	<section class="section-padding">
		<div class="container mx-auto">
			<div class="mb-16 text-center">
				<h1 class="mb-4 text-4xl font-bold text-gray-900 dark:text-white sm:text-5xl">
					Simple, Transparent Pricing
				</h1>
				<p class="mx-auto max-w-2xl text-lg text-gray-600 dark:text-gray-300">
					Choose the plan that fits your organization. All plans include Epic FHIR integration and HIPAA compliance.
				</p>
			</div>

			<div class="grid gap-8 lg:grid-cols-4">
				<!-- Free Tier -->
				<div class="healthcare-card">
					<div class="mb-4">
						<h3 class="text-2xl font-bold text-gray-900 dark:text-white">Free Trial</h3>
						<div class="mt-4 flex items-baseline">
							<span class="text-4xl font-bold text-gray-900 dark:text-white">$0</span>
							<span class="ml-2 text-gray-600 dark:text-gray-400">/month</span>
						</div>
						<p class="mt-2 text-sm text-gray-600 dark:text-gray-400">14-day trial, no credit card</p>
					</div>
					<ul class="mb-8 space-y-3">
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">1,000 API calls/month</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Sandbox testing</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Basic analytics</span>
						</li>
						<li class="flex items-start space-x-2">
							<X class="mt-0.5 h-5 w-5 flex-shrink-0 text-gray-400" />
							<span class="text-sm text-gray-500 dark:text-gray-500">Production Epic access</span>
						</li>
					</ul>
					<a href="/auth/signup" class="btn-secondary w-full">Start Free Trial</a>
				</div>

				<!-- Starter Tier -->
				<div class="healthcare-card">
					<div class="mb-4">
						<h3 class="text-2xl font-bold text-gray-900 dark:text-white">Starter</h3>
						<div class="mt-4 flex items-baseline">
							<span class="text-4xl font-bold text-gray-900 dark:text-white">$49</span>
							<span class="ml-2 text-gray-600 dark:text-gray-400">/month</span>
						</div>
						<p class="mt-2 text-sm text-gray-600 dark:text-gray-400">For small practices</p>
					</div>
					<ul class="mb-8 space-y-3">
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">10,000 API calls/month</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Production Epic access</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Advanced analytics</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Email support</span>
						</li>
					</ul>
					<a href="/auth/signup?plan=starter" class="btn-secondary w-full">Get Started</a>
				</div>

				<!-- Professional Tier -->
				<div class="relative overflow-hidden rounded-xl border-2 border-blue-500 bg-white p-6 shadow-lg dark:bg-gray-900">
					<div class="absolute right-4 top-4 rounded-full bg-blue-600 px-3 py-1 text-xs font-semibold text-white">
						Popular
					</div>
					<div class="mb-4">
						<h3 class="text-2xl font-bold text-gray-900 dark:text-white">Professional</h3>
						<div class="mt-4 flex items-baseline">
							<span class="text-4xl font-bold text-gray-900 dark:text-white">$149</span>
							<span class="ml-2 text-gray-600 dark:text-gray-400">/month</span>
						</div>
						<p class="mt-2 text-sm text-gray-600 dark:text-gray-400">For growing organizations</p>
					</div>
					<ul class="mb-8 space-y-3">
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">50,000 API calls/month</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Production Epic access</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Priority support</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Custom branding</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Team collaboration</span>
						</li>
					</ul>
					<a href="/auth/signup?plan=professional" class="btn-primary w-full">Get Started</a>
				</div>

				<!-- Enterprise Tier -->
				<div class="healthcare-card">
					<div class="mb-4">
						<h3 class="text-2xl font-bold text-gray-900 dark:text-white">Enterprise</h3>
						<div class="mt-4 flex items-baseline">
							<span class="text-4xl font-bold text-gray-900 dark:text-white">Custom</span>
						</div>
						<p class="mt-2 text-sm text-gray-600 dark:text-gray-400">For health systems</p>
					</div>
					<ul class="mb-8 space-y-3">
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Unlimited API calls</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Dedicated support</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">SLA guarantees</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">Custom integrations</span>
						</li>
						<li class="flex items-start space-x-2">
							<Check class="mt-0.5 h-5 w-5 flex-shrink-0 text-green-500" />
							<span class="text-sm text-gray-700 dark:text-gray-300">On-premise deployment</span>
						</li>
					</ul>
					<a href="/contact" class="btn-secondary w-full">Contact Sales</a>
				</div>
			</div>
		</div>
	</section>
</div>

