<script lang="ts">
	import './layout.css';
	// import favicon from '$lib/assets/favicon.svg';

	let { children, data } = $props();
	let user = $derived(data.user);
</script>

<!-- <svelte:head><link rel="icon" href={favicon} /></svelte:head> -->
{@render children()}
<hr />
<pre>
	{JSON.stringify(user, undefined, 2)}
</pre>
