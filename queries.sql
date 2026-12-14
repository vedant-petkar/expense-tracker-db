.print '--- All expenses ---'
SELECT e.id, c.name AS category, e.amount, e.description, e.expense_date
FROM expenses e
JOIN categories c ON c.id = e.category_id
ORDER BY e.expense_date;

.print ''
.print '--- Total spent per category ---'
SELECT c.name AS category, SUM(e.amount) AS total
FROM expenses e
JOIN categories c ON c.id = e.category_id
GROUP BY c.name
ORDER BY total DESC;

.print ''
.print '--- Total spent per month ---'
SELECT strftime('%Y-%m', expense_date) AS month, SUM(amount) AS total
FROM expenses
GROUP BY month
ORDER BY month;

.print ''
.print '--- Top 3 biggest expenses ---'
SELECT description, amount
FROM expenses
ORDER BY amount DESC
LIMIT 3;