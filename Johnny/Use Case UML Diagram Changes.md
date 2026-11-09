# Use case discussion for the COM5020 report

These paragraphs are for the discussion in three sections of [COM5020 Project Report.docx](../COM5020%20Project%20Report.docx): Individual Use Case Diagrams, The Use Case Diagram for the Whole System, and Project Management. The figures below are the diagrams. The text says why those choices were made, who made them, and how the work was run.

The report cover names Ionut Cristian Ionescu, Abdullah (22402342), Callum Luke Koppel (22522147), and Ilia Ilinich. Johnny's git author is `drak-o`. The contribution table still needs one sentence confirming that those two names are the same person.

## Individual Use Case Diagrams

Johnny drew the three sheets the group settled on, on 19 October 2026. Figure 1 is the consumer, Figure 2 is the agent, and Figure 3 is the venue manager. Abdullah had already drawn a consumer diagram of his own on 18 October, and on 26 October he added an agent sheet and a venue-manager sheet. Those are Figure 4, Figure 5, and Figure 6. The group kept the ArgoUML sheets as the models for this section.

![Figure 1. Consumer use case diagram](figures/fig1-consumer-argouml.png)

**Figure 1.** Consumer use case diagram for the Online Ticketing System, drawn in ArgoUML by Johnny.

![Figure 2. Agent use case diagram](figures/fig2-agent-argouml.png)

**Figure 2.** Agent use case diagram for the Online Ticketing System, drawn in ArgoUML by Johnny.

![Figure 3. Venue manager use case diagram](figures/fig3-venue-manager-argouml.png)

**Figure 3.** Venue manager use case diagram for the Online Ticketing System, drawn in ArgoUML by Johnny. Ilia's scheduling revision is included.

![Figure 4. Abdullah's consumer use case diagram](figures/fig5-abdullah-consumer.png)

**Figure 4.** Consumer use case diagram, drawn by Abdullah.

![Figure 5. Abdullah's agent use case diagram](figures/fig6-abdullah-agent.png)

**Figure 5.** Agent use case diagram, drawn by Abdullah.

![Figure 6. Abdullah's venue manager use case diagram](figures/fig7-abdullah-venue-manager.png)

**Figure 6.** Venue manager use case diagram, drawn by Abdullah.

### Reasoning

Each oval is a goal a person brings to the system. A step of that goal stays inside the oval.

In Figure 1 the consumer's goals are to sign in, keep a profile, find a show, choose seats, and buy the tickets. Holding a seat and letting it go are steps of choosing the seats, so they are part of that goal. Abdullah had already made that choice in Figure 4. The profile keeps the mailing address because a returning customer should not type it again, and because a promotion can later be aimed at that person. Paying by card and producing the tickets are steps of buying, so they are included in that goal. A date range is an optional way of finding a show, so in Figure 1 it extends browsing the upcoming list. Figure 4 treats the upcoming list and the date range as two goals beside choosing a show. The group kept the reading in Figure 1, where both are ways into one goal.

Figure 2 uses the same idea for the agent. The contract is what lets the agent into the system, so the agent shares the consumer's path and adds a view of their own sales. The sales agreement is the stock that agent may sell. One agent selling seats assigned to another is a condition of that agreement, which is why Figure 3 has Manage Agent Contract and Define Sales Agreement and no separate goal for the exclusion. The seats in the agreement are a set of seats for a date range. Figure 5 is Abdullah's reading of the same actor: the agent can see the seats allocated to them, sell for a customer, and view sales totals.

Figure 3 treats the venue manager's work as running the programme, the prices, and the agent agreements. Adding an event, scheduling a performance, and rescheduling a performance are the goals, and scheduling a show or an event is a kind of scheduling a performance. Figure 6 gathers add, cancel, and reschedule as kinds of managing events and shows, so cancel is named there. In Figure 3, cancel sits inside rescheduling the performance.

## The Use Case Diagram for the Whole System

Figure 7 is the consolidated sheet. Johnny drafted it on 19 October, with the three individual sheets. The group meets every week in class and peer-reviews work that is already done.

![Figure 7. Consolidated use case diagram](figures/fig4-consolidated-argouml.png)

**Figure 7.** Consolidated use case diagram for the Online Ticketing System. Drafted in ArgoUML by Johnny. Ilia's revisions are applied, and this is the final model.

The move that makes Figure 1, Figure 2, and Figure 3 into Figure 7 is the User actor added by Ionut as a generalisation. The consumer, the agent, and the venue manager specialise User. Sign-in, and anything else the roles share, is written once, on User. Each actor then keeps only the goals that belong to that role. Basically the purpose of generalisation in this case is to remove duplication.

During the weekly review on 19 October, Ilia specified that the consolidated diagram created by Ionut was missing the subsystem title, and that the schedule and reschedule use cases were inaccurate. Ilia solved both. The boundary in Figure 7 carries the title Online Ticketing System. Schedule and reschedule were redrawn so that a show and an event are things the manager schedules, not names of the goals themselves. On 26 October, after he had added the class diagram, he brought Figure 7 into line with it. A performance is what gets scheduled, and a show and an event are kinds of performance, so scheduling a performance and rescheduling a performance are the general goals, and the event and show cases specialise them. The venue manager's link sits on the general goal and covers both kinds. The buying path stayed as drawn in Figure 1 and Figure 2.

The report template assumes that everyone who drew an individual model also contributed to the consolidated one. Abdullah did. Figure 4, Figure 5, and Figure 6 are his own diagrams. On Figure 7 his contribution was verbal, in the weekly class review of work already done. Johnny drafted that sheet, and Ilia's revisions are the final version.

## Project Management

The group managed the work by letting one person draft a piece, then reviewing it together. The meeting is the weekly class. What happens there is a peer review of modelling that is already finished, so the class looks at the diagrams in front of it. Johnny set the dates for that work on 19 October, using AI to draft the task list. The due date is written at the top of each issue, and the list is [here](https://github.com/COM5020-Object-Oriented-Analysis/Object-Oriented-Analysis-and-Design/issues). On 26 October the group wrote down the working model: one person drafts, and the whole team validates.

The stages are also the contribution record. By 13 October Callum had read the brief and raised the questions about the agent contract and about seats assigned over a date range. By 18 October Abdullah had Figure 4, and on 26 October he added Figure 5 and Figure 6. He also spoke in the class review of Figure 7. On 19 October Johnny produced Figure 1, Figure 2, Figure 3, and the first draft of Figure 7, with User as the general actor. In the weekly review that day, Ilia specified that Ionut's consolidated diagram was missing the subsystem title and that the schedule and reschedule use cases were inaccurate, and he corrected both. On 26 October Ilia aligned Figure 7 with the class diagram so that scheduling is about a performance. That is the final model. The percentages in the contribution table are still for the group to set.
