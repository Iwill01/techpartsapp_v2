import { defineConfig } from "drizzle-kit";

if (!process.env.DATABASE_URL) {
  throw new Error("DATABASE_URL environment variable is required. Please set it in your .env file");
}

// Support both PostgreSQL and MySQL based on DATABASE_URL
const databaseUrl = process.env.DATABASE_URL;
const isMySQL = databaseUrl.startsWith('mysql');
const isPostgreSQL = databaseUrl.startsWith('postgresql') || databaseUrl.startsWith('postgres');

if (!isMySQL && !isPostgreSQL) {
  throw new Error("DATABASE_URL must start with 'mysql://' or 'postgresql://' or 'postgres://'");
}

export default defineConfig({
  out: "./migrations",
  schema: "./shared/schema.ts",
  dialect: isMySQL ? "mysql" : "postgresql",
  dbCredentials: {
    url: process.env.DATABASE_URL,
  },
});
