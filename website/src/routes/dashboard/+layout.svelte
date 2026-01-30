<script lang="ts">
	import {
		LayoutDashboard,
		Settings,
		CreditCard,
		Key,
		Database,
		LogOut,
		Menu,
		X,
		Sparkles
	} from 'lucide-svelte';
	import { page } from '$app/stores';

	let { children } = $props();
	let mobileMenuOpen = $state(false);

	const navigation = [
		{ name: 'Dashboard', href: '/dashboard', icon: LayoutDashboard },
		{ name: 'Epic Integration', href: '/dashboard/epic', icon: Database },
		{ name: 'API Keys', href: '/dashboard/api-keys', icon: Key },
		{ name: 'Settings', href: '/dashboard/settings', icon: Settings },
		{ name: 'Billing', href: '/dashboard/billing', icon: CreditCard }
	];

	function isActive(href: string) {
		return $page.url.pathname === href;
	}
</script>

<div class="min-h-screen bg-gray-50 dark:bg-gray-950">
	<!-- Top Navigation -->
	<header class="sticky top-0 z-40 border-b border-gray-200 bg-white dark:border-gray-800 dark:bg-gray-900">
		<div class="flex h-16 items-center justify-between px-4 sm:px-6 lg:px-8">
			<div class="flex items-center space-x-4">
				<button
					class="lg:hidden"
					onclick={() => (mobileMenuOpen = !mobileMenuOpen)}
				>
					{#if mobileMenuOpen}
						<X class="h-6 w-6 text-gray-600 dark:text-gray-400" />
					{:else}
						<Menu class="h-6 w-6 text-gray-600 dark:text-gray-400" />
					{/if}
				</button>

				<a href="/" class="flex items-center space-x-2">
					<div class="flex h-10 w-10 items-center justify-center rounded-lg bg-gradient-to-br from-blue-600 to-teal-500">
						<Sparkles class="h-6 w-6 text-white" />
					</div>
					<span class="hidden text-xl font-bold text-gray-900 dark:text-white sm:inline">
						HealthConnector.ai
					</span>
				</a>
			</div>

			<div class="flex items-center space-x-4">
				<div class="text-right">
					<p class="text-sm font-medium text-gray-900 dark:text-white">Demo Healthcare</p>
					<p class="text-xs text-gray-500 dark:text-gray-400">Professional Plan</p>
				</div>
				<a href="/auth/login" class="btn-secondary flex items-center space-x-2">
					<LogOut class="h-4 w-4" />
					<span class="hidden sm:inline">Sign Out</span>
				</a>
			</div>
		</div>
	</header>

	<div class="flex">
		<!-- Sidebar (Desktop) -->
		<aside class="hidden w-64 border-r border-gray-200 bg-white dark:border-gray-800 dark:bg-gray-900 lg:block">
			<nav class="space-y-1 p-4">
				{#each navigation as item}
					<a
						href={item.href}
						class="flex items-center space-x-3 rounded-lg px-4 py-3 text-sm font-medium transition-colors {isActive(item.href)
							? 'bg-blue-50 text-blue-700 dark:bg-blue-950 dark:text-blue-300'
							: 'text-gray-700 hover:bg-gray-50 dark:text-gray-300 dark:hover:bg-gray-800'}"
					>
						<svelte:component this={item.icon} class="h-5 w-5" />
						<span>{item.name}</span>
					</a>
				{/each}
			</nav>
		</aside>

		<!-- Mobile Sidebar -->
		{#if mobileMenuOpen}
			<div class="fixed inset-0 z-30 bg-gray-900/50 lg:hidden" onclick={() => (mobileMenuOpen = false)}></div>
			<aside class="fixed left-0 top-16 z-40 h-[calc(100vh-4rem)] w-64 border-r border-gray-200 bg-white dark:border-gray-800 dark:bg-gray-900 lg:hidden">
				<nav class="space-y-1 p-4">
					{#each navigation as item}
						<a
							href={item.href}
							class="flex items-center space-x-3 rounded-lg px-4 py-3 text-sm font-medium transition-colors {isActive(item.href)
								? 'bg-blue-50 text-blue-700 dark:bg-blue-950 dark:text-blue-300'
								: 'text-gray-700 hover:bg-gray-50 dark:text-gray-300 dark:hover:bg-gray-800'}"
							onclick={() => (mobileMenuOpen = false)}
						>
							<svelte:component this={item.icon} class="h-5 w-5" />
							<span>{item.name}</span>
						</a>
					{/each}
				</nav>
			</aside>
		{/if}

		<!-- Main Content -->
		<main class="flex-1 p-4 sm:p-6 lg:p-8">
			{@render children()}
		</main>
	</div>
</div>

