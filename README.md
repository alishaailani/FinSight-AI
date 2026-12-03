# FinSight AI — Advanced AI Stock Trading & Historical Simulation Platform

A complete college-project-ready paper-trading platform built with React + FastAPI + SQLite/SQLAlchemy.

## Included
- JWT registration/login
- ₹10,00,000 virtual starting capital
- Stock explorer and market dashboard
- Candlestick-style OHLC visualization
- Technical indicators: SMA20, SMA50, EMA12, EMA26, MACD, RSI, volatility
- AI prediction engine
- Random Forest + Gradient Boosting + optional XGBoost comparison
- Optional LSTM adapter (uses PyTorch when installed; otherwise the app still works)
- Explainable AI feature-impact panel
- BUY/SELL paper trading
- Wallet and holdings checks
- Portfolio P/L
- Transaction history
- Watchlist
- Price alerts (simulated/local)
- Historical backtesting simulator
- Performance metrics: return, win rate, drawdown, volatility, Sharpe-like ratio
- Learn section
- Admin/ML diagnostics endpoint
- Swagger API docs
- Postman-friendly REST APIs
- No real-money trading

## Demo account
Email: demo@example.com
Password: Demo@123

## Windows setup
1. Install Python 3.11+ and Node.js 20+.
2. Open this folder in VS Code.
3. Backend:
   ```bat
   cd backend
   py -3.11 -m venv .venv
   .venv\Scripts\activate
   pip install -r requirements.txt
   python seed.py
   uvicorn app.main:app --reload
   ```
4. Frontend in a second terminal:
   ```bat
   cd frontend
   npm install
   npm run dev
   ```
5. Open http://localhost:5173

Backend docs: http://127.0.0.1:8000/docs

## Live market data
Live mode is enabled by default in `backend/.env.example`. The market service fetches up to two years of NSE daily OHLCV history from Yahoo Finance, caches each symbol for 60 seconds, and refreshes stored market history used by charts, portfolio valuation, predictions and backtests. If the provider is unavailable, the app falls back to seeded demo prices and labels them as demo data.

For a Zerodha Kite Connect account, add `KITE_API_KEY` and the current `KITE_ACCESS_TOKEN` to `backend/.env`. Kite supplies the current quote; Yahoo Finance supplies historical candles. Kite access tokens expire and must be refreshed using the account's normal Kite login flow. No broker credentials are needed to use the Yahoo Finance live feed.

The dashboard status indicator shows whether the most recent provider check returned live data or demo data. Yahoo Finance data can be delayed and is not exchange-certified.

## Optional advanced ML
The app's core prediction engine works with scikit-learn alone. If you install `xgboost`, it is automatically used for the XGBoost model. Install `prophet` to add Prophet to the Prediction Accuracy Lab scorecard; install PyTorch to enable the optional LSTM prediction adapter. The UI and APIs remain usable when optional ML libraries are unavailable.

PostgreSQL is supported by setting `DATABASE_URL` to a SQLAlchemy URL such as `postgresql+psycopg://user:password@localhost:5432/finsight`. SQLite remains the zero-configuration default.

## Architecture
React/Vite frontend → FastAPI REST API → SQLAlchemy database → market service → ML service → paper trading engine → backtesting engine.

## Added analysis labs
- **AI Risk Radar** calculates holding concentration, annualized historical volatility and weighted portfolio drawdown.
- **Prediction Accuracy Lab** uses a chronological 80/20 holdout and displays predicted-versus-actual prices with MAE, RMSE and R² scorecards for the available tree models. SHAP is used for feature attribution when installed; a built-in feature-importance fallback remains available.
- **Strategy Battle Arena** compares the indicator strategy, SMA trend rule and buy-and-hold over the same price window and initial capital.

## Reopen the project on Windows
From the project folder, run `SETUP_WINDOWS.bat` once after downloading the project or when Python dependencies change. Then use two terminals:

```bat
START_BACKEND.bat
```

```bat
START_FRONTEND.bat
```

Open `http://localhost:5173`. The demo login is `demo@example.com` / `Demo@123`. API documentation is at `http://127.0.0.1:8000/docs`.

## Safety
This is an educational paper-trading simulator. Predictions and signals are model outputs, not financial advice, and the app does not place real trades.
