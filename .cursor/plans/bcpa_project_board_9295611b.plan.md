---
name: BCPA project board
overview: Set up the existing GitHub Project as a board and a roadmap for the COM5020 design report only. Every marked requirement and learning-outcome criterion is a checklist on an unassigned issue. Who owns each piece, and how it is checked, stays blank until the team decides in Monday class.
todos:
  - id: auth-gh
    content: Install and sign in GitHub CLI with org and Projects access, then read project 1 fields and views
    status: pending
  - id: confirm-illia
    content: Record IliaIlinich as a team member and leave his issues unassigned until the working model is chosen
    status: pending
  - id: create-issues
    content: Create unassigned issues for every marked requirement and learning-outcome criterion, with dates, plus today's working-model decision
    status: pending
  - id: views
    content: Keep only a Status board and a date roadmap on project 1
    status: pending
isProject: false
---

# BCPA design-report board and roadmap

This is planning only. The board tracks the coursework report (UML, UI sketches, and write-up). It will not include building the ticketing app.

Submission is **Thursday 10 December 2026, 14:00**. The report is 2,000 words, excluding appendices, references, and diagrams. Source: [misc/COM5020 Assignment Brief 2026-27 L5 CW1.docx](misc/COM5020%20Assignment%20Brief%202026-27%20L5%20CW1.docx) and [COM5020 Project Report.docx](COM5020%20Project%20Report.docx).

The team meets in class every Monday. Those sessions are when a check can happen. They are not a decision that the whole team validates every product.

## Working model is not chosen

The team has not established how the work is done. This is unclear at this stage. Do not assign owners, and do not describe a review chain as agreed. Choosing one is the point of the Monday 19 October class. The options still open, including mixtures of them:

- The whole team works on a product individually.
- Tasks are split so one person handles one product and another handles a different one, with the entire team validating the results.
- One person does some work, another person validates that work, and the whole team validates it later, before submission.

That choice can differ by product. It is not made yet. The GitHub issue for today's class states these three options and leaves them unselected. Every other issue has the same three options on a blank "Working model for this item" line.

The report template still needs a named student on each submitted individual use case, on parts of the class diagram, and on parts of the interface sketches. Naming happens when the model is chosen. It is not a reason to open duplicate work now.

The cover already lists Ionut Cristian Ionescu, Abdullah, and Callum Luke Koppel, and the fourth line is blank. The UML commits are by drak-o. The contribution table needs the four names confirmed, including whether drak-o is Ionut and whether the fourth member is Illia (`IliaIlinich`). That confirmation is part of today's decision, not an assignment of work.

## Work that already exists

Treat these as existing files, not as a second assignment to redraw them:

- **drak-o:** individual use case diagrams and a consolidated view in [misc/5020.zargo](misc/5020.zargo). This is also the CASE-tool evidence for learning outcome 4.
- **Abdullah** (`22402342`): a Consumer use case PDF and notes in [Abdullah/](Abdullah/). This overlaps the Consumer actor already in the ArgoUML file. Whether both stay, one becomes the draft, or they are compared and replaced is part of today's decision.
- **Callum** (`LukieD4`): requirements notes in [Callum/Looking at the requirements.docx](Callum/Looking%20at%20the%20requirements.docx), including open questions on contracts and agent seats. He is more artistic and can program. That is context for the decision, not an assignment of the sketches.
- **Illia** (`IliaIlinich`): organisation member, no commits yet. Usually does competitive programming. That is context, not an assignment of the Venue Manager model.

## Dates, without owners

Teaching week 1 was Monday 5 October, so today, 19 October, is week 3. Formative verbal feedback is in weeks 8–10:

- **Week 8, Mon 23 Nov**
- **Week 9, Mon 30 Nov**
- **Week 10, Mon 7 Dec**

These are the latest Mondays by which each product needs to be in a state the team can use. They do not say who produces it or who checks it.

- **Mon 19 Oct (today, week 3):** decide the working model. Decide what happens to the ArgoUML file and Abdullah's Consumer diagram. Confirm the four names on the report cover. Note Callum's open questions on agent contracts and seats.
- **Mon 2 Nov (week 5):** individual use cases, including each actor's description table, are in a state the team can build on.
- **Mon 16 Nov (week 7):** consolidated use case, including reconciled names, contradictions removed, and reconciled descriptions, is ready for the first formative class.
- **Mon 23 Nov (week 8):** first formative class. Show the consolidated use case.
- **Mon 30 Nov (week 9):** class diagram and interface sketches are ready for formative feedback. Sketches are drawings, not a coded interface.
- **Mon 7 Dec (week 10):** last formative class. Report text meets every section and learning-outcome criterion below, including the word count.
- **Tue 8 Dec–Wed 9 Dec:** corrections only.
- **Thu 10 Dec, 14:00:** submit.

## Criteria the board has to cover

Each issue body is a checklist of these requirements. Nothing below is assigned.

**Individual use cases, 30 marks.** A diagram for the Consumer, the Venue Manager, and the Agent. A numbered table of use cases for each actor, with a description of what each use case does. A discussion of the choices, inside the 2,000 words. The student who generated each model is named.

**Consolidated use case, 20 marks.** One diagram for the whole system. Names reconciled. Contradictions and redundancies removed. Descriptions reconciled. A numbered table for the whole system. A discussion of the choices. The template assumes everyone who contributed an individual model also contributed here, and the report says so if that is not the case.

**Class diagram, 30 marks.** The classes in the system. Associations. Generalisations, aggregations, and compositions where they apply. Multiplicities. A discussion of the choices. The student who generated each part is named.

**Interface sketches, 20 marks.** Drawings from a drawing package, not a built application. A storyboard or user story of someone using the system in their own environment. Screens for customer details, the main menu, the seating plan, and booking seats, plus any further screens the team decides belong there. A discussion of the choices. The student who generated each part is named.

**Report format, from the brief.** Constraints and assumptions. Difficulties encountered, and what the team did to overcome them. Topics drawn from weeks 1–10.

**Learning outcome 2.** The discussion shows an object-oriented analysis of the problem, the relationship between the objects and the real ticket-selling world, why these UML diagrams were chosen, a sustained argument, and the limits of what the model knows.

**Learning outcome 3.** The design is supported by the documentation above. The discussion identifies competing ways to model the same situation. Relevant object-oriented analysis sources inform the decisions. Harvard references, preferably 5–20, are cited in the body before the reference list. The table of contents is the whole group's responsibility.

**Learning outcome 4.** The report shows the team using a CASE tool. It records meetings and minutes where they exist, and a timeline of modelling stages with the outcome of each stage. It has a contribution table: percentage and a short activity summary for each member. The conclusion is a critical assessment of what went well, what did not, what is an achievement, and any future work. It includes reflection on strengths and weaknesses.

## What will be created on the GitHub Project

Use the existing project only: [COM5020-Object-Oriented-Analysis project 1](https://github.com/orgs/COM5020-Object-Oriented-Analysis/projects/1). Do not create a second project.

`gh` is not installed in this environment, and there is no GitHub MCP server here. Execution will install and sign in the GitHub CLI with access to this organisation and to Projects, then read project 1 before writing.

Add repo issues to that project. No assignees. Each body is the checklist for that item, not the assessed prose or diagrams.

- Decide the working model, and confirm the four report names (19 Oct, In Progress). The body quotes the open choice and does not pick an option: the whole team may work on the same product individually; tasks may be split so one person handles one product and another handles a different one, with the whole team validating the results; or one person may draft, a second person may check that draft, and the whole team may validate later, before submission. The choice can differ by product. The body also lists the existing files.
- Individual use cases, 30 marks (19 Oct–2 Nov)
- Consolidated use case, 20 marks (2–16 Nov)
- Class diagram, 30 marks (16–30 Nov)
- Interface sketches and storyboard, 20 marks (16–30 Nov)
- Constraints, assumptions, and difficulties (19 Oct–7 Dec)
- Learning outcome 2: analysis, real-world objects, and limits (2 Nov–7 Dec)
- Learning outcome 3: competing perspectives and Harvard sources (2 Nov–7 Dec)
- Learning outcome 4: CASE tool, meetings, timeline, contribution table, and reflection (19 Oct–7 Dec)
- Conclusion (30 Nov–7 Dec)
- Word count, citations in the body, reference list, and table of contents (30 Nov–7 Dec)
- Submission freeze (8–10 Dec)

Each issue gets a start date and a target date, and no assignee. Every deliverable issue also has a blank line, "Working model for this item", followed by the same three options and no selection. Status values for the board: Todo, In Progress, In Review, Done. Only today's decision starts In Progress. Issue text does not name an owner, a reviewer, or a validation chain.

Views: a **Board** grouped by Status, and a **Roadmap** using start and target dates. Hide any other views so only those two remain.
