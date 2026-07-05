<script lang="ts">
	import { invalidateAll } from '$app/navigation';
	import { authClient } from '$lib/auth-client';

	const session = authClient.useSession();

	let mode = $state<'signIn' | 'signUp'>('signIn');
	let name = $state('');
	let email = $state('');
	let password = $state('');
	let loading = $state(false);
	let errorMsg = $state('');

	async function handleSubmit() {
		errorMsg = '';
		loading = true;

		const { error } =
			mode === 'signUp'
				? await authClient.signUp.email({ email, password, name })
				: await authClient.signIn.email({ email, password });

		if (error) {
			errorMsg = error.message ?? 'Something went wrong';
		} else {
			name = '';
			email = '';
			password = '';
			await invalidateAll();
		}

		loading = false;
	}

	function toggleMode() {
		mode = mode === 'signIn' ? 'signUp' : 'signIn';
		errorMsg = '';
	}
</script>

<div class="mx-auto mt-16 max-w-sm space-y-6 p-4">
	{#if $session.isPending}
		<p class="text-sm text-gray-500">Loading session…</p>
	{:else if $session.data}
		<div class="space-y-4 rounded-lg border p-6">
			<p class="text-lg font-medium">
				Welcome, {$session.data.user.name}
			</p>
			<p class="text-sm text-gray-500">{$session.data.user.email}</p>
			<button
				class="w-full rounded-md bg-gray-900 py-2 text-white hover:bg-gray-700"
				onclick={async () => {
					await authClient.signOut();
				}}
			>
				Sign Out
			</button>
		</div>
	{:else}
		<form
			class="space-y-4 rounded-lg border p-6"
			onsubmit={(e) => {
				e.preventDefault();
				handleSubmit();
			}}
		>
			<h1 class="text-lg font-medium">
				{mode === 'signIn' ? 'Sign In' : 'Sign Up'}
			</h1>

			{#if mode === 'signUp'}
				<input
					class="w-full rounded-md border px-3 py-2"
					type="text"
					placeholder="Name"
					bind:value={name}
					required
				/>
			{/if}

			<input
				class="w-full rounded-md border px-3 py-2"
				type="email"
				placeholder="Email"
				bind:value={email}
				required
			/>

			<input
				class="w-full rounded-md border px-3 py-2"
				type="password"
				placeholder="Password"
				bind:value={password}
				required
			/>

			{#if errorMsg}
				<p class="text-sm text-red-600">{errorMsg}</p>
			{/if}

			<button
				type="submit"
				class="w-full rounded-md bg-gray-900 py-2 text-white hover:bg-gray-700 disabled:opacity-50"
				disabled={loading}
			>
				{loading ? 'Please wait…' : mode === 'signIn' ? 'Sign In' : 'Sign Up'}
			</button>

			<button type="button" class="w-full text-sm text-gray-500 underline" onclick={toggleMode}>
				{mode === 'signIn' ? "Don't have an account? Sign up" : 'Already have an account? Sign in'}
			</button>
		</form>
	{/if}

	<details class="text-xs text-gray-400">
		<summary>Raw session</summary>
		<pre class="mt-2 overflow-auto">{JSON.stringify($session, undefined, 2)}</pre>
	</details>
</div>
