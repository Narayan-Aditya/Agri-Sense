import { createServer } from 'http';
import { app } from './app';
import { env } from './config/environment';

const port = env.PORT;

const server = createServer(app);

server.listen(port, () => {
  console.log(`[Agri Sense] Server listening on http://localhost:${port}`);
});

// Graceful shutdown
const shutdown = (signal: string) => {
  console.log(`[Agri Sense] Received ${signal}. Shutting down...`);
  server.close(() => {
    console.log('[Agri Sense] HTTP server closed.');
    process.exit(0);
  });
  // Force exit after timeout
  setTimeout(() => process.exit(1), 10000);
};

['SIGINT', 'SIGTERM'].forEach((sig) => {
  process.on(sig as NodeJS.Signals, () => shutdown(sig));
});
