<script lang="ts">
	import {
		Activity,
		ArrowRight,
		Brain,
		Calendar,
		CheckCircle2,
		Clock,
		Database,
		Lock,
		Search,
		Shield,
		Sparkles,
		TrendingUp,
		Users,
		Zap
	} from 'lucide-svelte';
</script>

<svelte:head>
	<title>HealthConnector.ai - AI-Powered Provider Search Through ChatGPT</title>
	<meta
		name="description"
		content="Help patients find healthcare providers through ChatGPT using Epic FHIR APIs. Fast setup, Epic-native, HIPAA-compliant."
	/>
</svelte:head>

<!-- Navigation Header -->
<header class="sticky top-0 z-50 border-b border-gray-200 bg-white/80 backdrop-blur-md dark:border-gray-800 dark:bg-gray-900/80">
	<nav class="container mx-auto flex items-center justify-between px-4 py-4 sm:px-6 lg:px-8">
		<div class="flex items-center space-x-8">
			<a href="/" class="flex items-center space-x-2">
				<div class="flex h-10 w-10 items-center justify-center rounded-lg bg-gradient-to-br from-blue-600 to-teal-500">
					<Sparkles class="h-6 w-6 text-white" />
				</div>
				<span class="text-xl font-bold text-gray-900 dark:text-white">HealthConnector.ai</span>
			</a>

			<!-- Desktop Navigation -->
			<div class="hidden space-x-6 md:flex">
				<a href="/pricing" class="text-sm font-medium text-gray-700 hover:text-blue-600 dark:text-gray-300">
					Pricing
				</a>
				<a href="/blog" class="text-sm font-medium text-gray-700 hover:text-blue-600 dark:text-gray-300">
					Blog
				</a>
				<a href="/docs" class="text-sm font-medium text-gray-700 hover:text-blue-600 dark:text-gray-300">
					Documentation
				</a>
				<a href="/about" class="text-sm font-medium text-gray-700 hover:text-blue-600 dark:text-gray-300">
					About
				</a>
			</div>
		</div>

		<div class="flex items-center space-x-4">
			<a
				href="/auth/login"
				class="text-sm font-medium text-gray-700 hover:text-blue-600 dark:text-gray-300"
			>
				Sign In
			</a>
			<a href="/auth/signup" class="btn-primary">
				Get Started Free
			</a>
		</div>
	</nav>
</header>

<!-- Hero Section -->
<section class="relative overflow-hidden">
	<!-- Background Gradient -->
	<div class="absolute inset-0 -z-10">
		<div class="absolute inset-0 bg-gradient-to-br from-blue-50 via-white to-teal-50 dark:from-gray-900 dark:via-gray-900 dark:to-gray-800"></div>
		<div class="absolute right-0 top-0 h-96 w-96 rounded-full bg-blue-300/20 blur-3xl"></div>
		<div class="absolute bottom-0 left-0 h-96 w-96 rounded-full bg-teal-300/20 blur-3xl"></div>
	</div>

	<div class="container mx-auto px-4 py-20 sm:px-6 lg:px-8 lg:py-32">
		<div class="grid gap-12 lg:grid-cols-2 lg:gap-16">
			<!-- Left Column: Text Content -->
			<div class="flex flex-col justify-center">
				<!-- Badge -->
				<div class="mb-6 inline-flex items-center space-x-2 self-start rounded-full border border-blue-200 bg-blue-50 px-4 py-1.5 dark:border-blue-900 dark:bg-blue-950">
					<Sparkles class="h-4 w-4 text-blue-600" />
					<span class="text-sm font-medium text-blue-700 dark:text-blue-300">
						Epic-Native FHIR Integration
					</span>
				</div>

				<!-- Headline -->
				<h1 class="mb-6 text-4xl font-bold tracking-tight text-gray-900 dark:text-white sm:text-5xl lg:text-6xl">
					Find Healthcare Providers Through
					<span class="gradient-text">ChatGPT</span>
				</h1>

				<!-- Subheadline -->
				<p class="mb-8 text-lg text-gray-600 dark:text-gray-300 sm:text-xl">
					Help patients discover the right doctor through natural conversation. No app download required.
					Epic-native. HIPAA-compliant. Live in weeks, not months.
				</p>

				<!-- Value Props -->
				<div class="mb-8 grid gap-3 sm:grid-cols-2">
					<div class="flex items-center space-x-2">
						<CheckCircle2 class="h-5 w-5 text-green-500" />
						<span class="text-sm text-gray-700 dark:text-gray-300">4-8 week implementation</span>
					</div>
					<div class="flex items-center space-x-2">
						<CheckCircle2 class="h-5 w-5 text-green-500" />
						<span class="text-sm text-gray-700 dark:text-gray-300">200M+ ChatGPT users</span>
					</div>
					<div class="flex items-center space-x-2">
						<CheckCircle2 class="h-5 w-5 text-green-500" />
						<span class="text-sm text-gray-700 dark:text-gray-300">Real-time Epic sync</span>
					</div>
					<div class="flex items-center space-x-2">
						<CheckCircle2 class="h-5 w-5 text-green-500" />
						<span class="text-sm text-gray-700 dark:text-gray-300">30-50% call reduction</span>
					</div>
				</div>

				<!-- CTA Buttons -->
				<div class="flex flex-col space-y-3 sm:flex-row sm:space-x-4 sm:space-y-0">
					<a href="/auth/signup" class="btn-primary group">
						Start Free Trial
						<ArrowRight class="ml-2 h-4 w-4 transition-transform group-hover:translate-x-1" />
					</a>
					<a href="/docs" class="btn-secondary">
						View Documentation
					</a>
				</div>

				<!-- Social Proof -->
				<div class="mt-10 flex items-center space-x-6 text-sm text-gray-600 dark:text-gray-400">
					<div class="flex items-center space-x-2">
						<Shield class="h-5 w-5 text-blue-600" />
						<span>HIPAA Compliant</span>
					</div>
					<div class="flex items-center space-x-2">
						<CheckCircle2 class="h-5 w-5 text-blue-600" />
						<span>Epic Certified</span>
					</div>
					<div class="flex items-center space-x-2">
						<Lock class="h-5 w-5 text-blue-600" />
						<span>SOC 2 Ready</span>
					</div>
				</div>
			</div>

			<!-- Right Column: Demo/Visual -->
			<div class="flex items-center justify-center">
				<div class="healthcare-card max-w-md">
					<div class="mb-4 flex items-center space-x-2">
						<div class="flex h-10 w-10 items-center justify-center rounded-lg bg-green-100 dark:bg-green-900">
							<Brain class="h-6 w-6 text-green-600 dark:text-green-400" />
						</div>
						<span class="font-semibold text-gray-900 dark:text-white">ChatGPT Conversation</span>
					</div>

					<div class="space-y-4">
						<!-- User Message -->
						<div class="rounded-lg bg-gray-100 p-4 dark:bg-gray-800">
							<p class="text-sm text-gray-700 dark:text-gray-300">
								"I need a cardiologist in Seattle who accepts Blue Cross and has appointments this week"
							</p>
						</div>

						<!-- AI Response -->
						<div class="rounded-lg bg-blue-50 p-4 dark:bg-blue-950">
							<p class="mb-3 text-sm text-gray-700 dark:text-gray-300">
								I found 3 cardiologists in Seattle accepting Blue Cross with availability this week:
							</p>
							<div class="space-y-2">
								<div class="rounded border border-blue-200 bg-white p-3 dark:border-blue-800 dark:bg-gray-900">
									<p class="font-medium text-gray-900 dark:text-white">Dr. Sarah Chen, MD</p>
									<p class="text-xs text-gray-600 dark:text-gray-400">UW Medical Center • Next: Thurs 2pm</p>
								</div>
								<div class="rounded border border-blue-200 bg-white p-3 dark:border-blue-800 dark:bg-gray-900">
									<p class="font-medium text-gray-900 dark:text-white">Dr. Michael Torres, MD</p>
									<p class="text-xs text-gray-600 dark:text-gray-400">Swedish Hospital • Next: Fri 10am</p>
								</div>
							</div>
						</div>

						<!-- Booking Confirmation -->
						<div class="flex items-center space-x-2 rounded-lg bg-green-50 p-3 dark:bg-green-950">
							<Calendar class="h-5 w-5 text-green-600" />
							<span class="text-sm font-medium text-green-700 dark:text-green-300">
								Appointment booked for Thursday at 2pm
							</span>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>

<!-- Features Section -->
<section class="section-padding bg-white dark:bg-gray-900">
	<div class="container mx-auto">
		<!-- Section Header -->
		<div class="mb-16 text-center">
			<h2 class="mb-4 text-3xl font-bold text-gray-900 dark:text-white sm:text-4xl">
				Built for Healthcare Systems
			</h2>
			<p class="mx-auto max-w-2xl text-lg text-gray-600 dark:text-gray-300">
				Everything you need to deliver modern, AI-powered provider search to your patients
			</p>
		</div>

		<!-- Features Grid -->
		<div class="grid gap-8 md:grid-cols-2 lg:grid-cols-3">
			<!-- Feature 1: AI-Powered Search -->
			<div class="healthcare-card group">
				<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-blue-100 transition-colors group-hover:bg-blue-600 dark:bg-blue-900">
					<Brain class="h-6 w-6 text-blue-600 transition-colors group-hover:text-white dark:text-blue-400" />
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">
					Natural Language Search
				</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Patients describe symptoms and preferences in plain English. AI matches them with the right specialist automatically.
				</p>
			</div>

			<!-- Feature 2: Real-Time Appointments -->
			<div class="healthcare-card group">
				<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-teal-100 transition-colors group-hover:bg-teal-600 dark:bg-teal-900">
					<Calendar class="h-6 w-6 text-teal-600 transition-colors group-hover:text-white dark:text-teal-400" />
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">
					Instant Booking
				</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Show real-time availability from Epic. Book appointments directly with no phone calls required.
				</p>
			</div>

			<!-- Feature 3: Insurance Verification -->
			<div class="healthcare-card group">
				<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-green-100 transition-colors group-hover:bg-green-600 dark:bg-green-900">
					<Shield class="h-6 w-6 text-green-600 transition-colors group-hover:text-white dark:text-green-400" />
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">
					Network Verification
				</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Filter by insurance network before showing results. Prevent surprise out-of-network bills.
				</p>
			</div>

			<!-- Feature 4: Epic Native -->
			<div class="healthcare-card group">
				<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-purple-100 transition-colors group-hover:bg-purple-600 dark:bg-purple-900">
					<Database class="h-6 w-6 text-purple-600 transition-colors group-hover:text-white dark:text-purple-400" />
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">
					Epic FHIR Integration
				</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Uses official Epic APIs. Automatic nightly sync of providers, specialties, and locations. Always accurate.
				</p>
			</div>

			<!-- Feature 5: Analytics -->
			<div class="healthcare-card group">
				<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-orange-100 transition-colors group-hover:bg-orange-600 dark:bg-orange-900">
					<TrendingUp class="h-6 w-6 text-orange-600 transition-colors group-hover:text-white dark:text-orange-400" />
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">
					Usage Analytics
				</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Track search patterns, appointment conversions, and provider popularity. Identify service gaps.
				</p>
			</div>

			<!-- Feature 6: Fast Implementation -->
			<div class="healthcare-card group">
				<div class="mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-pink-100 transition-colors group-hover:bg-pink-600 dark:bg-pink-900">
					<Zap class="h-6 w-6 text-pink-600 transition-colors group-hover:text-white dark:text-pink-400" />
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">
					4-8 Week Go-Live
				</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Not 18 months. Set up Epic credentials, test in sandbox, launch to production. That's it.
				</p>
			</div>
		</div>
	</div>
</section>

<!-- Stats Section -->
<section class="section-padding gradient-healthcare">
	<div class="container mx-auto">
		<div class="grid gap-8 md:grid-cols-3">
			<div class="text-center text-white">
				<div class="mb-2 text-5xl font-bold">30-50%</div>
				<div class="text-blue-100">Reduction in call center volume</div>
			</div>
			<div class="text-center text-white">
				<div class="mb-2 text-5xl font-bold">200M+</div>
				<div class="text-blue-100">Weekly ChatGPT users</div>
			</div>
			<div class="text-center text-white">
				<div class="mb-2 text-5xl font-bold">35-50%</div>
				<div class="text-blue-100">Search-to-appointment conversion</div>
			</div>
		</div>
	</div>
</section>

<!-- How It Works Section -->
<section class="section-padding bg-gray-50 dark:bg-gray-950">
	<div class="container mx-auto">
		<div class="mb-16 text-center">
			<h2 class="mb-4 text-3xl font-bold text-gray-900 dark:text-white sm:text-4xl">
				How It Works
			</h2>
			<p class="mx-auto max-w-2xl text-lg text-gray-600 dark:text-gray-300">
				Get up and running in four simple steps
			</p>
		</div>

		<div class="grid gap-8 md:grid-cols-2 lg:grid-cols-4">
			<!-- Step 1 -->
			<div class="relative">
				<div class="mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-blue-600 text-2xl font-bold text-white">
					1
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Sign Up</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Create your account and choose a subscription tier. Start with a free trial.
				</p>
			</div>

			<!-- Step 2 -->
			<div class="relative">
				<div class="mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-blue-600 text-2xl font-bold text-white">
					2
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Connect Epic</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Enter your Epic FHIR credentials. Test in sandbox, then go live in production.
				</p>
			</div>

			<!-- Step 3 -->
			<div class="relative">
				<div class="mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-blue-600 text-2xl font-bold text-white">
					3
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Data Sync</h3>
				<p class="text-gray-600 dark:text-gray-300">
					We automatically import your providers, specialties, locations, and availability.
				</p>
			</div>

			<!-- Step 4 -->
			<div class="relative">
				<div class="mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-blue-600 text-2xl font-bold text-white">
					4
				</div>
				<h3 class="mb-2 text-xl font-semibold text-gray-900 dark:text-white">Go Live</h3>
				<p class="text-gray-600 dark:text-gray-300">
					Patients can now find and book with your providers through ChatGPT. Monitor analytics.
				</p>
			</div>
		</div>
	</div>
</section>

<!-- CTA Section -->
<section class="section-padding bg-white dark:bg-gray-900">
	<div class="container mx-auto">
		<div class="rounded-2xl bg-gradient-to-br from-blue-600 to-teal-500 px-8 py-16 text-center text-white sm:px-16">
			<h2 class="mb-4 text-3xl font-bold sm:text-4xl">
				Ready to Transform Provider Search?
			</h2>
			<p class="mx-auto mb-8 max-w-2xl text-lg text-blue-50">
				Join forward-thinking healthcare systems using AI to improve patient access and reduce operational costs.
			</p>
			<div class="flex flex-col justify-center space-y-3 sm:flex-row sm:space-x-4 sm:space-y-0">
				<a
					href="/auth/signup"
					class="inline-flex items-center justify-center rounded-lg bg-white px-8 py-4 text-base font-semibold text-blue-600 transition-colors hover:bg-gray-100"
				>
					Start Free Trial
					<ArrowRight class="ml-2 h-5 w-5" />
				</a>
				<a
					href="/pricing"
					class="inline-flex items-center justify-center rounded-lg border-2 border-white px-8 py-4 text-base font-semibold text-white transition-colors hover:bg-white/10"
				>
					View Pricing
				</a>
			</div>
		</div>
	</div>
</section>

<!-- Footer -->
<footer class="border-t border-gray-200 bg-gray-50 dark:border-gray-800 dark:bg-gray-950">
	<div class="container mx-auto px-4 py-12 sm:px-6 lg:px-8">
		<div class="grid gap-8 md:grid-cols-4">
			<!-- Company -->
			<div>
				<div class="mb-4 flex items-center space-x-2">
					<div class="flex h-8 w-8 items-center justify-center rounded-lg bg-gradient-to-br from-blue-600 to-teal-500">
						<Sparkles class="h-5 w-5 text-white" />
					</div>
					<span class="font-bold text-gray-900 dark:text-white">HealthConnector</span>
				</div>
				<p class="text-sm text-gray-600 dark:text-gray-400">
					AI-powered provider search for healthcare systems.
				</p>
			</div>

			<!-- Product -->
			<div>
				<h4 class="mb-4 font-semibold text-gray-900 dark:text-white">Product</h4>
				<ul class="space-y-2 text-sm text-gray-600 dark:text-gray-400">
					<li><a href="/pricing" class="hover:text-blue-600">Pricing</a></li>
					<li><a href="/docs" class="hover:text-blue-600">Documentation</a></li>
					<li><a href="/blog" class="hover:text-blue-600">Blog</a></li>
					<li><a href="#" class="hover:text-blue-600">API Reference</a></li>
				</ul>
			</div>

			<!-- Company -->
			<div>
				<h4 class="mb-4 font-semibold text-gray-900 dark:text-white">Company</h4>
				<ul class="space-y-2 text-sm text-gray-600 dark:text-gray-400">
					<li><a href="/about" class="hover:text-blue-600">About</a></li>
					<li><a href="#" class="hover:text-blue-600">Careers</a></li>
					<li><a href="#" class="hover:text-blue-600">Contact</a></li>
					<li><a href="#" class="hover:text-blue-600">Partners</a></li>
				</ul>
			</div>

			<!-- Legal -->
			<div>
				<h4 class="mb-4 font-semibold text-gray-900 dark:text-white">Legal</h4>
				<ul class="space-y-2 text-sm text-gray-600 dark:text-gray-400">
					<li><a href="#" class="hover:text-blue-600">Privacy Policy</a></li>
					<li><a href="#" class="hover:text-blue-600">Terms of Service</a></li>
					<li><a href="#" class="hover:text-blue-600">HIPAA Compliance</a></li>
					<li><a href="#" class="hover:text-blue-600">Security</a></li>
				</ul>
			</div>
		</div>

		<div class="mt-12 border-t border-gray-200 pt-8 dark:border-gray-800">
			<p class="text-center text-sm text-gray-600 dark:text-gray-400">
				© 2026 HealthConnector.ai. All rights reserved.
			</p>
		</div>
	</div>
</footer>

