/* Simple SAS Script to Combine Two Datasets */

/* Example 1: Concatenation (Stacking) - When datasets have same variables */
/* Use this when you want to add more observations to existing data */

/* Create first dataset */
data employees_2022;
    input id name $ department $ salary;
    datalines;
    1 John IT 50000
    2 Mary HR 45000
    3 Bob IT 55000
    ;
run;

/* Create second dataset */
data employees_2023;
    input id name $ department $ salary;
    datalines;
    4 Alice IT 52000
    5 Tom HR 47000
    6 Sarah IT 56000
    ;
run;

/* Combine by stacking (concatenation) */
data all_employees;
    set employees_2022 employees_2023;
run;

/* Example 2: Merging (Joining) - When datasets have different variables */
/* Use this when you want to combine variables from different datasets */

/* Employee information */
data employee_info;
    input id name $ age;
    datalines;
    1 John 25
    2 Mary 30
    3 Bob 35
    4 Alice 28
    ;
run;

/* Employee salary information */
data employee_salary;
    input id salary department $;
    datalines;
    1 50000 IT
    2 45000 HR
    3 55000 IT
    4 52000 IT
    ;
run;

/* Merge datasets by ID */
data employee_combined;
    merge employee_info employee_salary;
    by id;
run;

/* Example 3: Using PROC SQL for more complex joins */
proc sql;
    /* Inner join - only matching records */
    create table inner_join as
    select a.*, b.salary, b.department
    from employee_info a
    inner join employee_salary b
    on a.id = b.id;
    
    /* Left join - all records from first dataset */
    create table left_join as
    select a.*, b.salary, b.department
    from employee_info a
    left join employee_salary b
    on a.id = b.id;
quit;

/* Print results to verify */
proc print data=all_employees;
    title "All Employees (Concatenated)";
run;

proc print data=employee_combined;
    title "Employee Information Combined (Merged)";
run;

proc print data=inner_join;
    title "Inner Join Result";
run;