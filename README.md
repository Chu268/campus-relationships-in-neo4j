# Campus Relationships in Neo4j

A graph model for exploring how students, modules, skills, projects, events, and industry partners connect in a campus learning and career network.

## What the script builds

[campus-graph.cypher](campus-graph.cypher) defines uniqueness constraints for six node types and imports relationships including module enrolment, skills taught by modules, event participation, partner support, and skills required by projects. Keeping these links explicit lets a query move from a module to the skills it teaches and on to projects that need them.

## Run the import

1. Open a fresh local Neo4j database. Place the corresponding coursework CSVs in its configured import folder so the script's `file:///` paths resolve.
2. Run the statements in order: constraints, node imports, then relationship imports.
3. Check that the graph loaded by running:

   ```cypher
   MATCH ()-[r]->()
   RETURN type(r) AS relationship, count(*) AS total
   ORDER BY relationship;
   ```

The CSVs are separate from the repository. The script shows the filenames and column names needed to reproduce the import.

## Project report

The [campus graph report](campus-graph-report.docx) documents the modelling decisions and includes graph visualisations.
