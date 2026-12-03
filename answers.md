Part 1: DevOps Concepts

Task 1: Problems in the Company's Setup

Problem 1: Slow Deployment

Developers complete features in two weeks, but operations deploys only once every three months. This creates a delay between development and delivery.

DevOps Solution: DevOps uses Continuous Integration and Continuous Delivery (CI/CD) to automate building, testing and deployment. This allows smaller updates to be released more frequently.

Problem 2: Poor Collaboration and Blaming

Developers and operations teams work separately and blame each other when a release fails. There is no shared responsibility.

DevOps Solution: DevOps encourages collaboration, communication and shared responsibility. Both teams work together to identify problems and fix them.

Task 2: Eight Stages of DevOps Lifecycle

Plan – Jira

Code – Git

Build – Maven

Test – JUnit

Release – GitHub

Deploy – Ansible

Operate – Linux

Monitor – Prometheus

Task 3: Five CALMS Pillars

Culture: Team members communicate and help each other instead of blaming one another.

Automation: Use scripts to automate repetitive tasks such as testing and deployment.

Lean: Divide large tasks into smaller tasks and deliver them regularly.

Measurement: Track deployment frequency and failed builds to measure progress.

Sharing: Share knowledge, code and solutions with all team members.

Task 4: DORA Metrics and Three Ways

(a) Four DORA Metrics

Speed Metrics:

Deployment Frequency – How often new code is deployed.

Lead Time for Changes – Time taken for a code change to reach production.

Stability Metrics:

Change Failure Rate – Percentage of deployments that cause failures.

Time to Restore Service – Time required to recover from a service failure.

(b) Three Ways

An automated test that fails a push within minutes – Feedback

A blameless review after an outage – Continual Learning

Releasing small changes every day instead of one big release every quarter – Flow
