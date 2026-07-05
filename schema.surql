OPTION IMPORT;
DEFINE TABLE OVERWRITE user SCHEMAFULL;
DEFINE FIELD OVERWRITE name ON TABLE user TYPE string;
DEFINE FIELD OVERWRITE email ON TABLE user TYPE string;
DEFINE INDEX OVERWRITE userEmail_idx ON TABLE user COLUMNS email UNIQUE;
DEFINE FIELD OVERWRITE emailVerified ON TABLE user TYPE bool;
DEFINE FIELD OVERWRITE image ON TABLE user TYPE option<string>;
DEFINE FIELD OVERWRITE createdAt ON TABLE user TYPE datetime;
DEFINE FIELD OVERWRITE updatedAt ON TABLE user TYPE datetime;

DEFINE TABLE OVERWRITE session SCHEMAFULL;
DEFINE FIELD OVERWRITE expiresAt ON TABLE session TYPE datetime;
DEFINE FIELD OVERWRITE token ON TABLE session TYPE string;
DEFINE INDEX OVERWRITE sessionToken_idx ON TABLE session COLUMNS token UNIQUE;
DEFINE FIELD OVERWRITE createdAt ON TABLE session TYPE datetime;
DEFINE FIELD OVERWRITE updatedAt ON TABLE session TYPE datetime;
DEFINE FIELD OVERWRITE ipAddress ON TABLE session TYPE option<string>;
DEFINE FIELD OVERWRITE userAgent ON TABLE session TYPE option<string>;
DEFINE FIELD OVERWRITE userId ON TABLE session TYPE record<user> REFERENCE ON DELETE CASCADE;
DEFINE INDEX OVERWRITE sessionUserId_idx ON TABLE session COLUMNS userId;

DEFINE TABLE OVERWRITE account SCHEMAFULL;
DEFINE FIELD OVERWRITE accountId ON TABLE account TYPE string;
DEFINE FIELD OVERWRITE providerId ON TABLE account TYPE string;
DEFINE FIELD OVERWRITE userId ON TABLE account TYPE record<user> REFERENCE ON DELETE CASCADE;
DEFINE INDEX OVERWRITE accountUserId_idx ON TABLE account COLUMNS userId;
DEFINE FIELD OVERWRITE accessToken ON TABLE account TYPE option<string>;
DEFINE FIELD OVERWRITE refreshToken ON TABLE account TYPE option<string>;
DEFINE FIELD OVERWRITE idToken ON TABLE account TYPE option<string>;
DEFINE FIELD OVERWRITE accessTokenExpiresAt ON TABLE account TYPE option<datetime>;
DEFINE FIELD OVERWRITE refreshTokenExpiresAt ON TABLE account TYPE option<datetime>;
DEFINE FIELD OVERWRITE scope ON TABLE account TYPE option<string>;
DEFINE FIELD OVERWRITE password ON TABLE account TYPE option<string>;
DEFINE FIELD OVERWRITE createdAt ON TABLE account TYPE datetime;
DEFINE FIELD OVERWRITE updatedAt ON TABLE account TYPE datetime;

DEFINE TABLE OVERWRITE verification SCHEMAFULL;
DEFINE FIELD OVERWRITE identifier ON TABLE verification TYPE string;
DEFINE INDEX OVERWRITE verificationIdentifier_idx ON TABLE verification COLUMNS identifier;
DEFINE FIELD OVERWRITE value ON TABLE verification TYPE string;
DEFINE FIELD OVERWRITE expiresAt ON TABLE verification TYPE datetime;
DEFINE FIELD OVERWRITE createdAt ON TABLE verification TYPE datetime;
DEFINE FIELD OVERWRITE updatedAt ON TABLE verification TYPE datetime;

DEFINE ACCESS OVERWRITE user_access ON DATABASE
        TYPE RECORD
        WITH JWT URL "http://127.0.0.1:5173/api/auth/.well-known/jwks.json";
