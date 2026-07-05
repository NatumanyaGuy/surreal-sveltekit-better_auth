# TEMPLATE - SURREALDB - BETTERAUTH - SVELTEKIT

Using - `@vxlx/surrealdb-better-auth` package - future - migrate to `@surrealdb/better-auth` official

### EXTRA CONFIG

-- Redefine userId on account as a record link instead of string
DEFINE FIELD OVERWRITE userId ON account TYPE record<user>;

-- Do the same for session, if it also stores userId as string
DEFINE FIELD OVERWRITE userId ON session TYPE record<user>;
