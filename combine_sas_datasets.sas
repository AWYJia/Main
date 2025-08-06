/* SAS Script to Combine Two Datasets */

/* Method 1: Concatenation (Stacking) - Appending datasets vertically */
/* This is useful when datasets have the same variables but different observations */

/* Create sample dataset 1 */
data dataset1;
    input id name $ age;
    datalines;
    1 John 25
    2 Mary 30
    3 Bob 35
    ;
run;

/* Create sample dataset 2 */
data dataset2;
    input id name $ age;
    datalines;
    4 Alice 28
    5 Tom 32
    6 Sarah 29
    ;
run;

/* Method 1a: Using SET statement for concatenation */
data combined_concatenated;
    set dataset1 dataset2;
run;

/* Method 1b: Using PROC APPEND */
proc append base=combined_append data=dataset1;
run;
proc append base=combined_append data=dataset2;
run;

/* Method 2: Merging datasets horizontally */
/* Create dataset with additional variables */
data dataset1_extended;
    input id name $ age salary;
    datalines;
    1 John 25 50000
    2 Mary 30 60000
    3 Bob 35 55000
    ;
run;

data dataset2_extended;
    input id department $ location $;
    datalines;
    1 IT New York
    2 HR Boston
    3 IT Chicago
    ;
run;

/* Method 2a: One-to-one merge (when datasets have same number of observations in same order) */
data merged_one_to_one;
    merge dataset1_extended dataset2_extended;
    by id;
run;

/* Method 2b: One-to-many merge (when one dataset has multiple observations per ID) */
data dataset2_multiple;
    input id project $ hours;
    datalines;
    1 ProjectA 40
    1 ProjectB 20
    2 ProjectC 35
    3 ProjectA 30
    ;
run;

data merged_one_to_many;
    merge dataset1_extended dataset2_multiple;
    by id;
run;

/* Method 3: SQL-style joins using PROC SQL */
/* Inner join - only matching records */
proc sql;
    create table inner_join as
    select a.*, b.department, b.location
    from dataset1_extended a
    inner join dataset2_extended b
    on a.id = b.id;
quit;

/* Left join - all records from first dataset */
proc sql;
    create table left_join as
    select a.*, b.department, b.location
    from dataset1_extended a
    left join dataset2_extended b
    on a.id = b.id;
quit;

/* Right join - all records from second dataset */
proc sql;
    create table right_join as
    select a.*, b.department, b.location
    from dataset1_extended a
    right join dataset2_extended b
    on a.id = b.id;
quit;

/* Full outer join - all records from both datasets */
proc sql;
    create table full_join as
    select a.*, b.department, b.location
    from dataset1_extended a
    full join dataset2_extended b
    on a.id = b.id;
quit;

/* Method 4: Using DATA step with hash objects for large datasets */
data merged_hash;
    if _n_=1 then do;
        declare hash h(dataset: 'dataset2_extended');
        h.definekey('id');
        h.definedata('department', 'location');
        h.definedone();
    end;
    
    set dataset1_extended;
    if h.find()=0 then output;
    else do;
        department = '';
        location = '';
        output;
    end;
run;

/* Method 5: Using PROC COMPARE to check for differences before combining */
proc compare base=dataset1 compare=dataset2;
run;

/* Method 6: Conditional combining based on criteria */
data conditional_combine;
    set dataset1_extended;
    if age > 30 then set dataset2_extended;
    else do;
        department = 'Young';
        location = 'Unknown';
    end;
run;

/* Print results for verification */
proc print data=combined_concatenated;
    title "Concatenated Dataset";
run;

proc print data=merged_one_to_one;
    title "One-to-One Merged Dataset";
run;

proc print data=inner_join;
    title "Inner Join Result";
run;

/* Clean up temporary datasets */
proc datasets lib=work;
    delete combined_append merged_one_to_many merged_one_to_many 
           left_join right_join full_join merged_hash conditional_combine;
quit;