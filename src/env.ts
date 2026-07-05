import { defineEnvVars } from '@sveltejs/kit/hooks';

export const variables = defineEnvVars({
	SURREALDB_NAMESPACE: {
		public: false,
		static: true
	},
	SURREALDB_PASSWORD: {
		public: false,
		static: true
	},
	SURREALDB_USERNAME: {
		public: false,
		static: true
	},
	SURREALDB_DATABASE: {
		public: false,
		static: true
	},
	SURREALDB_ENDPOINT: {
		public: false,
		static: true
	},
	BETTERAUTH_SECRET: {
		public: false,
		static: true
	}
});
