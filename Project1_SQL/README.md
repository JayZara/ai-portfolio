# What do data analyst job ads ask for, and pay?

I used SQL to answer 5 questions about 2023 job ads.

**Data:** Luke Barousse's 2023 job ads
**Queries:** [project1-sql.sql](project1-sql.sql)

## Findings

1. **Skills:** SQL is the most common skill in Data Analyst ads, followed by Excel and SAS
2. **Highest-paying job title:** Senior Data Scientist had the highest average salary, averaging $154k+
3. **Entry-level jobs in Australia:** The job ads had 0 entry level jobs in Australia where it was searching for keywords such as 'Entry', 'Associate' and 'Junior'
4. **Remote jobs:** There were 1254 full remote jobs in comparison to 8594 jobs that weren't. The fully remote jobs had a higher average yearly salary compared to jobs requiring you to be on site or hybrid work style by a small margin. $94,453 being the average for fully remote compared to $93691 being not fully remote.
5. **Top-paying companies:** The top-paying companies include Mantys as the top followed by ЛАНИТ and Torc Robotics. However, these findings are skewed because from what we know there is a single job ad posted which skews the average.

## What I learnt

- A process going about certain questions, by breaking it down one by one and line by line.
- Using GROUP BY more often which helps me gain a better understanding
- Applying aggregates(AVG,COUNT) to certain parts of questions/statements
- Proper understanding of LEFT JOINS especially when joining multiple tables in one query
