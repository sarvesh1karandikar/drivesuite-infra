// PM2 ecosystem config for DriveSuite on the laptop (control plane).
// Usage:
//   pm2 start pm2.config.cjs
//   pm2 save
//   pm2 startup   (follow the printed sudo command for auto-start on boot)

const BRIDGE_DIR = "/home/sarvesh-karandikar/Development/DriveSuite/bridge";

module.exports = {
  apps: [
    {
      name: "drivesuite-telegram",
      script: `${BRIDGE_DIR}/server.js`,
      cwd: BRIDGE_DIR,
      interpreter: "node",
      restart_delay: 5000,
      max_restarts: 20,
      watch: false,
      log_date_format: "YYYY-MM-DD HH:mm:ss",
      error_file: `${BRIDGE_DIR}/../logs/bridge-error.log`,
      out_file: `${BRIDGE_DIR}/../logs/bridge-out.log`,
      merge_logs: true,
    },
    // Optional: run Ollama on laptop as fallback (primary Ollama is on desktop)
    // {
    //   name: "ollama-fallback",
    //   script: "ollama",
    //   args: "serve",
    //   interpreter: "none",
    //   autorestart: true,
    //   watch: false,
    // },
  ],
};
