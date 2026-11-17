![Buckinghamshire New University](media/cover-image.png)

School of Creative and Digital Industries

COM5020 Object Oriented Analysis and Design: CW1

| Field                | Value                                 |
| -------------------- | ------------------------------------- |
| Module Title         | Object Oriented Analysis and Design   |
| Module Code          | COM5020                               |
| Assignment No/Title  | CW1                                   |
| Assessment Weighting | 80%                                   |
| Submission Date      | Thursday 10th December 2026 at 14:00. |
| Feedback Date        | + 3 Weeks                             |
| Module Tutor         | Benjamin Aziz                         |
| Degree/Foundation    | Degree                                |
| Course               | BSc. (Hons) Cyber Security            |

| Student Name           | Student ID |
| ---------------------- | ---------- |
| Ionut Cristian Ionescu | 00000000   |
| Abdullah               | 22402342   |
| Callum Luke Koppel     | 22522147   |
| Ilia Ilinich           | 00000000   |

Please mark using Guidelines: [SpLD Marking Guidelines](https://www.bucks.ac.uk/sites/default/files/2021-03/reasonable_adjustments_for_disabled_students.pdf) & [Reasonable Adjustments policy.pdf](https://www.bucks.ac.uk/sites/default/files/2025-08/Reasonable%20Adjustments%20policy.pdf)

# Project Background

The Bucks Centre for the Performing Arts (BCPA), an entertainment venue, wants to allow customers to order tickets through the Internet. This new Online Ticketing System (OTS) must allow customers to view a list of upcoming events or view scheduled shows by date, select seats from a seating chart, hold seats while they complete their selection, and purchase the selected seats. The BCPA has contracts with several ticket agents at various ticket outlets. These contracts define the agents’ commissions and the terms and conditions for the sale of tickets. The contract authorises the agent to use the OTS. Associated with the contract is a sales agreement that defines the seats assigned to the agent for sale. One agent may not sell seats assigned to another agent. Seat assignments apply to a set of seats for a specified date range, rather than to specific shows.

The venue manager is responsible for managing promotions for each show. A promotion defines the pricing structure for seats for a show. A pricing structure must accommodate different prices for adults, students, children, and senior citizens. Discounts are defined per show. A promotion can be unique to each showing of an event. For example, the promotion for a Saturday matinee may be different from the promotion for the Saturday evening show. A promotion can be specific to seats within a show. A promotion may also be reused for many shows across numerous events.

The system must be capable of displaying the price for each seat on the seating chart. Assigning seats to promotions must be dynamic; that is, seats may be reassigned to different promotions if a show sells either better or worse than anticipated. The system must allow the venue manager to cancel, reschedule, or add events and shows, and to change the maximum number of seats that may be purchased by a customer for each show.

A consumer will access the OTS via the Internet. The user interface will be implemented using an Object-Oriented (OO) language application to be embedded as an app in a smart phone, rather than standard browsers HTML-based pages. Consumers must provide a valid sign-on and password. They must then provide or verify their customer profile information. The customer profile includes address information for mailing the tickets. This information is also used to target customers for special promotions. The system must keep this customer information on file so that returning consumers can use their existing sign-on and password without having to re-enter their information. Consumers are then presented with a choice between selecting a show from a list of upcoming events or selecting from a list of shows within a given date range. Once consumers select a show, they are offered the choice of either interactively selecting seats or having the system select the best available seats within a specified price range.

When users select interactive seat selection, they are presented with a floor chart of the Concert Hall. The seating chart is coloured according to the status of the seats for each show; for example, available, held, or sold. Selecting a seat places it on hold so that no one else can select it while the user completes the transaction. Deselecting a seat removes the hold and makes the seat available again to other users. Users can select up to the maximum number of seats per customer set for the show by the venue manager. When users select automatic seat selection, they must provide a price range and the number of seats desired. The system will then attempt to select the “best” seats available. Once the attempt is completed, the system will either display the resulting seating chart with the selected seats highlighted or display an appropriate message. Users can then either accept the selection or change the criteria, or switch to interactive seat selection. When consumers select a seat, the system will “hold” the seat so that it will appear unavailable to subsequent customers. After consumers pay for the seats, the system will mark the seats as reserved and generate tickets. If consumers choose not to purchase the seats, the system will remove the hold, thus making the seats available again.

# Individual Use Case Diagrams

- The Consumer
- The Venue Manager
- The Agent

The following tables list the use cases shown on the canonical individual diagrams (Figures 1–3), taken from the ArgoUML model in `Johnny/5020.zargo`.

### Consumer (Figure 1)

| No. | Use case                           | Description                                                                                                                                  | Relationship                                   |
| --- | ---------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------- |
| C1  | Sign In                            | Authenticates with a valid sign-on and password before accessing the system                                                                  |                                                |
| C2  | Provide or verify consumer profile | CRUD's profile details, including the mailing address used for tickets and promotional contact.                                              |                                                |
| C3  | Select Show From Upcoming Events   | Browses upcoming events and chooses a show                                                                                                   |                                                |
| C4  | Select Show By Date                | Narrows show choice to a given date range                                                                                                    | Optional extension of C3                       |
| C5  | Select Seats                       | Enters seat selection for the chosen show                                                                                                    | General case; C6 and C7 specialise             |
| C6  | Select Seat Interactively          | It allows the user to select a seat through an interactive interface while the seat is selected but not submitted it would be placed on hold | Specialisation of C5; optional extension of C3 |
| C7  | Select Best Available Seat         | Specifies price range and number of seats; the system proposes the best available allocation.                                                | Specialisation of C5; optional extension of C3 |
| C8  | Purchase Tickets                   | Completes the transaction for the seats.                                                                                                     | General case; C9 and C10 specialise            |
| C9  | Apply Volume Discount              | During purchase, a volume discount is applied to the ticket in a conditional manner.                                                         | Specialisation of C8                           |
| C10 | Pay by Credit Card                 | Submits card payment for the selected seats as part of purchase.                                                                             | Specialisation of C8                           |
| C11 | Generate and Mail Tickets          | Upon successful payment, the system produces digital or physical tickets                                                                     | Obligatory part of C10                         |

### Agent (Figure 2)

| No. | Use case                         | Description                                                                                                                                                                     | Relationship |
| --- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------ |
| A1  | Consumer ticketing path (C1–C11) | May perform the same use cases as the Consumer (Figure 1, rows C1–C11) on behalf of the customer at an authorised outlet, subject to the agent contract and assigned inventory. | As C1–C11    |
| A2  | View Sales                       | Reviews sales activity tied to the outlet, within the scope allowed by the agent contract.                                                                                      |              |

### Venue Manager (Figure 3)

| No. | Use case                         | Description                                                                    | Relationship                       |
| --- | -------------------------------- | ------------------------------------------------------------------------------ | ---------------------------------- |
| V1  | Sign In                          | Authenticates to access the system.                                            |                                    |
| V2  | Add Event                        | Creates a new event.                                                           |                                    |
| V3  | Schedule performance             | Schedules a performance slot covering event and show scheduling.               | General case; V4 and V5 specialise |
| V4  | Schedule event                   | Schedules an event.                                                            | Specialisation of V3               |
| V5  | Schedule show                    | Schedules an individual show for an event.                                     | Specialisation of V3               |
| V6  | Reschedule performance           | Adjusts date or time of a performance.                                         | General case; V7 and V8 specialise |
| V7  | Reschedule event                 | Adjusts event date or time when required.                                      | Specialisation of V6               |
| V8  | Reschedule show                  | Adjusts date or time of a single show.                                         | Specialisation of V6               |
| V9  | Set maximum seats per customer   | Sets the maximum seats that one customer may buy per show.                     |                                    |
| V10 | Define Promotion                 | Defines a promotion and its pricing structure for seats on a show.             |                                    |
| V11 | Assign Seats to a promotion      | Dynamically assigns seats to a promotion, combined with reassignment.          | Optional extension of V10          |
| V12 | Define show Discount             | Sets show discounts within the promotion.                                      |                                    |
| V13 | Target Customers for a promotion | Directs a promotion at specific customers based on stored profile information. | Optional extension of V10          |
| V14 | Manage Agent Contract            | Maintains agent contracts, including commission and platform terms of use.     |                                    |
| V15 | Define Sales Agreement           | Defines the sales agreement that assigns seats to an agent for a date range.   |                                    |

Provide a discussion and explanation of the choices you made (the discussion part will contribute to the 2000 words limit).

Indicate clearly which individual model was generated by which student. Assign name of student to the model.

On the 19th of October 2026 Ionut created three diagrams for the respective actors: Figure 1 the consumer, Figure 2 the agent, and Figure 3 the venue manager. On the 18th of October and 26th October Abdullah contributed by creating his own equivalent versions themed Figure 4, Figure 5, and Figure 6. For the report, the canonical individual models are Ionut’s Figures 1–3.

![Figure 1. Consumer use case diagram](media/figures/fig1-consumer-argouml.png)

**Figure 1.** Consumer use case diagram for the Online Ticketing System, drawn by Ionut.

![Figure 2. Agent use case diagram](media/figures/fig2-agent-argouml.png)

**Figure 2.** Agent use case diagram for the Online Ticketing System, drawn by Ionut.

![Figure 3. Venue manager use case diagram](media/figures/fig3-venue-manager-argouml.png)

**Figure 3.** Venue manager use case diagram for the Online Ticketing System, drawn by Ionut. Ilia's scheduling revision is included.

![Figure 4. Abdullah's consumer use case diagram](media/figures/fig4-abdullah-consumer.png)

**Figure 4.** Consumer use case diagram, drawn by Abdullah.

![Figure 5. Abdullah's agent use case diagram](media/figures/fig5-abdullah-agent.png)

**Figure 5.** Agent use case diagram, drawn by Abdullah.

![Figure 6. Abdullah's venue manager use case diagram](media/figures/fig6-abdullah-venue-manager.png)

**Figure 6.** Venue manager use case diagram, drawn by Abdullah.

Figure 1 and Figure 4 are similar, ultimately supporting eachother, the main differences being within how show selection and purchasing occur.

In Figure 4 two separate browse use cases are showcased "view upcoming events", "search shows by date range" along with a separate "select show". Figure 1 merges these 3 use cases into "Select Show from Upcoming Events" which is extended by "Select Show by Date", in plain words, browsing by date is made optional in Figure 1.

Figure 4 models "Purchase Tickets" as a combination including "Process Credit Card Payment" and "Generate Tickets". Figure 1 adds "Apply Volume Discount" and "Pay by Credit Card" under "Purchase" while making "Generate and Mail Ticket" be linked through an include arrow to "Pay by Credit Card".

The group preferred Figure 1 mainly for the `<<extend>>` show selection structure nad the clearer discount, purchase, and mail flow

Figure 2 and Figure 5 reached a consensus upon which the agent duplicates the use cases of the customer while being able to view the sales.

Figure 6 and Figure 3 agree that the manager runs the programme and the prices but meaningfully differ. As part of Figure 6 adding, cancelling, and rescheduling are specialisations of the "Manage Events/Shows" goal while a show and an event are undistinguished. In the same figure the manager is connected to the both the specialisation and the general cases which means the special cases can be accessed independently. One of the actions, "Set Maximum Seats per Show" is not connected and as a result inaccessible.

# The Use Case Diagram for the Whole System

Consolidate the individual use case diagrams from the previous section to one single diagram representing the use case model for the whole system. In addition to the consolidated use case diagram, provide a table numbering the use cases for the whole system with a description of each use case. Ensure that the final use cases names are reconciled to avoid ambiguity or repetition.

Provide a discussion and explanation of the choices you made (the discussion part will contribute to the 2000 words limit).

Since this part represents the composition of the individual models in the previous section, the default assumption here is that all the students contributing to the individual models also contributed to this whole system model. Indicate otherwise, if this is not the case.

![Figure 7. Consolidated use case diagram](media/figures/fig7-consolidated-argouml.png)

**Figure 7.** Consolidated use case diagram for the Online Ticketing System, drawn by Ionut. Ilia's revisions are included.

# Class Diagram for the Whole System

In this section, you should identify the classes that the system consists of. Then create a class diagram including these classes. Identify the different associations among classes, along with model generalisations, aggregations and compositions, if applicable. Finally, assign multiplicity information to your relationships.

Provide a discussion and explanation of the choices you made (the discussion part will contribute to the 2000 words limit).

Indicate clearly which parts of the class diagram were generated by which student. Assign name of student to the part.

# System Behaviour Modelling

Produce a sketch of the BCPA User Interface, which illustrates what the computer screen might look like and generated by some drawing package. The interface, which is an informal representation of the overall system behaviour, could be based on an accompanying Storyboard or User Story, recounting how the User may use the system in their own environment. The Team should consider addressing such elements of the interface: (1) customer details, (2) main menu, (3) seating plan and (4) booking seats, amongst others.

Provide a discussion and explanation of the choices you made (the discussion part will contribute to the 2000 words limit).

Indicate clearly which parts of this task were generated by which student. Assign name of student to the part.

![Figure 8. Main menu sketch](media/figures/fig8-ui-main-menu.png)

**Figure 8.** Main menu sketch for the BCPA user interface, drawn by Callum K.

![Figure 9. BNU upcoming events page](media/figures/fig9-bnu-upcoming-events.png)

**Figure 9.** The BNU events page, used as inspiration for the main menu.

The design of the BCPA User Interface is derived from the team’s Use Case Diagrams which had to factor in the complexities of sales agreements and the venue managers associated with the BCPA organisation. The challenge behind the overall design was the intuitiveness; the ease at which a human could navigate the system; image cards and event titles were the ideal way to direct our users.

My choice, the accuracy toward reality, modern-day display standards are traditionally 16:9 (e.g. 1920x1080), so each page were tailored to fit a common width and height we’d see today, hence the visible scrollbar on the right-side.

![Figure 10. Interface component key](media/figures/fig10-ui-component-key.png)

**Figure 10.** Key to the interface components used in the sketches: buttons, input boxes, buttons with required actions, add and remove entry buttons, and the scrollbar.

The complexity of interfaces as put by Badashian et al. (2008) describe consistency as being the key that empowers users to try and identify the patterns that surround the routes of the interactive system. Clear wording and enforcing a design standard encourage fast learning, therefor requiring less time training.

The inspiration behind the Main Menu was derived from the BNU events page. As per the user stories, an interactive page was necessary to get right, and if it works for one reputable source, then it should work for us. With the sketch of the BCPA interface, see Figure 10 showcasing the visual clues so the reader can understand the navigation process.

![Figure 11. Login, account creation and email verification screens](media/figures/fig11-ui-login-registration.png)

**Figure 11.** Login, account creation and email verification screens for the consumer.

![Figure 12. Ticket event booking flow](media/figures/fig12-ui-ticket-event-booking.png)

**Figure 12.** Ticket event screens: seat selection, confirming details, payment and thank you.

# Project Management

Discuss in this section briefly how your group managed the project. Give outlines of the project meetings that took place, where possible, including a summary of the minutes of each meeting. Also include a timeline of the events representing the stages of the modelling process, along with the outcome of each stage.

You should also include in this section a table describing:

- The overall percentage of the contribution of each of the group members
- A summarised description of the activities carried out by each member

(This part will contribute to the 2000 words limit).

What sucked embedded dates in the issues

# Conclusion

In this section, you conclude the report giving a critical assessment of your work, including areas where you felt went well and those that did not. Using the space here to summarise the work, highlighting in particular any parts that you consider to be an achievement in this project.

You can also provide an outline of any future steps that may arise from this work, or any novel ideas that could provide the ground for future work.

(This part will contribute to the 2000 words limit).

# References

Include your reference here (if any). Preferably you should have a few (5-20), to indicate that you have performed some literature and/or technology review to provide the basis for your project work. Use the Harvard referencing style.

Don’t forget to “cite” your references within the body of the report preceding this section. Otherwise, there is no point including them here.

Figma, 2026. Figma: the collaborative interface design tool. [online] Available at: <https://www.figma.com/> (Accessed 9 November 2026).

Badashian, A.S., Mahdavi, M., Pourshirmohammadi, A. and Nejad, M.M. (2008) ‘Fundamental Usability Guidelines for User Interface Design’, 2008 International Conference on Computational Sciences and Its Applications. Perugia: IEEE, pp. 106–113. Available at: <https://doi.org/10.1109/ICCSA.2008.45>.
