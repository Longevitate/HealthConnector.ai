<script lang="ts">
	import { Sparkles, Mail, Lock, AlertCircle } from 'lucide-svelte';

	let email = '';
	let password = '';
	let error = '';
	let loading = false;

	async function handleLogin(event: Event) {
		event.preventDefault();
		loading = true;
		error = '';

		// TODO: Implement Strapi authentication
		try {
			const response = await fetch('/api/auth/login', {
				method: 'POST',
				headers: { 'Content-Type': 'application/json' },
				body: JSON.stringify({ email, password })
			});

			if (response.ok) {
				window.location.href = '/dashboard';
			} else {
				error = 'Invalid credentials';
			}
		} catch (err) {
			error = 'An error occurred. Please try again.';
		} finally {
			loading = false;
		}
	}
</script>

<svelte:head>
	<title>Sign In - HealthConnector.ai</title>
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
				<h2 class="mt-6 text-3xl font-bold text-gray-900 dark:text-white">Welcome back</h2>
				<p class="mt-2 text-gray-600 dark:text-gray-300">Sign in to your account</p>
			</div>

			<!-- Login Form -->
			<div class="healthcare-card">
				{#if error}
					<div class="mb-4 flex items-center space-x-2 rounded-lg bg-red-50 p-3 text-red-800 dark:bg-red-950 dark:text-red-300">
						<AlertCircle class="h-5 w-5" />
						<span class="text-sm">{error}</span>
					</div>
				{/if}

				<form on:submit={handleLogin} class="space-y-6">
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
								bind:value={email}
								required
								class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="you@example.com"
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
								bind:value={password}
								required
								class="block w-full rounded-lg border border-gray-300 bg-white py-3 pl-10 pr-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
								placeholder="••••••••"
							/>
						</div>
					</div>

					<div class="flex items-center justify-between">
						<div class="flex items-center">
							<input
								id="remember"
								type="checkbox"
								class="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
							/>
							<label for="remember" class="ml-2 block text-sm text-gray-700 dark:text-gray-300">
								Remember me
							</label>
						</div>
						<a href="/auth/forgot-password" class="text-sm font-medium text-blue-600 hover:text-blue-700">
							Forgot password?
						</a>
					</div>

					<button
						type="submit"
						disabled={loading}
						class="btn-primary w-full disabled:opacity-50"
					>
						{loading ? 'Signing in...' : 'Sign in'}
					</button>
				</form>
			</div>

			<!-- Sign up link -->
			<p class="mt-6 text-center text-sm text-gray-600 dark:text-gray-400">
				Don't have an account?
				<a href="/auth/signup" class="font-medium text-blue-600 hover:text-blue-700">
					Start free trial
				</a>
			</p>
		</div>
	</div>
</div>

