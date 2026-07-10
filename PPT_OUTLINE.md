# Smart Campus Complaint Management System — PPT Outline (8 slides)

1. **Problem Statement** — Complaint handling through paper/WhatsApp is slow, untracked, and lacks accountability.
2. **Proposed Solution** — A single local portal for students to raise issues and administrators to manage resolution.
3. **Student Features** — Registration/login, fixed categories, location and description capture, timestamped history/status tracking.
4. **Admin Features** — Separate secure role, all-complaint view, category/status filters, staff assignment, and lifecycle updates.
5. **Tech Stack** — Java 17, Swing, Maven, MySQL 8, JDBC, BCrypt password hashing.
6. **Database Design** — `users` (one) to `complaints` (many) via `complaints.user_id`; users hold identity/role, complaints hold category, description, location, status, assignee, and audit timestamps.
7. **Live Demo Flow** — Register student → submit Wi-Fi complaint → show submitted history → admin filters it → assigns technician → changes status to In Progress/Resolved/Closed.
8. **Future Scope** — Email/SMS alerts, staff accounts/workload board, photo uploads, SLA analytics, department routing, web/mobile interface.
