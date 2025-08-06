# Combining SAS Datasets

This repository contains SAS scripts demonstrating different methods for combining two SAS datasets.

## Files

- `simple_combine_sas.sas` - Basic examples of combining datasets
- `combine_sas_datasets.sas` - Comprehensive examples with all methods

## Methods for Combining SAS Datasets

### 1. Concatenation (Stacking)
**When to use:** When datasets have the same variables but different observations
**Example:** Combining employee data from different years

```sas
data combined_dataset;
    set dataset1 dataset2;
run;
```

### 2. Merging (Joining)
**When to use:** When datasets have different variables that you want to combine
**Example:** Combining employee information with salary data

```sas
data merged_dataset;
    merge dataset1 dataset2;
    by id;  /* Sort variable */
run;
```

### 3. PROC SQL Joins
**When to use:** For complex joins and when you need SQL-style operations

```sas
proc sql;
    create table joined_dataset as
    select a.*, b.variable1, b.variable2
    from dataset1 a
    inner join dataset2 b
    on a.id = b.id;
quit;
```

## Key Differences

| Method | Use Case | Variables | Observations |
|--------|----------|-----------|--------------|
| Concatenation | Same variables, different observations | Must be identical | Adds more rows |
| Merging | Different variables, same observations | Can be different | Same number of rows |
| SQL Joins | Complex relationships | Can be different | Depends on join type |

## Important Notes

1. **Sorting:** Before merging, ensure datasets are sorted by the BY variable
2. **Variable Names:** Be careful with variable name conflicts
3. **Data Types:** Ensure matching variables have compatible data types
4. **Missing Values:** Consider how to handle missing values in the combined dataset

## Running the Scripts

1. Open SAS Studio or SAS Enterprise Guide
2. Open the `.sas` file
3. Run the script to see the examples in action
4. Check the output to verify the results

## Common Issues and Solutions

- **"BY variables are not properly sorted"**: Sort datasets before merging
- **"Variable has been defined as both character and numeric"**: Ensure consistent data types
- **"The data set WORK.DATASET does not exist"**: Check dataset names and library references