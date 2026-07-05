import {
	SURREALDB_NAMESPACE,
	SURREALDB_DATABASE,
	SURREALDB_USERNAME,
	SURREALDB_PASSWORD,
	SURREALDB_ENDPOINT
} from '$app/env/private';

import { Surreal } from 'surrealdb';

export const db = new Surreal();

// Open a connection and authenticate
await db.connect(SURREALDB_ENDPOINT, {
	namespace: SURREALDB_NAMESPACE,
	database: SURREALDB_DATABASE,
	authentication: {
		username: SURREALDB_USERNAME,
		password: SURREALDB_PASSWORD
	}
});

// export { db };
