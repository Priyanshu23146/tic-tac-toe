#!/usr/bin/env bash
# Run once from the repo root (Git Bash on Windows).
set -e
[ -e client ] || [ -e server ] && { echo "client/ or server/ already exists"; exit 1; }

npm create vite@latest client -- --template react --no-interactive
(cd client && npm install && npm install react-router-dom axios socket.io-client)

mkdir -p client/src/{api,components,context,hooks,pages,utils}
touch client/src/components/{Board,Square,Scoreboard,Navbar}.jsx
touch client/src/pages/{Home,Game,OnlineRoom,Login,Register,Leaderboard}.jsx
touch client/src/api/axios.js client/src/context/AuthContext.jsx
touch client/src/hooks/useGame.js client/src/utils/{gameLogic,minimax}.js

mkdir -p server/src/{config,controllers,middleware,models,routes,sockets,utils}
touch server/src/{app,server}.js server/src/config/db.js
touch server/src/controllers/{auth,game}Controller.js
touch server/src/middleware/auth.js
touch server/src/models/{User,Game}.js
touch server/src/routes/{auth,game}Routes.js
touch server/src/sockets/gameSocket.js server/src/utils/gameLogic.js
printf 'PORT=5000\nMONGO_URI=\nJWT_SECRET=\nCLIENT_URL=http://localhost:5173\n' > server/.env.example

(cd server && npm init -y && npm pkg set type=module scripts.dev="nodemon src/server.js" scripts.start="node src/server.js" \
  && npm install express mongoose cors dotenv bcryptjs jsonwebtoken socket.io && npm install -D nodemon)

printf 'node_modules/\ndist/\n.env\n' > .gitignore
rm -f index.html   # Vite uses client/index.html
echo "Done."