**Job Portal Web Application**
```
A full-stack Java Servlet + JSP + Hibernate + PostgreSQL based Job Portal.
It includes Admin, Employer, and Job Seeker modules with complete job posting, approval, and application functionality.

**Features**
-> Admin
Login (hardcoded admin credentials)
View all Employers
Add Employer (register employer on behalf of them)
View all Job Seekers
Manage job postings:
Approve job
Reject job

-> Employer
Login (added by admin)
Add/Update company profile
Post jobs (default status = PENDING)
View all posted jobs
View applicants for each job

-> Job Seeker
Register
Login
View all Approved Jobs
View Job Details
Apply for Jobs (can apply only once)
View all submitted applications


src/
 ├── main/
 │    ├── java/
 │    │    ├── controller/      -> Servlets
 │    │    ├── dao/             -> Hibernate DB logic
 │    │    ├── entity/          -> JPA Entities (User, Company, Job, Application)
 │    │    └── util/            -> JPAUtil (EntityManagerFactory)
 │    │
 │    ├── resources/
 │    │    └── META-INF/
 │    │         └── persistence.xml
 │    │
 │    └── webapp/
 │         ├── admin/           -> Admin JSPs
 │         ├── employer/        -> Employer JSPs
 │         ├── jobseeker/       -> Job Seeker JSPs
 │         ├── css/             -> (Optional) Styles
 │         └── index.jsp        -> Home page
 │
 └── pom.xml

```
