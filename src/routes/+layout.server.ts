export async function load({ locals }) {
	return {
		user: locals.user || null,
		session: locals.session || null
	};
}
