from app import db
from datetime import datetime

rsvps = db.Table("rsvps",
    db.Column("user_id", db.Integer, db.ForeignKey("user.id")),
    db.Column("event_id", db.Integer, db.ForeignKey("event.id")),
)

follows = db.Table("follows",
    db.Column("user_id", db.Integer, db.ForeignKey("user.id")),
    db.Column("club_id", db.Integer, db.ForeignKey("club.id")),
)


class User(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(200), nullable=False)
    role = db.Column(db.String(10), default="member")  # "member" or "club"
    major = db.Column(db.String(100), default="")
    year = db.Column(db.String(20), default="Freshman")
    club_id = db.Column(db.Integer, db.ForeignKey("club.id"), nullable=True)

    rsvped_events = db.relationship("Event", secondary=rsvps, backref="attendees")
    followed_clubs = db.relationship("Club", secondary=follows, backref="followers")

    def to_dict(self):
        return {
            "id": self.id,
            "name": self.name,
            "email": self.email,
            "role": self.role,
            "major": self.major,
            "year": self.year,
            "club_id": self.club_id,
            "rsvped_event_ids": [e.id for e in self.rsvped_events],
            "followed_club_ids": [c.id for c in self.followed_clubs],
        }


class Club(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), unique=True, nullable=False)
    description = db.Column(db.Text, default="")
    accent_hex = db.Column(db.String(10), default="B31B1B")
    tags = db.Column(db.String(200), default="")  # comma-separated
    member_count = db.Column(db.Integer, default=0)

    events = db.relationship("Event", backref="club", lazy=True)

    def to_dict(self):
        return {
            "id": self.id,
            "name": self.name,
            "description": self.description,
            "accent_hex": self.accent_hex,
            "tags": self.tags.split(",") if self.tags else [],
            "member_count": self.member_count,
        }


class Event(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    club_id = db.Column(db.Integer, db.ForeignKey("club.id"), nullable=False)
    club_name = db.Column(db.String(100), nullable=False)
    title = db.Column(db.String(200), nullable=False)
    description = db.Column(db.Text, default="")
    start_date = db.Column(db.DateTime, nullable=False)
    end_date = db.Column(db.DateTime, nullable=True)
    location = db.Column(db.String(200), nullable=False)
    category = db.Column(db.String(50), nullable=False)
    accent_hex = db.Column(db.String(10), default="B31B1B")
    created_at = db.Column(db.DateTime, default=datetime.utcnow)

    def to_dict(self):
        return {
            "id": self.id,
            "club_id": self.club_id,
            "club_name": self.club_name,
            "title": self.title,
            "description": self.description,
            "start_date": self.start_date.isoformat(),
            "end_date": self.end_date.isoformat() if self.end_date else None,
            "location": self.location,
            "category": self.category,
            "accent_hex": self.accent_hex,
            "attendee_count": len(self.attendees),
        }
