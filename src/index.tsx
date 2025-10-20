import { openapiPlugin } from '@/http/plugins/openapi';
import { auth } from '@/lib/auth';
import { cors } from "@elysiajs/cors";
import { staticPlugin } from "@elysiajs/static";
import { Elysia } from 'elysia';

new Elysia()
  .use(cors({
    origin: "http://localhost:8080",
    methods: ["GET", "POST", "PUT", "DELETE"],
    credentials: true,
    allowedHeaders: ["Content-Type", "Authorization"],
  }))
  .use(openapiPlugin)
  .use(staticPlugin({
    assets: "src/assets",
    prefix: "/assets",
  }))
  .mount(auth.handler)
  .get('/health', () => ({ ok: true }))
  .listen(Number(process.env.BAS_PORT))

console.info(`Auth up on :${process.env.BAS_PORT}`);