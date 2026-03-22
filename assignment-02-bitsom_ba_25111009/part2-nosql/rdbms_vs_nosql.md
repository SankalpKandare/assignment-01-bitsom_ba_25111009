# RDBMS vs NoSQL — Part 2

## Database Recommendation

For a healthcare startup building a patient management system, I would recommend **MySQL (RDBMS)** as the primary database — with an important caveat for the fraud detection module.

Healthcare data is among the most sensitive and regulated data in existence. Patient records, diagnoses, prescriptions, and treatment histories must be accurate, consistent, and never partially written. This is exactly what **ACID (Atomicity, Consistency, Isolation, Durability)** guarantees. Consider a transaction that updates a patient's medication dosage: either the full update commits successfully, or it rolls back entirely. There is no acceptable middle state. MySQL enforces this rigorously.

MongoDB, by contrast, follows a **BASE (Basically Available, Soft state, Eventually consistent)** model. While MongoDB has improved its ACID compliance at the document level, multi-document transactions are still more complex and less battle-tested than relational transactions. In a healthcare setting, eventual consistency is not an option — a doctor viewing stale data could make a life-threatening decision.

The **CAP theorem** states that a distributed system can guarantee only two of three properties: Consistency, Availability, and Partition Tolerance. MySQL prioritizes **CP** (Consistency + Partition Tolerance), which aligns perfectly with healthcare requirements. MongoDB, optimized for availability and scale, leans toward **AP**, which is a better fit for social media or e-commerce — not medical records.

**Would the answer change for a fraud detection module?**
Yes, partially. Fraud detection requires analyzing large volumes of unstructured behavioral data, event logs, and transaction patterns in real time. This is a workload where MongoDB or a time-series database excels — flexible schema, fast writes, and horizontal scaling. A recommended architecture would be: MySQL for core patient records (OLTP), and MongoDB or a dedicated analytics store for the fraud detection pipeline. This hybrid approach gives consistency where it matters and flexibility where it helps.
