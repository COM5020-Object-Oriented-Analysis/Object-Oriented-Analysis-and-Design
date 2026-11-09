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

A use case here is a goal a person brings to the Online Ticketing System, and a step inside that goal stays inside it. Holding a seat and releasing it are steps of selecting a seat, so Figure 1 has no oval for a hold. Abdullah had written that down for Figure 4, and the settled model follows the same idea. The customer profile keeps the mailing address for a returning customer, and so that a promotion can later be aimed at that person. Card payment and the production of tickets are steps of purchasing, which is why Figure 1 includes them in that goal. Searching by date extends browsing the upcoming list, because the date range is an optional way into the same goal. Figure 4 draws the upcoming list and the date range as two goals standing beside the choice of a show. The group kept the reading in Figure 1.

Callum's requirements notes of 13 October asked whether an agent is essentially a customer whom a contract lets into the system, and whether the seats an agent may sell are a date range rather than a particular show. Figure 2 answers the first of those by giving the agent the consumer's path together with a view of their own sales. The contract is the permission to be on that path. The sales agreement is the stock they may sell, which is why Figure 3 names Manage Agent Contract and Define Sales Agreement and does not add a further oval for the rule that one agent cannot sell seats assigned to another. That rule is a condition on the agreement. Figure 5 is Abdullah's own reading of the agent, including the seats allocated to that agent and the sales totals.

Two arrows on Figure 1 still want a sentence beside them, because a reader of the brief would not draw them this way. Selecting a show by date includes selecting the best available seat, yet a date does not choose a seat. Seat selection comes after a show has been chosen. Paying by credit card is included in purchasing and is also drawn as a kind of purchasing, and the volume discount is both an extension of purchasing and a kind of purchasing. Include, extend, and generalisation are three different claims, and this discussion should say which one of them stands. The brief also allows the venue manager to cancel an event or a show. Figure 3 does not name cancel. Figure 6 does, as a kind of managing events and shows.

## The Use Case Diagram for the Whole System

Figure 7 is the consolidated sheet. Johnny drafted it on 19 October, with the three individual sheets. The group meets every week in class and peer-reviews work that is already done.

![Figure 7. Consolidated use case diagram](figures/fig4-consolidated-argouml.png)

**Figure 7.** Consolidated use case diagram for the Online Ticketing System. Drafted in ArgoUML by Johnny. Ilia's revisions are applied, and this is the final model.

The move that makes Figure 1, Figure 2, and Figure 3 into one model is the User actor, which Johnny added on Figure 7 as a generalisation. The consumer, the agent, and the venue manager specialise User. Sign-in, and anything else the roles share, is written once, on User. Each actor then keeps only the goals that belong to that role. Putting the generalisation on the consolidated view, rather than on one person's sheet, is what lets the individual models meet without repeating the shared goals three times.

Ilia's revisions of Figure 7 are applied, and they are the final version. On 19 October he renamed the venue manager's scheduling so that a show and an event read as things the manager schedules, and he gave the sheet its name. On 26 October, after he had added the class diagram, he brought Figure 7 into line with it. A performance is what gets scheduled, and a show and an event are kinds of performance, so scheduling a performance and rescheduling a performance are the general goals, and the event and show cases specialise them. The venue manager's link sits on the general goal and covers both kinds. The buying path stayed as Johnny had drawn it in Figure 1 and Figure 2.

The report template assumes that everyone who drew an individual model also contributed to the consolidated one. Abdullah did. Figure 4, Figure 5, and Figure 6 are his own diagrams. On Figure 7 his contribution was verbal, in the weekly class review of work already done. Johnny drafted that sheet, and Ilia's revisions are the final version.

## Project Management

The group managed the work by letting one person draft a piece, then reviewing it together. The meeting is the weekly class. What happens there is a peer review of modelling that is already finished, so the class looks at the diagrams in front of it. Johnny set the dates for that work on 19 October, using AI to draft the task list. The due date is written at the top of each issue, and the list is [here](https://github.com/COM5020-Object-Oriented-Analysis/Object-Oriented-Analysis-and-Design/issues). On 26 October the group wrote down the working model: one person drafts, and the whole team validates.

The stages are also the contribution record. By 13 October Callum had read the brief and raised the questions about the agent contract and about seats assigned over a date range. By 18 October Abdullah had Figure 4, and on 26 October he added Figure 5 and Figure 6. He also spoke in the class review of Figure 7. On 19 October Johnny produced Figure 1, Figure 2, Figure 3, and the first draft of Figure 7, with User as the general actor, and the same day Ilia made the scheduling goals readable. On 26 October Ilia aligned Figure 7 with the class diagram so that scheduling is about a performance. That is the final model. The percentages in the contribution table are still for the group to set.
