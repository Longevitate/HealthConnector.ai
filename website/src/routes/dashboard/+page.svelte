<script lang="ts">
	import { TrendingUp, Users, Calendar, Activity, ArrowRight, CheckCircle2, XCircle } from 'lucide-svelte';

	// Mock data - TODO: fetch from API
	const stats = {
		apiCalls: { value: 3247, change: '+12%', trend: 'up' },
		providers: { value: 156, change: '+3', trend: 'up' },
		appointments: { value: 89, change: '+24%', trend: 'up' },
		conversion: { value: '42%', change: '+8%', trend: 'up' }
	};

	const epicStatus = {
		connected: true,
		environment: 'production',
		lastSync: '2 hours ago'
	};

	const recentActivity = [
		{ action: 'Provider searched: "Cardiologist Seattle"', time: '5 min ago' },
		{ action: 'Appointment booked with Dr. Sarah Chen', time: '12 min ago' },
		{ action: 'API key created: pk_live_...xyz', time: '1 hour ago' },
		{ action: 'Epic credentials updated', time: '3 hours ago' }
	];
</script>

<svelte:head>
	<title>Dashboard - HealthConnector.ai</title>
</svelte:head>

<div class="space-y-8">
	<!-- Page Header -->
	<div>
		<h1 class="text-3xl font-bold text-gray-900 dark:text-white">Dashboard</h1>
		<p class="mt-2 text-gray-600 dark:text-gray-300">
			Welcome back! Here's what's happening with your provider search.
		</p>
	</div>

	<!-- Epic Status Banner -->
	<div class="healthcare-card {epicStatus.connected ? 'border-green-200 bg-green-50 dark:border-green-900 dark:bg-green-950' : 'border-orange-200 bg-orange-50 dark:border-orange-900 dark:bg-orange-950'}">
		<div class="flex items-center justify-between">
			<div class="flex items-center space-x-4">
				{#if epicStatus.connected}
					<CheckCircle2 class="h-8 w-8 text-green-600" />
					<div>
						<h3 class="font-semibold text-green-900 dark:text-green-100">Epic Connected</h3>
						<p class="text-sm text-green-700 dark:text-green-300">
							{epicStatus.environment} • Last sync: {epicStatus.lastSync}
						</p>
					</div>
				{:else}
					<XCircle class="h-8 w-8 text-orange-600" />
					<div>
						<h3 class="font-semibold text-orange-900 dark:text-orange-100">Epic Not Connected</h3>
						<p class="text-sm text-orange-700 dark:text-orange-300">
							Set up your Epic credentials to start syncing providers
						</p>
					</div>
				{/if}
			</div>
			<a href="/dashboard/epic" class="btn-primary group">
				{epicStatus.connected ? 'Manage' : 'Setup Now'}
				<ArrowRight class="ml-2 h-4 w-4 transition-transform group-hover:translate-x-1" />
			</a>
		</div>
	</div>

	<!-- Stats Grid -->
	<div class="grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
		<!-- API Calls -->
		<div class="healthcare-card">
			<div class="flex items-center justify-between">
				<div>
					<p class="text-sm font-medium text-gray-600 dark:text-gray-400">API Calls This Month</p>
					<p class="mt-2 text-3xl font-bold text-gray-900 dark:text-white">{stats.apiCalls.value.toLocaleString()}</p>
					<p class="mt-2 flex items-center text-sm text-green-600">
						<TrendingUp class="mr-1 h-4 w-4" />
						{stats.apiCalls.change} from last month
					</p>
				</div>
				<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-blue-100 dark:bg-blue-900">
					<Activity class="h-6 w-6 text-blue-600 dark:text-blue-400" />
				</div>
			</div>
		</div>

		<!-- Providers -->
		<div class="healthcare-card">
			<div class="flex items-center justify-between">
				<div>
					<p class="text-sm font-medium text-gray-600 dark:text-gray-400">Providers Searched</p>
					<p class="mt-2 text-3xl font-bold text-gray-900 dark:text-white">{stats.providers.value}</p>
					<p class="mt-2 flex items-center text-sm text-green-600">
						<TrendingUp class="mr-1 h-4 w-4" />
						{stats.providers.change} new this week
					</p>
				</div>
				<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-teal-100 dark:bg-teal-900">
					<Users class="h-6 w-6 text-teal-600 dark:text-teal-400" />
				</div>
			</div>
		</div>

		<!-- Appointments -->
		<div class="healthcare-card">
			<div class="flex items-center justify-between">
				<div>
					<p class="text-sm font-medium text-gray-600 dark:text-gray-400">Appointments Booked</p>
					<p class="mt-2 text-3xl font-bold text-gray-900 dark:text-white">{stats.appointments.value}</p>
					<p class="mt-2 flex items-center text-sm text-green-600">
						<TrendingUp class="mr-1 h-4 w-4" />
						{stats.appointments.change} from last month
					</p>
				</div>
				<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-purple-100 dark:bg-purple-900">
					<Calendar class="h-6 w-6 text-purple-600 dark:text-purple-400" />
				</div>
			</div>
		</div>

		<!-- Conversion Rate -->
		<div class="healthcare-card">
			<div class="flex items-center justify-between">
				<div>
					<p class="text-sm font-medium text-gray-600 dark:text-gray-400">Conversion Rate</p>
					<p class="mt-2 text-3xl font-bold text-gray-900 dark:text-white">{stats.conversion.value}</p>
					<p class="mt-2 flex items-center text-sm text-green-600">
						<TrendingUp class="mr-1 h-4 w-4" />
						{stats.conversion.change} from last month
					</p>
				</div>
				<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-green-100 dark:bg-green-900">
					<TrendingUp class="h-6 w-6 text-green-600 dark:text-green-400" />
				</div>
			</div>
		</div>
	</div>

	<!-- Quick Actions & Recent Activity -->
	<div class="grid gap-6 lg:grid-cols-2">
		<!-- Quick Actions -->
		<div class="healthcare-card">
			<h3 class="mb-4 text-lg font-semibold text-gray-900 dark:text-white">Quick Actions</h3>
			<div class="space-y-3">
				<a href="/dashboard/epic" class="flex items-center justify-between rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
					<span class="font-medium text-gray-900 dark:text-white">Configure Epic Credentials</span>
					<ArrowRight class="h-5 w-5 text-gray-400" />
				</a>
				<a href="/dashboard/api-keys" class="flex items-center justify-between rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
					<span class="font-medium text-gray-900 dark:text-white">Generate API Key</span>
					<ArrowRight class="h-5 w-5 text-gray-400" />
				</a>
				<a href="/docs" class="flex items-center justify-between rounded-lg border border-gray-200 p-4 transition-colors hover:border-blue-500 dark:border-gray-800">
					<span class="font-medium text-gray-900 dark:text-white">View Documentation</span>
					<ArrowRight class="h-5 w-5 text-gray-400" />
				</a>
			</div>
		</div>

		<!-- Recent Activity -->
		<div class="healthcare-card">
			<h3 class="mb-4 text-lg font-semibold text-gray-900 dark:text-white">Recent Activity</h3>
			<div class="space-y-4">
				{#each recentActivity as activity}
					<div class="flex items-start space-x-3">
						<div class="mt-1 h-2 w-2 flex-shrink-0 rounded-full bg-blue-600"></div>
						<div class="flex-1">
							<p class="text-sm text-gray-900 dark:text-white">{activity.action}</p>
							<p class="text-xs text-gray-500 dark:text-gray-400">{activity.time}</p>
						</div>
					</div>
				{/each}
			</div>
		</div>
	</div>
</div>

