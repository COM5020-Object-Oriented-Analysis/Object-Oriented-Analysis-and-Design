# Consumer UML Use Case Diagram Notes

## The below notes can be best used with vieiwng the seperate pdf file for UML diagram

The consumer use case diagram I constructed represenrs the general interactions between
the consumer and the BCPA Online Ticketing System. The actor in the diagram is the
Consumer, while the system is the BCPA Online Ticketing System. The model built identifies
the functions required for authentication, customer profile verification, event searching,
seat selection, and ticket purchasing.

Payment processing and generation of tickets are both represented as suporting functions
within the ticket-purchacing process.

In this dsign draft, seat holding and releasing can be doccumented within the seat-selection
process to avoud unnecessary complexity in the UML diagram while preserving the requirements
of the system. Also, within the Provide/Verify customer profile use case, consumers are
allowed to verify their personal info, including mailing address, so the system stores info
for future needs.

Automatic seat selection can also associate the process that the consumer will sepcify the
number of desired seats and the price range. The system will propose the best available
seats, to then, which the consumer may accept the selection or modify the criteria or,
switch entirely to interactive seat selection.

## Important Note
There are some more points that need to be discussed some more and also need more emphasising,
as the above notes are a summary, and can be discussed on more.

## Use cases I identified

* Sign in
* Provide/Verify Customer Profile
* View upcoming events
* Search shows by date range
* Select show
* Select seats
  - Interactive Selection (Generalisation)
  - Automatic Selection (Generalisation)
* Purchase Tickets
  - Process credit card payment (Inclusion)
  - Generate Tickets (Inclusion)

## Design Decisions

* The consumer has been modelled as the actor for this individual Use Case
  Diagram.
* The focus of the uml diagram is the interactions between the consumer and BCPA system
* Use cases have been identified and named to reflect the consumers goals, along with
  the systems functionality.
