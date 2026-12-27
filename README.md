# Tic-Tac-Toe

A Tic-Tac-Toe game built with the MERN stack (MongoDB, Express, React, Node.js) and Vite.

> **Status:** in development. The features below are planned.

## Features
- Two players on one device
- Play against the computer (easy and unbeatable)
- Online multiplayer with room codes
- User accounts, match history and leaderboard

## Tech stack
| Layer | Tools |
|---|---|
| Frontend | React, Vite, React Router, Axios |
| Backend | Node.js, Express |
| Database | MongoDB, Mongoose |
| Real time | Socket.IO |
| Auth | JWT, bcryptjs |

## Folder structure
```
tic-tac-toe/
├── client/
│   ├── src/
│   │   ├── api/          # Axios setup
│   │   ├── components/   # Board, Square, Scoreboard, Navbar
│   │   ├── context/      # AuthContext
│   │   ├── hooks/        # useGame
│   │   ├── pages/        # Home, Game, OnlineRoom, Login, Register, Leaderboard
│   │   ├── utils/        # gameLogic, minimax
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── index.html
│   └── vite.config.js
├── server/
│   ├── src/
│   │   ├── config/       # db.js
│   │   ├── controllers/  # auth, game
│   │   ├── middleware/   # JWT check
│   │   ├── models/       # User, Game
│   │   ├── routes/       # auth, game
│   │   ├── sockets/      # gameSocket.js
│   │   ├── utils/        # gameLogic.js
│   │   ├── app.js
│   │   └── server.js
│   └── .env.example
├── .gitignore
└── README.md
```

## Getting started
You need Node.js 22.12 or newer and MongoDB (local or Atlas).

```bash
git clone https://github.com/Priyanshu23146/tic-tac-toe.git
cd tic-tac-toe
```

First-time project setup (only if `client/` and `server/` don't exist yet):
```bash
bash setup.sh
```

After cloning an already set-up project, run `npm install` inside both `client/` and `server/`.

Copy `server/.env.example` to `server/.env` and fill in `MONGO_URI` and `JWT_SECRET`.

Once the server code is written (Phase 3), run these in two terminals:
```bash
cd server && npm run dev   # http://localhost:5000
cd client && npm run dev   # http://localhost:5173
```

## Planned API
| Method | Endpoint | Purpose | Login needed |
|---|---|---|---|
| POST | `/api/auth/register` | Create account | No |
| POST | `/api/auth/login` | Get token | No |
| GET | `/api/games/history` | Your matches | Yes |
| GET | `/api/games/leaderboard` | Top players | No |

Socket events: `room:create`, `room:join`, `game:move`, `game:state`, `game:over`.

## Roadmap

### Phase 1: Core game (React only)
- [ ] Run the setup script
- [ ] Build `Board` and `Square`
- [ ] Turns, win and draw detection in `gameLogic.js`
- [ ] Restart button and scoreboard

**Done when:** two people can finish a match on one screen.

### Phase 2: Computer opponent
- [ ] Easy mode (random moves)
- [ ] Unbeatable mode (minimax)
- [ ] Mode selection on the home page

**Done when:** you can't beat hard mode.

### Phase 3: Backend
- [ ] Express server and MongoDB connection
- [ ] `User` and `Game` models
- [ ] Register and login with JWT

**Done when:** you can create an account and log in from the app.

### Phase 4: Online multiplayer
- [ ] Create and join rooms
- [ ] Sync moves with Socket.IO
- [ ] Server validates every move and turn
- [ ] Handle disconnects and rematches

**Done when:** two devices can play each other.

### Phase 5: History and leaderboard
- [ ] Save online results on the server
- [ ] Match history and leaderboard pages

**Done when:** results remain after a refresh.

### Phase 6: Polish and deploy
- [ ] Responsive design
- [ ] Tests for game logic
- [ ] Deploy frontend (e.g. Vercel), backend (e.g. Render), database (Atlas)