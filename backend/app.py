from flask import Flask, request, jsonify
from flask_sqlalchemy import SQLAlchemy
from flask_jwt_extended import JWTManager, create_access_token, jwt_required, get_jwt_identity
import bcrypt

app = Flask(__name__)
app.config["SQLALCHEMY_DATABASE_URI"] = "sqlite:///csevents.db"
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False
app.config["JWT_SECRET_KEY"] = "csevents_secret"

db = SQLAlchemy(app)
jwt = JWTManager(app)

from models import User, Club, Event


# ── Auth ──────────────────────────────────────────────────────────────────────

@app.route("/api/auth/signup", methods=["POST"])
def signup():
    data = request.json
    if User.query.filter_by(email=data["email"]).first():
        return jsonify({"error": "Email already registered"}), 400

    hashed = bcrypt.hashpw(data["password"].encode(), bcrypt.gensalt()).decode()
    user = User(
        name=data["name"],
        email=data["email"],
        password_hash=hashed,
        role=data.get("role", "member"),
        major=data.get("major", ""),
        year=data.get("year", "Freshman"),
        club_id=data.get("club_id"),
    )
    db.session.add(user)
    db.session.commit()
    token = create_access_token(identity={"id": user.id, "role": user.role})
    return jsonify({"token": token, "user": user.to_dict()}), 201


@app.route("/api/auth/signin", methods=["POST"])
def signin():
    data = request.json
    user = User.query.filter_by(email=data["email"]).first()
    if not user or not bcrypt.checkpw(data["password"].encode(), user.password_hash.encode()):
        return jsonify({"error": "Invalid credentials"}), 401

    token = create_access_token(identity={"id": user.id, "role": user.role})
    return jsonify({"token": token, "user": user.to_dict()})


# ── Events ────────────────────────────────────────────────────────────────────

@app.route("/api/events", methods=["GET"])
def get_events():
    category = request.args.get("category")
    query = Event.query
    if category and category != "All":
        query = query.filter_by(category=category)
    events = query.order_by(Event.start_date.asc()).all()
    return jsonify([e.to_dict() for e in events])


@app.route("/api/events/<int:event_id>", methods=["GET"])
def get_event(event_id):
    event = Event.query.get_or_404(event_id)
    return jsonify(event.to_dict())


@app.route("/api/events", methods=["POST"])
@jwt_required()
def create_event():
    identity = get_jwt_identity()
    if identity["role"] != "club":
        return jsonify({"error": "Club accounts only"}), 403

    data = request.json
    club = Club.query.get_or_404(data["club_id"])
    event = Event(
        club_id=club.id,
        club_name=club.name,
        title=data["title"],
        description=data.get("description", ""),
        start_date=data["start_date"],
        end_date=data.get("end_date"),
        location=data["location"],
        category=data["category"],
        accent_hex=club.accent_hex,
    )
    db.session.add(event)
    db.session.commit()
    return jsonify(event.to_dict()), 201


@app.route("/api/events/<int:event_id>/rsvp", methods=["POST"])
@jwt_required()
def toggle_rsvp(event_id):
    identity = get_jwt_identity()
    user = User.query.get_or_404(identity["id"])
    event = Event.query.get_or_404(event_id)

    if event in user.rsvped_events:
        user.rsvped_events.remove(event)
        rsvped = False
    else:
        user.rsvped_events.append(event)
        rsvped = True

    db.session.commit()
    return jsonify({"rsvped": rsvped, "attendee_count": len(event.attendees)})


# ── Clubs ─────────────────────────────────────────────────────────────────────

@app.route("/api/clubs", methods=["GET"])
def get_clubs():
    clubs = Club.query.all()
    return jsonify([c.to_dict() for c in clubs])


@app.route("/api/clubs/<int:club_id>", methods=["GET"])
def get_club(club_id):
    club = Club.query.get_or_404(club_id)
    events = Event.query.filter_by(club_id=club_id).order_by(Event.start_date).all()
    data = club.to_dict()
    data["events"] = [e.to_dict() for e in events]
    return jsonify(data)


@app.route("/api/clubs/<int:club_id>", methods=["PATCH"])
@jwt_required()
def update_club(club_id):
    identity = get_jwt_identity()
    if identity["role"] != "club":
        return jsonify({"error": "Club accounts only"}), 403

    club = Club.query.get_or_404(club_id)
    data = request.json
    if "description" in data:
        club.description = data["description"]
    db.session.commit()
    return jsonify(club.to_dict())


@app.route("/api/clubs/<int:club_id>/follow", methods=["POST"])
@jwt_required()
def toggle_follow(club_id):
    identity = get_jwt_identity()
    user = User.query.get_or_404(identity["id"])
    club = Club.query.get_or_404(club_id)

    if club in user.followed_clubs:
        user.followed_clubs.remove(club)
        following = False
    else:
        user.followed_clubs.append(club)
        following = True

    db.session.commit()
    return jsonify({"following": following})


# ── Users ─────────────────────────────────────────────────────────────────────

@app.route("/api/users/me", methods=["GET"])
@jwt_required()
def get_me():
    identity = get_jwt_identity()
    user = User.query.get_or_404(identity["id"])
    return jsonify(user.to_dict())


# ── Init ──────────────────────────────────────────────────────────────────────

if __name__ == "__main__":
    with app.app_context():
        db.create_all()
    app.run(debug=True, port=3000)
