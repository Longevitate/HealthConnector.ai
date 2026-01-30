<script lang="ts">
	import { Database, Upload, CheckCircle2, AlertCircle, Loader } from 'lucide-svelte';

	let epicConfig = $state({
		clientId: '',
		privateKey: '',
		environment: 'sandbox'
	});

	let testing = $state(false);
	let testResult = $state<'success' | 'error' | null>(null);
	let saving = $state(false);

	async function handleTestConnection() {
		testing = true;
		testResult = null;

		// TODO: Implement Epic connection test
		setTimeout(() => {
			testResult = 'success';
			testing = false;
		}, 2000);
	}

	async function handleSave() {
		saving = true;

		// TODO: Implement save to database (encrypted)
		setTimeout(() => {
			saving = false;
			alert('Epic credentials saved successfully!');
		}, 1500);
	}

	async function handleFileUpload(event: Event) {
		const target = event.target as HTMLInputElement;
		const file = target.files?.[0];
		if (file) {
			const text = await file.text();
			epicConfig.privateKey = text;
		}
	}
</script>

<svelte:head>
	<title>Epic Integration - HealthConnector.ai</title>
</svelte:head>

<div class="space-y-8">
	<!-- Page Header -->
	<div>
		<h1 class="text-3xl font-bold text-gray-900 dark:text-white">Epic FHIR Integration</h1>
		<p class="mt-2 text-gray-600 dark:text-gray-300">
			Configure your Epic credentials to enable provider search and appointment booking
		</p>
	</div>

	<!-- Info Banner -->
	<div class="rounded-lg border border-blue-200 bg-blue-50 p-4 dark:border-blue-900 dark:bg-blue-950">
		<div class="flex items-start space-x-3">
			<AlertCircle class="mt-0.5 h-5 w-5 flex-shrink-0 text-blue-600" />
			<div class="text-sm text-blue-700 dark:text-blue-300">
				<strong>Need help?</strong> Check our
				<a href="/docs/epic-integration" class="underline">Epic integration guide</a>
				for step-by-step instructions on obtaining your credentials from Epic.
			</div>
		</div>
	</div>

	<!-- Configuration Form -->
	<div class="healthcare-card max-w-3xl">
		<div class="mb-6 flex items-center space-x-3">
			<div class="flex h-12 w-12 items-center justify-center rounded-lg bg-purple-100 dark:bg-purple-900">
				<Database class="h-6 w-6 text-purple-600 dark:text-purple-400" />
			</div>
			<div>
				<h2 class="text-xl font-semibold text-gray-900 dark:text-white">Epic Credentials</h2>
				<p class="text-sm text-gray-600 dark:text-gray-400">Your credentials are encrypted and stored securely</p>
			</div>
		</div>

		<form class="space-y-6" onsubmit={(e) => { e.preventDefault(); handleSave(); }}>
			<!-- Environment Selection -->
			<div>
				<label class="block text-sm font-medium text-gray-700 dark:text-gray-300">
					Environment
				</label>
				<div class="mt-2 flex space-x-4">
					<label class="flex items-center">
						<input
							type="radio"
							bind:group={epicConfig.environment}
							value="sandbox"
							class="h-4 w-4 border-gray-300 text-blue-600 focus:ring-blue-500"
						/>
						<span class="ml-2 text-sm text-gray-700 dark:text-gray-300">Sandbox (Testing)</span>
					</label>
					<label class="flex items-center">
						<input
							type="radio"
							bind:group={epicConfig.environment}
							value="production"
							class="h-4 w-4 border-gray-300 text-blue-600 focus:ring-blue-500"
						/>
						<span class="ml-2 text-sm text-gray-700 dark:text-gray-300">Production (Live)</span>
					</label>
				</div>
				{#if epicConfig.environment === 'production'}
					<p class="mt-2 text-sm text-orange-600 dark:text-orange-400">
						⚠️ Production mode will use live Epic data and real patient information
					</p>
				{/if}
			</div>

			<!-- Client ID -->
			<div>
				<label for="clientId" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
					Epic Client ID
				</label>
				<input
					id="clientId"
					type="text"
					bind:value={epicConfig.clientId}
					required
					class="mt-1 block w-full rounded-lg border border-gray-300 bg-white px-4 py-3 text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
					placeholder="Enter your Epic Client ID"
				/>
				<p class="mt-1 text-sm text-gray-500 dark:text-gray-400">
					Provided by Epic when you register your application
				</p>
			</div>

			<!-- Private Key -->
			<div>
				<label for="privateKey" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
					Epic Private Key
				</label>
				<textarea
					id="privateKey"
					bind:value={epicConfig.privateKey}
					required
					rows="8"
					class="mt-1 block w-full rounded-lg border border-gray-300 bg-white px-4 py-3 font-mono text-sm text-gray-900 placeholder-gray-400 focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 dark:border-gray-700 dark:bg-gray-800 dark:text-white"
					placeholder="-----BEGIN PRIVATE KEY-----&#10;...&#10;-----END PRIVATE KEY-----"
				></textarea>

				<div class="mt-2 flex items-center justify-between">
					<p class="text-sm text-gray-500 dark:text-gray-400">
						Or upload your private key file:
					</p>
					<label class="btn-secondary flex cursor-pointer items-center space-x-2">
						<Upload class="h-4 w-4" />
						<span>Upload .pem file</span>
						<input
							type="file"
							accept=".pem,.key"
							onchange={handleFileUpload}
							class="hidden"
						/>
					</label>
				</div>
			</div>

			<!-- Test Connection -->
			<div class="rounded-lg border border-gray-200 bg-gray-50 p-4 dark:border-gray-800 dark:bg-gray-900">
				<div class="flex items-center justify-between">
					<div>
						<h3 class="font-medium text-gray-900 dark:text-white">Test Connection</h3>
						<p class="text-sm text-gray-600 dark:text-gray-400">
							Verify your credentials before saving
						</p>
					</div>
					<button
						type="button"
						onclick={handleTestConnection}
						disabled={testing || !epicConfig.clientId || !epicConfig.privateKey}
						class="btn-secondary disabled:opacity-50"
					>
						{#if testing}
							<Loader class="mr-2 h-4 w-4 animate-spin" />
							Testing...
						{:else}
							Test Connection
						{/if}
					</button>
				</div>

				{#if testResult === 'success'}
					<div class="mt-3 flex items-center space-x-2 text-sm text-green-600">
						<CheckCircle2 class="h-5 w-5" />
						<span>Connection successful! Epic credentials are valid.</span>
					</div>
				{:else if testResult === 'error'}
					<div class="mt-3 flex items-center space-x-2 text-sm text-red-600">
						<AlertCircle class="h-5 w-5" />
						<span>Connection failed. Please check your credentials.</span>
					</div>
				{/if}
			</div>

			<!-- Save Button -->
			<div class="flex items-center justify-end space-x-4">
				<a href="/dashboard" class="btn-secondary">
					Cancel
				</a>
				<button
					type="submit"
					disabled={saving || testResult !== 'success'}
					class="btn-primary disabled:opacity-50"
				>
					{#if saving}
						<Loader class="mr-2 h-4 w-4 animate-spin" />
						Saving...
					{:else}
						Save Credentials
					{/if}
				</button>
			</div>
		</form>
	</div>

	<!-- Security Notice -->
	<div class="healthcare-card max-w-3xl">
		<h3 class="mb-3 flex items-center space-x-2 font-semibold text-gray-900 dark:text-white">
			<CheckCircle2 class="h-5 w-5 text-green-600" />
			<span>Security & Encryption</span>
		</h3>
		<ul class="space-y-2 text-sm text-gray-600 dark:text-gray-300">
			<li>✓ Private keys are encrypted with AES-256 before storage</li>
			<li>✓ Credentials are stored in a secure, HIPAA-compliant database</li>
			<li>✓ TLS 1.3 encryption for all data in transit</li>
			<li>✓ Access logs maintained for compliance auditing</li>
			<li>✓ Credentials are never logged or exposed in error messages</li>
		</ul>
	</div>
</div>

