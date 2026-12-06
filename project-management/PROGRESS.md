---
cssclasses:
  - ltr
---

# Clinic Project: Progress

Read at the start of every /clinic session. Updated at the end of every session.

## Current state
- Phase: Stage 1 (planning). Requirements closed (REQ-001 v3, 2026-12-02). Epics drafted (`Planning/EPICS.md`).
- Current ticket: none open. Next: split each epic into small tickets with estimates.
- Mode: PLAN
- Files: `Discovery/DISC-002-notes.md`, `Discovery/DISC-003-notes.md` (both written by Claude at his request, 2026-12-02; he reviewed DISC-002/003 and approved), `Requirements/REQ-001-requirements.md` (v3), `Planning/EPICS.md`.
- Decisions made with the client (simulated, 2026-12-02): queue by number (booked first, walk-in after last number); phone number required for every patient (no number = no free follow-up); doctor-only edits prices and schedules; online booking and waiting list after first version; reports on the doctor's phone with a password in first version; confirmation message yes, deposit no; max daily cap changes during the day by the doctor's decision.

- 2026-12-02 (direction change, Mohamed's decision): Claude leads planning as the senior; Mohamed executes. Goal is to learn the market stack, time unlimited. Frontend = React + TypeScript. Stack and phases in `Planning/TECH-ROADMAP.md`. Microservices only where justified (notification-service with RabbitMQ).
- 2026-12-02: Decided to stay with the clinic project (not start a second big one). After v1 we build v2 (multi-clinic, online payment, online booking, waiting list). A finance-domain project (mini order matching) is the suggested second portfolio project after the clinic ships.

- 2026-12-02 (end of session): T-000 environment prep in progress. Docker Desktop 4.101 installed with All-users + WSL 2 (needs restart; `winget` is blocked by Group Policy on this laptop). Java 21, Maven 3.9, Git OK. Learned (explained by Claude first, then restated by him): Docker, PostgreSQL, VM, WSL2, Hyper-V; notes in `كشكول/2026-12-02.md`. New rule from him: new foundational concepts are explained fully first, then reviewed.

## Next action
(Updated 2026-12-02: `Planning/BACKLOG.md` written with E6 tickets T-000 to T-007 (~24h). Next: after restart he runs `docker --version` and `docker run hello-world`, then reads T-000 and says in his own words what he will do and in what order, then codes it. Still to explain before the compose file: image vs container, `docker-compose.yml`.)
Start of next session:
1. Open `Planning/EPICS.md` (6 epics for first version + E7 later). He splits one epic into small tickets himself, each with an estimate in focused hours (his availability: 2.5 h/day).
2. Ask him the order question: which epic depends on which? (E6 login/roles likely first, E2 before E3's follow-up rule.)
3. Concern: he asked Claude to write the notes, agenda DISC-003, REQ-001 v3 and EPICS.md. Next deliverable he should write himself (tickets), Claude only reviews.
4. Open details (not blocking): WhatsApp vs SMS and cost; confirmation message timing; doctor password reset; queue display screen vs paper.

## Availability
- 2.5 focused hours per day, Sunday to Thursday = 12.5 focused hours per week (stated 2026-10-04).

## Client facts stated
(One line per fact the client has actually said, so the client stays consistent.)
- Owner is an internal-medicine doctor (Dr. Hesham) who owns the clinic and also works in it.
- Today: patients call the clinic landline or send WhatsApp; the receptionist writes bookings in a paper notebook, one page per doctor per day.
- Walk-in patients also come without booking.
- Pain: phone rings all day, patients call to ask "is my turn close?"; notebook gets messy; two patients sometimes given the same number; disputes in waiting room over who came first.
- Pain: owner cannot easily know at month end how many visits / how much income per doctor.
- Hours: single evening period, 4 pm to 10 pm, Saturday to Thursday. Friday closed. Not every doctor comes every day.
- Order today: phone bookings get a queue number, but in practice whoever is physically present often goes in first -> fights. Owner says this is the thing he most wants to get rid of.
- Visit types: normal visit (kashf), follow-up (e3ada), and urgent visit (higher price, goes in before others).
- Prices: fixed per doctor and differ between doctors (actual amounts not stated yet).
- Price changes: normally every January; last year changed twice (mid-year due to inflation). Decided by each doctor with the clinic management.
- Doctors: 3 total. Owner (internal medicine, comes every working day), a pediatrician (Sat/Mon/Wed), a dermatologist (Sun/Tue/Thu).
- Doctor days are fixed normally, but sometimes a doctor cancels a day (sick, conference); today the receptionist calls the booked patients one by one; some do not get informed and come.
- Main user would be the receptionist (one receptionist). Owner wants to see numbers himself, from his phone.
- Scope wish: booking, queue order, money. NOT medical records / prescriptions now (doctors keep paper).
- Daily cap is per doctor and soft: owner usually 20, may accept ~25 on busy days (winter); urgent cases squeezed in above cap; the doctor decides, receptionist asks him.
- Follow-up rules differ per doctor: owner = free within 14 days; pediatrician = free within 7 days; dermatologist = within 14 days at a reduced price.
- Reports wanted: per doctor visits count and income, split new / follow-up / urgent, number of no-shows, busiest days. Wants to see them any time (also daily), not only month end.
- Wants end-of-day check that the cash in the drawer matches the visits recorded.
- Online patient self-booking: owner asked "is it possible?"; interested but afraid of no-shows filling the cap. (Mohamed first answered "needs a separate mobile app at extra cost" and the client rejected it; rewound as a training exercise. Client's real position: open to it if no-shows are controlled. Undecided.)
- Late arrivals (agreed rule): a booked patient who is absent when called goes in 3 turns later. Receptionist roughly does this today, inconsistently.
- No-shows today (phone bookings): about 3-4 per doctor per day; nobody calls to confirm. Owner's fear is online bookings filling the cap and not coming.
- When a booked patient is absent at their turn: receptionist calls the next one; doctor is not idle. The real loss happened earlier: callers were told "full" because the cap was reached by people who never came.
- No record of who repeatedly does not show up; owner cannot recognize repeat no-show patients. No deposit or advance payment exists today; patients pay on arrival.
- Waiting list: none today. Owner likes the idea (suggested by Mohamed) but worries: how does a waiting-list patient learn a place opened in time to come? Receptionist has no time to call. Many patients live 15-30 minutes away.

## Completed and verified
- 2026-10-04: Skill `/clinic` created at `.claude/skills/clinic/SKILL.md` and this file.
- 2026-10-04: Obsidian vault opened on `project-management/` (Mohamed did it). `.obsidian/` now lives there; decide later whether it goes in `.gitignore`.
- 2026-10-04: First client interview (DISC-001) held.
- 2026-10-05: DISC-001 notes revised over several passes and approved (file read and checked). DISC-001 closed, score 74/100.

## Open questions (client / business)
- MVP proposal (Mohamed's, NOT yet presented to the client): receptionist uses the system; system assigns queue numbers; one queue for phone + walk-in; online booking and waiting list not in the first version.
- Online patient self-booking: in or out of first version? Depends on no-show control.
- Waiting list: how would waiting patients be notified in time?
- How should a doctor's day cancellation reach booked patients?
- Actual prices per doctor and per visit type: not asked yet.
- Clinic name: not asked yet (low priority).

## Decisions
- 2026-10-04: Skill is project-local (works only when Claude Code is opened in this folder).
- 2026-10-04: Raw notes during meetings are fine (his habit); the clean discovery notes live inside the project, written in Obsidian with the vault = `project-management/`.

## Concepts learned
- Out of scope = decided by the client; undecided = Open questions (applied correctly on a new scenario, 2026-10-05).
- Notes must be explicit, not implied ("التغيير العادي" alone is not enough).
- MVP = smallest version that solves the top problems; concluded alone that none of the top 3 needs online booking.

## Concepts still unclear
- Waiting list blocker is notification, not online booking (explained once, not yet re-applied).
- Self-review habit before handing over a deliverable.
- Specific vs generic answers: asked which open item would cause rework, answered "rewrite the requirements" without naming the item (2026-10-12). Not yet re-asked.

## Competence by topic
Levels: guided-learning / guided-problem-solving / independent / ownership
| Topic | Level | Evidence |
|---|---|---|
| Client discovery / interviewing | guided-learning | 1st attempt asked solution-first ("website to book"). After one hint asked strong current-state questions. Caught the unanswered follow-up rules himself. Still tends to propose solutions before asking. Named this himself in teach-back. |
| Responding to client "is X possible?" | guided-learning | Answered with an unverified technical claim (separate mobile app, extra cost) and ignored the client's real concern (no-shows). Improved on retry. |
| Prioritizing problems | guided-problem-solving | Ranked top 3 correctly on first try; did not give the "why"; missed the cash-drawer concern (recalled it alone on 2026-10-05). |
| Writing discovery notes | guided-learning | Final notes accurate and complete, but only after ~6 review passes. Wrote own assumptions as client facts 3 times (Out of scope, "online" in no-show report, notebook "by type"). Relies on reviewer instead of self-checking. |
| MVP scoping | guided-problem-solving | Concluded alone that first version needs no online booking; explained receptionist-side + system-assigned numbers when asked "why". Tied waiting list to online booking instead of to the notification problem. |

## Scenario anticipation log
| Ticket | Found alone | Missed | Notes |
|---|---|---|---|
| DISC-001 | Late arrival handling (proposed 3-turn rule) | Difference between late arrival and no-show; consequence of no-show is lost bookings earlier in the day | Discovery stage, no formal drill yet |

## Ticket history
| Ticket | Score | Estimate | Actual | Assistance level | Closed |
|---|---|---|---|---|---|
| DISC-001 | 74/100 (coverage 21/25, accuracy of final notes 22/25, structure/clarity 14/20, self-verification 10/20, reasoning 7/10) | ~2h | ~3.5h (notes needed many review passes; reviewer drip-fed findings one by one, switched to one full list near the end) | 2-4 | 2026-10-05 |

## Recurring mistakes
- Jumps to a solution before understanding the problem (seen 3 times in DISC-001). Improving within the session; he named it in teach-back.
- Skips reflective/thinking questions and continues with the client (MVP question needed 3 asks; answered 2026-10-05, first without the "why").
- Asks Claude to do his deliverable when tired (notes). Handled by offering the options; he chose an empty skeleton only.
- Writes his own assumptions/inferences as client statements (3 times in DISC-001 notes). Lesson: every line is either said by the client or explicitly marked open.
- Does not self-review before saying "شوف"; omitted a line he had just stated orally (inflation price change) across 2 passes.
- When tired, asks to skip steps one after another (2026-10-12: skipped the reflective question, then prep, then asked to skip the client meeting and have Claude give the client's answers). Asked directly, he named the cause honestly (tired, cannot focus). What worked: name the pattern once, ask the cause, stop the session instead of lowering the standard.

## Reviewer notes (how to coach him)
- 2026-10-12: if he starts skipping steps, ask early whether he is tired; a short or stopped session beats skipped steps.
- 2026-10-05: frustration with long review cycles ("هنقعد سنه فالملف ده"). Giving one full finite list of remaining findings, then reviewing only those, worked immediately. Use that for document reviews.

## Session log
- 2026-10-04: Setup session. Skill and progress file created. No application code.
- 2026-10-04 (session 2): Availability recorded. DISC-001 interview with Dr. Hesham. Notes reviewed twice. Stopped by Mohamed; continue with notes revision.
- 2026-10-05: Notes fixed and approved. MVP question answered. Teach-back: understand the problem before proposing; never write unconfirmed things as client facts. DISC-001 closed 74/100.
- 2026-10-12: Short session. Chose DISC-002 before REQ-001 (right choice; reason first "know everything", refined to avoiding rework). DISC-002 presented (step A). Asked to skip prep, then the meeting; said he is tired and cannot focus. Stopped. No deliverable.
