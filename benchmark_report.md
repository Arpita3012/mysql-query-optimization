# MySQL Query Optimization Benchmark Report

## Environment
- Operating System: macOS
- Database: MySQL Community Server
- Tool: MySQL Workbench

## Dataset
- Database: reporting_db
- Table: orders
- Total Rows: 115600

## Original Query Analysis
- Execution Time: ~0.064 seconds
- Observations:
  - Full table scan detected
  - No suitable index available
  - High number of rows examined
  - Slower aggregation and sorting

## Optimization Steps
1. Analyzed query using EXPLAIN ANALYZE
2. Identified missing indexes on filter and grouping columns
3. Created a composite index on (status, created_at, user_id)
4. Rewrote WHERE clause for better index utilization

## Optimized Query Performance
- Execution Time: ~0.0020 seconds
- Improvements Observed:
  - Index scan used instead of full table scan
  - Fewer rows examined
  - Faster GROUP BY and ORDER BY execution

## Benchmark Comparison

| Query Version | Execution Time |
|--------------|----------------|
| Original     | ~0.064 seconds  |
| Optimized    | ~0.0020 seconds  |

## Conclusion
The query optimization significantly improved performance by introducing
appropriate indexing and refining query structure. This demonstrates effective
MySQL performance tuning for reporting workloads involving large datasets.
