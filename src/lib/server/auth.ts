import { betterAuth } from 'better-auth';
import { BETTERAUTH_SECRET } from '$app/env/private';
import { surrealAdapter } from '@vxlx/surrealdb-better-auth';
import { surql } from 'surrealdb';
import { db } from './db';

export const auth = betterAuth({
	baseURL: 'http://localhost:5173',
	secret: BETTERAUTH_SECRET,
	database: surrealAdapter(db, {
		recordIdFormat: 'native',
		defineAccess: () => surql`
      DEFINE ACCESS OVERWRITE user_access ON DATABASE
        TYPE RECORD
        WITH JWT URL "http://127.0.0.1:5173/api/auth/.well-known/jwks.json";
    `
	}),
	advanced: { database: { generateId: false } },
	emailAndPassword: { enabled: true }
});
