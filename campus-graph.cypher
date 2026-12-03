// ST1521 GADS CA1 - Smart Campus Learning & Career Network
// Six uniqueness constraints, six node imports and five relationship imports.

// B1 - Uniqueness constraints
CREATE CONSTRAINT IF NOT EXISTS
FOR (n:Student) REQUIRE n.studentId IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS
FOR (n:Module) REQUIRE n.moduleCode IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS
FOR (n:Skill) REQUIRE n.skillId IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS
FOR (n:Event) REQUIRE n.eventId IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS
FOR (n:IndustryPartner) REQUIRE n.partnerId IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS
FOR (n:Project) REQUIRE n.projectId IS UNIQUE;

// B2 - CSV imports

// 1. Student
LOAD CSV WITH HEADERS FROM 'file:///students.csv' AS row
MERGE (s:Student {studentId: row.studentId})
SET s.name = row.name,
    s.diploma = row.diploma,
    s.yearOfStudy = toInteger(row.yearOfStudy);

// 2. Module
LOAD CSV WITH HEADERS FROM 'file:///modules.csv' AS row
MERGE (m:Module {moduleCode: row.moduleCode})
SET m.moduleName = row.moduleName,
    m.creditUnits = toInteger(row.creditUnits);

// 3. Skill
LOAD CSV WITH HEADERS FROM 'file:///skills.csv' AS row
MERGE (s:Skill {skillId: row.skillId})
SET s.skillName = row.skillName,
    s.skillCategory = row.skillCategory;

// 4. Event
LOAD CSV WITH HEADERS FROM 'file:///events.csv' AS row
MERGE (e:Event {eventId: row.eventId})
SET e.eventName = row.eventName;

// 5. IndustryPartner
LOAD CSV WITH HEADERS FROM 'file:///industry_partners.csv' AS row
MERGE (p:IndustryPartner {partnerId: row.partnerId})
SET p.partnerName = row.partnerName,
    p.industry = row.industry;

// 6. Project
LOAD CSV WITH HEADERS FROM 'file:///projects.csv' AS row
MERGE (p:Project {projectId: row.projectId})
SET p.projectName = row.projectName,
    p.partnerId = row.partnerId;

// 7. ENROLLED_IN
LOAD CSV WITH HEADERS FROM 'file:///student_modules.csv' AS row
MATCH (s:Student {studentId: row.studentId})
MATCH (m:Module {moduleCode: row.moduleCode})
MERGE (s)-[e:ENROLLED_IN {semester: row.semester}]->(m)
SET e.grade = row.grade;

// 8. TEACHES
LOAD CSV WITH HEADERS FROM 'file:///module_skills.csv' AS row
MATCH (m:Module {moduleCode: row.moduleCode})
MATCH (s:Skill {skillId: row.skillId})
MERGE (m)-[:TEACHES]->(s);

// 9. PARTICIPATED_IN
LOAD CSV WITH HEADERS FROM 'file:///event_participation.csv' AS row
MATCH (s:Student {studentId: row.studentId})
MATCH (e:Event {eventId: row.eventId})
MERGE (s)-[p:PARTICIPATED_IN]->(e)
SET p.role = row.role;

// 10. SUPPORTS
LOAD CSV WITH HEADERS FROM 'file:///event_support.csv' AS row
MATCH (p:IndustryPartner {partnerId: row.partnerId})
MATCH (e:Event {eventId: row.eventId})
MERGE (p)-[:SUPPORTS]->(e);

// 11. REQUIRES
LOAD CSV WITH HEADERS FROM 'file:///project_skills.csv' AS row
MATCH (p:Project {projectId: row.projectId})
MATCH (s:Skill {skillId: row.skillId})
MERGE (p)-[:REQUIRES]->(s);
