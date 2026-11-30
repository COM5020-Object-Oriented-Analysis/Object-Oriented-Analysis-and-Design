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
| Ionut Cristian Ionescu | 22516993   |
| Abdullah Khan          | 22402342   |
| Callum Luke Koppel     | 22522147   |
| Ilia Ilinich           | 22521475   |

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

The tables below list the use cases on the diagrams the group chose (Figures 1–3).

Ionut drew the consumer, agent, and venue-manager sheets on 19 October 2026. Abdullah drew his own consumer sheet on 18 October, then an agent sheet and a venue-manager sheet on 26 October. On 17 November 2026 Ilia revised the root model. Purchase now includes card payment and mailing, and the volume discount extends purchase. Cancel performance was added, and Add Event was removed. The group adopted that root file as the model for this section.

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
| C8  | Purchase Tickets                   | Completes the transaction for the seats.                                                                                                     | Includes C10 and C11; C9 extends it            |
| C9  | Apply Volume Discount              | During purchase, a volume discount is applied to the ticket in a conditional manner.                                                         | Optional extension of C8                       |
| C10 | Pay by Credit Card                 | Submits card payment for the selected seats as part of purchase.                                                                             | Obligatory part of C8                          |
| C11 | Generate and Mail Tickets          | Upon successful payment, the system produces digital or physical tickets                                                                     | Obligatory part of C8                          |

### Agent (Figure 2)

| No. | Use case                         | Description                                                                                                                                                                     | Relationship |
| --- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------ |
| A1  | Consumer ticketing path (C1–C11) | May perform the same use cases as the Consumer (Figure 1, rows C1–C11) on behalf of the customer at an authorised outlet, subject to the agent contract and assigned inventory. | As C1–C11    |
| A2  | View Sales                       | Reviews sales activity tied to the outlet, within the scope allowed by the agent contract.                                                                                      |              |

### Venue Manager (Figure 3)

| No. | Use case                         | Description                                                                    | Relationship                       |
| --- | -------------------------------- | ------------------------------------------------------------------------------ | ---------------------------------- |
| V1  | Sign In                          | Authenticates to access the system.                                            |                                    |
| V2  | Cancel performance               | Cancels a scheduled performance.                                               |                                    |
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

![**Figure 1.** Consumer use case diagram for the Online Ticketing System, drawn by Ionut while Ilia revised purchase.](media/figures/fig1-consumer-argouml.png)

![**Figure 2.** Agent use case diagram for the Online Ticketing System, drawn by Ionut while Ilia revised purchase.](media/figures/fig2-agent-argouml.png)

![**Figure 3.** Venue manager use case diagram for the Online Ticketing System, drawn by Ionut while Ilia’s revised scheduling](media/figures/fig3-venue-manager-argouml.png)

The structure of the use case diagrams follows the brief, separating the system into three distinct actors the consumer, agent, and venue manager. The goal modelling simply translated the requirements, enforcing more subjective naming and relationship structure while ensuring readability and maintainability. In Figure 1 the consumers can sign in, manage a profile, find a show, buy, and choose seats. Figure 2 relies on the same goals as Figure 1 but with an added View Sales case. Figure 3 is for the venue manager, able to manage the program, the prices, and agents, and the sales agreements.

The goals of the customer must stay inside a pseudo object called Customer while the Agent object would inherit from this general case while being able to view the record called sales by using a function ViewSales. Steps to a goal are abstracted away such as holding a seat while selecting or the purchase producing a ticket for the specific seat. An event is composed of shows while a show contains seats and promotions price those seats. The agent holds the contract which should contain the dates necessary for historical logging.

The agent mostly duplicates the customer meaning that during the consolidation stage the common cases must be merged and inherited from, while different names representing the same use case should be standardized.

# The Use Case Diagram for the Whole System

The consolidated Use Case Diagram (Figure 7) integrates the Consumer, Agent and Venue Manager models into a single representation of the BCPA Online Ticketing System. Its purpose is to identify shared functionality, reconcile differences between the individual diagrams and remove unnecessary duplication.

A generalised User actor was introduced to represent functionality common to all three actors, particularly authentication. This reduces repetition while allowing each specialised actor to retain responsibilities relevant to its role. Consumers and Agents share functions such as profile verification, show selection, seat selection and ticket purchasing. However, Agents operate under sales agreements that restrict which seats they can access.

The model uses Use Case generalisation to distinguish interactive seat selection from automatic best-available seat selection. Conditional volume discounts are represented through an `<<extend>>` relationship, while credit-card payment and ticket generation form part of the purchasing process. Seat-holding restrictions and automatic release after a timeout are retained in the supporting Use Case descriptions rather than modelled as separate user goals.

Venue Manager functionality includes scheduling and rescheduling performances, controlling purchase limits, managing promotions and discounts, and administering agent agreements. The scheduling Use Cases were refined to distinguish general scheduling activities from their event-specific and show-specific variations, as worked upon by Ilia. This was intended to improve consistency with the system's Class Diagram.

Alongside Ionut's models, Abdullah independently developed Consumer, Agent and Venue Manager Use Case Diagrams, providing alternative modelling approaches for consideration during consolidation.

In the Consumer models, both students used generalisation to distinguish manual and automatic seat selection. However, Abdullah named these Interactive Selection and Automatic Selection, whereas Ionut used Select Seat Interactively and Select Best Available Seat.

For the Venue Manager, Abdullah grouped adding, cancelling and rescheduling events under Manage Events/Shows, whereas Ionut created separate Use Cases for scheduling and rescheduling events and shows.

These differences provided useful points of comparison during group review, particularly when considering consistent naming, shared functionality and role-specific requirements. Although Ionut constructed the consolidated diagram, Abdullah's independently developed models and participation in discussions contributed to the group's evaluation of the final design.

![**Figure 7.** Consolidated use case diagram for the Online Ticketing System, from the team model in `5020.zargo`. Ionut and Abdullah drafted it while Ilia revised it](media/figures/fig7-consolidated-argouml.png)

# Class Diagram for the Whole System

The whole class diagram and this discussion were produced by Ilia Ilinich.

Twelve classes were identified from the BCPA requirements: Customer, PersonalInformation, VenueManager, Agent, AgentContract, SalesAgreement, Sales, Event, Show, Seat, Promotion and Ticket. Candidate classes were taken from the nouns in the scenario (Larman, 2004) and drawn in ArgoUML (ArgoUML, no date).
Discussion and Justification of Design Choices
Compositions: used where a part cannot exist without its whole (OMG, 2017; Fowler, 2004).

1. Customer and PersonalInformation (1 to 1): A customer's visit history and liked shows cannot exist without a registered customer account.
2. Event and Show (1 to 1..\*): An Event is the overall production and a Show is one dated performance of it, so deleting an event deletes its shows.
3. Show and Seat (1 to 1..\*): Seats are modelled per show, so each seat has its own status (available, held or sold) for each performance.
4. AgentContract and SalesAgreement (1 to 1): A SalesAgreement holds the date range (startDate, endDate) of its parent AgentContract.

Associations and Multiplicities (Booch, Rumbaugh and Jacobson, 2005):

1. Customer Ticketing: A Customer (1) buys 0..\* Tickets, each Ticket maps to one Seat (1), and a Seat has 0..1 Ticket, depending on whether it is sold.
2. Pricing and Promotions: A Promotion (1) prices 0.._ Seats and holds the adult, student, child and senior prices. Promotion and Show are linked 1.._ to 1..\*, so a promotion can be reused across shows. Seat.assignPromotion() moves a seat to another promotion.
3. Venue Management and Agents: One VenueManager (1) schedules 0.._ Events and oversees 0.._ Agents. Each Agent (1) holds one AgentContract (1). A SalesAgreement assigns 1..\* Seats and each Seat has at most one SalesAgreement (0..1), so one agent cannot sell another agent's seats.

Directed Associations: VenueManager to Agent, Agent to Sales and VenueManager to Sales are navigable one way only (OMG, 2017), as a Sales object does not need to know who views it.

Generalisation and Aggregation: neither is used. A User superclass was considered, since Customer, Agent and VenueManager each repeat signInInfo and Larman (2004) suggests moving a shared attribute up into a superclass. It was left out because the roles share little beyond sign-in. Aggregation was not used because UML gives it little meaning beyond a plain association (Fowler, 2004).

Limitations:

1. Seats are per-show objects, but the brief assigns agents seats by date range, not by show. A physical Seat class with a per-show booking class would fit better.
2. Sales is not linked to Ticket, so its figures are stored rather than derived from tickets sold.

# System Behaviour Modelling

Produce a sketch of the BCPA User Interface, which illustrates what the computer screen might look like and generated by some drawing package. The interface, which is an informal representation of the overall system behaviour, could be based on an accompanying Storyboard or User Story, recounting how the User may use the system in their own environment. The Team should consider addressing such elements of the interface: (1) customer details, (2) main menu, (3) seating plan and (4) booking seats, amongst others.

Provide a discussion and explanation of the choices you made (the discussion part will contribute to the 2000 words limit).

Indicate clearly which parts of this task were generated by which student. Assign name of student to the part.

![**Figure 8.** Main menu sketch for the BCPA user interface, drawn by Callum K.](media/figures/fig8-ui-main-menu.png)

![**Figure 9.** The BNU events page, used as inspiration for the main menu.](media/figures/fig9-bnu-upcoming-events.png)

The design of the BCPA User Interface is derived from the team’s Use Case Diagrams which had to factor in the complexities of sales agreements and the venue managers associated with the BCPA organisation. The challenge behind the overall design was the intuitiveness; the ease at which a human could navigate the system; image cards and event titles were the ideal way to direct our <u>users</u>.

My choice, ensuring accurate reality; modern-day display standards are traditionally 16:9 (e.g. 1920x1080), so each page had been tailored to fit a common denominator we’d see today, hence in my illustration the visible scrollbar on the right-side.

![**Figure 10.** Key to the interface components used in the sketches: buttons, input boxes, buttons with required actions, add and remove entry buttons, and the scrollbar, drawn by Callum K.](media/figures/fig10-ui-component-key.png)

The complexity of interfaces, as discussed by Badashian et al. (2008), suggests that consistency is a fundamental principle that enables users to recognise patterns and navigate interactive systems effectively. Clear terminology and adherence to established design standards facilitate rapid learning, thereby reducing the time and effort required for user training.

The inspiration behind the **Main Menu** was derived from the BNU events page. As per the user stories, an interactive page was necessary to get right, and if it works for one reputable source, then it should work for us. With the sketch of the BCPA interface, see **Figure 10** showcasing the visual clues so the reader can understand the navigation process.

![**Figure 11.** Login, account creation and email verification screens for the consumer, drawn by Callum K.](media/figures/fig11-ui-login-registration.png)

The creative decisions behind the **Login Page** were that it was intuitive and simple.

<u>Consumers</u> (Users, Agents, Venue Managers), all must create an account per the User Story as this way we can accurately store the sales of tickets, digital receipts and such connected under one individual; the account owner.

![**Figure 12.** Ticket event screens: seat selection, confirming details, payment and thank you, drawn by Callum K.](media/figures/fig12-ui-ticket-event-booking.png)

**Ticket Purchase** challenged the interactivity implementation as I had to factor a way to not overload the user but also at the same time fulfil the criteria.

The page displays for a <u>User</u> and gives a vertical column for the number of tickets for x individual, and clickable seat chart.

Promotional sales are implied within the sketch and would apply details to the final price and the designated column in reality.

![**Figure 13.** Venue manager main menu, with the edit controls and the add new event button that lead into the Event Editor, drawn by Callum K.](media/figures/fig13-ui-venue-manager-menu.png)

![**Figure 14.** Event Editor screens for the venue manager: seat count, core details, agent contacts, sales agreements, promotion-based seats and save confirmation, drawn by Callum K.](media/figures/fig14-ui-event-editor.png)

The **Event Editor** is a detailed sketch showcasing the intrinsic process at which a <u>Venue Manager</u> controls the metadata and financials of the organisation. As per my work experience in office environments, contractual agreements were both stored physically and digitally: essentially creating a profile linking one individual to another individual or mass-group. In this example _<u>Agents</u>_ lead into _<u>Sales Agreements</u>_.

![**Figure 15.** Event and show statistics screens for the agent, drawn by Callum K.](media/figures/fig15-ui-event-statistics.png)

The **Event Statistics** is an oversimplified design which the events **only** relevant to the <u>Agent</u> individual. The **Main Menu** page exposes access for Agents where they can see the live metrics and statistics for events/shows being hosted. Financials can be seen as a combination / generalisation or can be individualised via clicking the Event of their choice. Presented “Lorem ipsum” could entail ‘Click interaction (Engagement)’, ’Senior Tickets Sold’, but as there are too many variables, it was best interest to opt for simplicity.

The overall point of entry for the User Interface had been tailored in-mind with devices like Desktops, Tablets and Electronic Point of Sale.

# Project Management

Discuss in this section briefly how your group managed the project. Give outlines of the project meetings that took place, where possible, including a summary of the minutes of each meeting. Also include a timeline of the events representing the stages of the modelling process, along with the outcome of each stage.

You should also include in this section a table describing:

- The overall percentage of the contribution of each of the group members
- A summarised description of the activities carried out by each member

(This part will contribute to the 2000 words limit).

The use of GitHub Issues allowed us the team to delegate tasks to members equally. Utilising GitHub Actions enabled us for collaborative implementations and appropriate version control. The Agile Methodology best suited our approach from the beginning as meeting and peer reviewing opportunities got held every Monday and Tuesday during the academic week. If unforeseen events occurred, we would refer to online textual communications via WhatsApp. In a case study produced by U. K. Kudikyala and U. N. Dulhare (2015), student projects had commonly suffered from late starts and insufficient team communications, which our fixed bi-weekly meets and iterative revisions were oriented to counteract.

Upon planning, the team had coordinated and researched in their relevant areas as delegated by Ionut. At the design stage of the methodology:

- (25%) **Ionut** was self-assigned to generate the <u>Individual Use Case Diagrams</u>.
- (25%) **Illia** was assigned to the <u>Class Diagrams</u>.
- (25%) **Abdullah** was assigned to the <u>Consolidated Diagram</u>.
- (25%) **Callum** was assigned to the <u>System Behaviour Modelling</u>.

Developing the interactive and automatic seat choice, it was modelled as part of Abdullah's diagram, and Callum's interface sketch as to detail the specifics of seat selection whilst including card payment and ticket generation in purchase process.

Callum's UI Design was challenged by Illia and Ionut as the initial sketch had depicted a tough visual understanding for behaviour of what each element did. Callum revisited this and updated the entire Figma Project to follow the keys seen in **Figure 10**.

Ionut's independent model agreed on seat specialisations but disagreed with splitting show selection into search by date, view upcoming events, and search show while making a payment change. Illia did not agree with the change in payment matching Abdullah.

The agent model generated by Abdullah sells for the customer while containing the reviewal of sales and seat allocation. Ionut's diagram mostly agreed with Abdullah's only removing the allocated seat goal and naming reviewal of sales to a simpler View Sales. Illia revised the purchase path reused by the agent.

The venue manager model generated by Abdullah CRUD events and shows as one goal unlike Ionut's model which schedules and reschedules a performance while event and show being specific types of performances. Ionut created Add Event as a use case which Illia removed because scheduling or rescheduling a performance already covers event or show creation while adding cancel performance as well.

# Conclusion

In this section, you conclude the report giving a critical assessment of your work, including areas where you felt went well and those that did not. Using the space here to summarise the work, highlighting in particular any parts that you consider to be an achievement in this project.

You can also provide an outline of any future steps that may arise from this work, or any novel ideas that could provide the ground for future work.

(This part will contribute to the 2000 words limit).

In the future we would rely heavier on the Github project management timeline, and reduce the duplication of work made evident by increasing peer review quality. Having a clearer definition of done for the individual and team would reduce revisions significantly. These changes would reduce the complexity of team work.

# References

Include your reference here (if any). Preferably you should have a few (5-20), to indicate that you have performed some literature and/or technology review to provide the basis for your project work. Use the Harvard referencing style.

Don’t forget to “cite” your references within the body of the report preceding this section. Otherwise, there is no point including them here.

ArgoUML (no date) ArgoUML. Available at: <https://argouml-tigris-org.github.io/tigris/argouml/> (Accessed: 30 November 2026).

Badashian, A.S., Mahdavi, M., Pourshirmohammadi, A. and Nejad, M.M. (2008) ‘Fundamental Usability Guidelines for User Interface Design’, 2008 International Conference on Computational Sciences and Its Applications. Perugia: IEEE, pp. 106–113. Available at: <https://doi.org/10.1109/ICCSA.2008.45>.

Booch, G., Rumbaugh, J. and Jacobson, I. (2005) The Unified Modeling Language User Guide. 2nd edn. Boston, MA: Addison-Wesley.

Figma, 2026. Figma: the collaborative interface design tool. [online] Available at: <https://www.figma.com/> (Accessed 9 November 2026).

Fowler, M. (2004) UML Distilled: A Brief Guide to the Standard Object Modeling Language. 3rd edn. Boston, MA: Addison-Wesley.

GitHub Repo, 2026. GitHub Repo [online] Available at: <https://github.com/COM5020-Object-Oriented-Analysis/Object-Oriented-Analysis-and-Design> (Accessed 30 November 2026).

Larman, C. (2004) Applying UML and Patterns: An Introduction to Object-Oriented Analysis and Design and Iterative Development. 3rd edn. Upper Saddle River, NJ: Prentice Hall.

Object Management Group (OMG) (2017) OMG Unified Modeling Language (OMG UML), Version 2.5.1. Available at: <https://www.omg.org/spec/UML/2.5.1/> (Accessed: 30 November 2026).

U. K. Kudikyala and U. N. Dulhare (2015) ‘Using Scrum and Wikis to manage student major projects’, 2015 IEEE 3rd International Conference on MOOCs, Innovation and Technology in Education (MITE), pp. 15–20. Available at: <https://doi.org/10.1109/MITE.2015.7375279>.
