<script lang="ts">
	import { Sparkles, Mail, Lock, Building, User, AlertCircle, CheckCircle2 } from 'lucide-svelte';

	let formData = {
		organizationName: '',
		firstName: '',
		lastName: '',
		email: '',
		password: '',
		confirmPassword: ''
	};
	let error = '';
	let loading = false;

	async function handleSignup(event: Event) {
		event.preventDefault();
		loading = true;
		error = '';

		if (formData.password !== formData.confirmPassword) {
			error = 'Passwords do not match';
			loading = false;
			return;
		}

		// TODO: Implement Strapi registration
		try {
			const response = await fetch('/api/auth/signup', {
				method: 'POST',
				headers: { 'Content-Type': 'application/json' },
				body: JSON.stringify(formData)
			});

			if (response.ok) {
				window.location.href = '/dashboard';
			} else {
				error = 'Failed to create account';
			}
		} catch (err) {
			error = 'An error occurred. Please try again.';
		} finally {
			loading = false;
		}
	}
</script>

<svelte:head>
	<title>Sign Up - HealthConnector.ai</title>
</svelte:head>

<div class="min-h-screen bg-gray-50 dark:bg-gray-950">
	<div class="flex min-h-screen items-center justify-center px-4 py-12 sm:px-6 lg:px-8">
		<div class="w-full max-w-md">
			<!-- Logo -->
			<div class="mb-8 text-center">
				<a href="/" class="inline-flex items-center space-x-2">
					<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-gradient-to-br from-blue-600 to-teal-500">
						<Sparkles class="h-7 w-7 text-white" />
					</div>
					<span class="text-2xl font-bold text-gray-900 dark:text-white">HealthConnector.ai</span>
				</a>
				<h2 class="mt-6 text-3xl font-bold text-gray-900 dark:text-white">Start your free trial</h2>
				<p class="mt-2 text-gray-600 dark:text-gray-300">No credit card required • 14 days free</p>
			</div>

			<!-- Signup Form -->
			<div class="healthcare-card">
				{#if error}
					<div class="mb-4 flex items-center space-x-2 rounded-lg bg-red-50 p-3 text-red-800 dark:bg-red-950 dark:text-red-300">
						<AlertCircle class="h-5 w-5" />
						<span class="text-sm">{error}</span>
					</div>
				{/if}

				<form on:submit={handleSignup} class="space-y-4">
					<div>
						<label for="orgName" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
							Organization Name
						</label>
						<div class="relative mt-1">
							<div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
								<Building class="h-5 w-5 text-gray-400" />
							</div>
							<input
								id="orgName"
								type="text"
								bind:value={formData.organizationName}
								required
								class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="Acme Healthcare"
							/>
						</div>
					</div>

					<div class="grid grid-cols-2 gap-4">
						<div>
							<label for="firstName" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
								First Name
							</label>
							<div class="relative mt-1">
								<div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
									<User class="h-5 w-5 text-gray-400" />
								</div>
								<input
									id="firstName"
									type="text"
									bind:value={formData.firstName}
									required
									class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
									placeholder="John"
								/>
							</div>
						</div>

						<div>
							<label for="lastName" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
								Last Name
							</label>
							<input
								id="lastName"
								type="text"
								bind:value={formData.lastName}
								required
								class="mt-1 block w-full rounded-lg border border-gray-300 bg-white py-3 px-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="Doe"
							/>
						</div>
					</div>

					<div>
						<label for="email" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
							Email address
						</label>
						<div class="relative mt-1">
							<div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
								<Mail class="h-5 w-5 text-gray-400" />
							</div>
							<input
								id="email"
								type="email"
								bind:value={formData.email}
								required
								class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="john@acmehealthcare.com"
							/>
						</div>
					</div>

					<div>
						<label for="password" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
							Password
						</label>
						<div class="relative mt-1">
							<div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
								<Lock class="h-5 w-5 text-gray-400" />
							</div>
							<input
								id="password"
								type="password"
								bind:value={formData.password}
								required
								minlength="8"
								class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="••••••••"
							/>
						</div>
					</div>

					<div>
						<label for="confirmPassword" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
							Confirm Password
						</label>
						<div class="relative mt-1">
							<div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
								<Lock class="h-5 w-5 text-gray-400" />
							</div>
							<input
								id="confirmPassword"
								type="password"
								bind:value={formData.confirmPassword}
								required
								minlength="8"
								class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="••••••••"
							/>
						</div>
					</div>

					<div class="rounded-lg bg-blue-50 p-4 dark:bg-blue-950">
						<div class="flex items-start space-x-2">
							<CheckCircle2 class="mt-0.5 h-5 w-5 flex-shrink-0 text-blue-600" />
							<div class="text-sm text-blue-700 dark:text-blue-300">
								<strong>Free trial includes:</strong> 1,000 API calls, sandbox testing, and full dashboard access
							</div>
						</div>
					</div>

					<button
						type="submit"
						disabled={loading}
						class="btn-primary w-full disabled:opacity-50"
					>
						{loading ? 'Creating account...' : 'Create account'}
					</button>

					<p class="text-center text-xs text-gray-600 dark:text-gray-400">
						By signing up, you agree to our
						<a href="/legal/terms" class="text-blue-600 hover:underline">Terms of Service</a>
						and
						<a href="/legal/privacy" class="text-blue-600 hover:underline">Privacy Policy</a>
					</p>
				</form>
			</div>

			<!-- Sign in link -->
			<p class="mt-6 text-center text-sm text-gray-600 dark:text-gray-400">
				Already have an account?
				<a href="/auth/login" class="font-medium text-blue-600 hover:text-blue-700">
					Sign in
				</a>
			</p>
		</div>
	</div>
</div>

