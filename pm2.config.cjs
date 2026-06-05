// PM2 ecosystem config for DriveSuite on the laptop (control plane).
// Usage:
//   pm2 start pm2.config.cjs
//   pm2 save
//   pm2 startup   (follow the printed sudo command for auto-start on boot)

const AGENT_DIR = "/home/sarvesh-karandikar/Development/drivesuite-agent";
const LOG_DIR = "/home/sarvesh-karandikar/Development/drivesuite-infra/logs";

module.exports = {
  apps: [
    {
      name: "drivesuite-agent",
      script: "python",
      args: "-m bot.main",
      cwd: AGENT_DIR,
      interpreter: "none",
      restart_delay: 5000,
      max_restarts: 20,
      watch: false,
      log_date_format: "YYYY-MM-DD HH:mm:ss",
      error_file: `${LOG_DIR}/agent-error.log`,
      out_file: `${LOG_DIR}/agent-out.log`,
      merge_logs: true,
      env: {
        MCP_SERVERS_CONFIG: "/home/sarvesh-karandikar/Development/drivesuite-infra/mcp-servers.json",
      },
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
