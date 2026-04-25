# CS Events @ Cornell

The hub for Cornell CS — where clubs post opportunities and students discover what's happening.

## The Problem

Cornell has an incredible CS club ecosystem — DTI, AppDev, URMC, Armada, WICC, and more — but there's no single place where any of it lives. Events are scattered across Instagram, Luma, GroupMe, email threads, and flyers in Duffield. If you're not already in the right circles, you miss out. CS Events @ Cornell fixes that.

## What It Does

- **Members** browse upcoming CS and tech club events, filter by category, RSVP, follow clubs, and track what they're attending
- **Club admins** post events, manage their club page, and monitor turnout from a dedicated dashboard
- Everything in one place — no more hunting across five platforms

## Built With

- SwiftUI (iOS 26, Swift 6)
- `@Observable` for state management
- Flask + SQLite REST API (backend)
- JWT authentication

## Running the Backend

```bash
cd backend
pip install -r requirements.txt
python app.py
```

API runs on `http://localhost:3000`.

## Project Structure

```
CSEventsCornell/
├── CSEventsCornell/
│   ├── Models/          # Event, Club, User
│   ├── ViewModels/      # AuthViewModel, EventsViewModel
│   └── Views/
│       ├── Auth/        # Sign in, sign up
│       ├── Club/        # Club dashboard, post event, profile
│       ├── Member/      # Event feed, detail, profile, following
│       └── Shared/      # Fonts, cards, category pills
└── backend/
    ├── app.py           # Flask routes
    ├── models.py        # SQLAlchemy models
    └── requirements.txt
```
