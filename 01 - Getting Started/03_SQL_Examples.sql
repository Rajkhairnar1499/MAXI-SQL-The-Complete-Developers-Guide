/*
===============================================================================
                    ALL ABOUT SQL — LEARNING REPOSITORY
===============================================================================

SECTION 01: INTRODUCTION
TOPIC: WHAT IS SQL?

Learning Objective:
Understand SQL, its purpose, capabilities and role in relational databases.

===============================================================================
*/


/*
===============================================================================
01. WHAT IS SQL?
===============================================================================

DEFINITION:

SQL stands for Structured Query Language.

It is a standard language used to communicate with relational database
management systems (RDBMS).

We use SQL to:

1. Retrieve data from databases.
2. Insert new records.
3. Update existing records.
4. Delete records.
5. Create and manage database structures.

CORE IDEA:

SQL is the language.
RDBMS is the software that manages the database.

Examples of RDBMS:
- MySQL
- PostgreSQL
- Oracle Database
- Microsoft SQL Server

===============================================================================
*/


/*
===============================================================================
02. BASIC SQL QUERY
===============================================================================

CONCEPT:

The SELECT statement retrieves data from a database table.

SYNTAX:

SELECT column_name
FROM table_name;

EXAMPLE:

Assume we have an employees table containing employee information.

*/

SELECT * FROM employees;

/*
EXPLANATION:

SELECT:
    Specifies which columns we want to retrieve.

*:
    Represents all columns.

FROM:
    Specifies the table from which data should be retrieved.

EXPECTED RESULT:

+----+------------+--------+
| id | name       | salary |
+----+------------+--------+
|  1 | Shubham    | 25000  |
|  2 | Rahul      | 30000  |
|  3 | Amit       | 35000  |
+----+------------+--------+

IMPORTANT:

SELECT * retrieves all columns.

In production applications, prefer selecting only the columns
your application actually needs.

INTERVIEW INSIGHT:

Be prepared to explain the difference between SELECT *
and selecting specific columns.

===============================================================================
*/


/*
===============================================================================
03. QUICK REVISION
===============================================================================

1. SQL = Structured Query Language.
2. SQL is a language, not a database.
3. RDBMS manages relational data.
4. SELECT retrieves records.
5. FROM identifies the source table.

===============================================================================
*/


/*
===============================================================================
                    END OF TOPIC
===============================================================================
*/