---
name: BCPA project board
overview: Set up the existing GitHub Project as a board and a roadmap for the COM5020 design report only. Deliverable dates are fixed. Who owns each piece, and how it is checked, stays blank until the team decides in Monday class.
todos:
  - id: auth-gh
    content: Install and sign in GitHub CLI with org and Projects access, then read project 1 fields and views
    status: pending
  - id: confirm-illia
    content: Record IliaIlinich as a team member and leave his issues unassigned until the working model is chosen
    status: pending
  - id: create-issues
    content: Create unassigned deliverable issues with dates, plus one in-progress issue for today's working-model decision
    status: pending
  - id: views
    content: Keep only a Status board and a date roadmap on project 1
    status: pending
isProject: false
---

# BCPA design-report board and roadmap

This is planning only. The board tracks the coursework report (UML, UI sketches, and write-up). It will not include building the ticketing app.

Submission is **Thursday 10 December 2026, 14:00**. The report is 2,000 words plus diagrams. Source: [misc/COM5020 Assignment Brief 2026-27 L5 CW1.docx](misc/COM5020%20Assignment%20Brief%202026-27%20L5%20CW1.docx) and [COM5020 Project Report.docx](COM5020%20Project%20Report.docx).

The team meets in class every Monday. Those sessions are when a check can happen. They are not a decision that the whole team validates every product.

## Working model is not chosen

Do not assign owners, and do not describe a review chain as agreed. The team has not picked a system. Choosing one is the point of the Monday 19 October class. The options still open, including mixtures of them:

- The whole team works on the same product individually.
- Tasks are split so one person handles one product and another handles a different one, with the whole team validating the results.
- One person drafts, a second person checks that draft, and the whole team validates later, before submission.

That choice can differ by product. It is not made yet.

The brief still needs a named student on each submitted individual use case, on parts of the class diagram, and on parts of the interface sketches. Naming happens when the model is chosen. It is not a reason to open duplicate work now.

## Work that already exists

Treat these as existing files, not as a second assignment to redraw them:

- **drak-o:** individual use case diagrams and a consolidated view in [misc/5020.zargo](misc/5020.zargo).
- **Abdullah** (`22402342`): a Consumer use case PDF and notes in [Abdullah/](Abdullah/). This overlaps the Consumer actor already in the ArgoUML file. Whether both stay, one becomes the draft, or they are compared and replaced is part of today's decision.
- **Callum** (`LukieD4`): requirements notes in [Callum/Looking at the requirements.docx](Callum/Looking%20at%20the%20requirements.docx), including open questions on contracts and agent seats. He is more artistic and can program. That is context for the decision, not an assignment of the sketches.
- **Illia** (`IliaIlinich`): organisation member, no commits yet. Usually does competitive programming. That is context, not an assignment of the Venue Manager model.

## Dates, without owners

Teaching week 1 was Monday 5 October, so today, 19 October, is week 3. Formative verbal feedback is in weeks 8–10, which are these Mondays:

- **Week 8, Mon 23 Nov**
- **Week 9, Mon 30 Nov**
- **Week 10, Mon 7 Dec**

These are the latest Mondays by which each product needs to be in a state the team can use. They do not say who produces it or who checks it.

- **Mon 19 Oct (today, week 3):** decide the working model. Decide what happens to the ArgoUML file and Abdullah's Consumer diagram so the same actor is not drawn twice by default. Note Callum's open questions on agent contracts and seats.
- **Mon 2 Nov (week 5):** individual use cases are in a state the team can build on.
- **Mon 16 Nov (week 7):** consolidated use case is ready for the first formative class on 23 Nov.
- **Mon 23 Nov (week 8):** first formative class. Consolidated use case can be shown.
- **Mon 30 Nov (week 9):** class diagram and interface sketches are ready for formative feedback. Sketches are drawings, not a coded interface.
- **Mon 7 Dec (week 10):** last formative class. Report text, attribution lines, word count, references, and the contribution table.
- **Tue 8 Dec–Wed 9 Dec:** corrections only.
- **Thu 10 Dec, 14:00:** submit.

After the class writes down the model, assignees and any draft-then-review steps can be added. Until then the issues stay unassigned.

## What will be created on the GitHub Project

Use the existing project only: [COM5020-Object-Oriented-Analysis project 1](https://github.com/orgs/COM5020-Object-Oriented-Analysis/projects/1). Do not create a second project.

`gh` is not installed in this environment, and there is no GitHub MCP server here. Execution will install and sign in the GitHub CLI with access to this organisation and to Projects, then read project 1 before writing.

Add repo issues to that project. No assignees.

- Decide the working model (19 Oct, In Progress). The body lists the three options above and the existing files. It does not pick an option.
- Individual use cases (19 Oct–2 Nov)
- Consolidated use case (2–16 Nov)
- Class diagram (16–30 Nov)
- Interface sketches and storyboard (16–30 Nov)
- Report text, attribution, and references (30 Nov–7 Dec)
- Submission freeze (8–10 Dec)

Each issue gets a start date and a target date, and no assignee. Status values for the board: Todo, In Progress, In Review, Done. Only today's decision starts In Progress. Issue text states the date and what "done" means. It does not name an owner, a reviewer, or a validation chain, and it does not contain the assessed diagrams or report prose.

Views: a **Board** grouped by Status, and a **Roadmap** using start and target dates. Hide any other views so only those two remain.

this is only an initial plan which will be subject to change which is positive as that proves improvement
