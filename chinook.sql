--#01 | Liste todos os clientes que não estão nos EUA, exibindo CustomerId, nome completo e país.
SELECT customer_id,
       concat(first_name, ' ', last_name) AS customer_fullname,
       country
FROM customer
WHERE country <> 'USA' 


--#02 | Liste todos os clientes do Brasil.
SELECT customer_id,
      concat(first_name, ' ', last_name) AS customer_fullname,
      country
FROM customer WHERE country = 'Brazil' 
  

--#03 | Liste todos os Employees que são Sales Agents.
SELECT employee_id,
      concat(first_name, ' ', last_name) AS sales_agent_fullname,
      title
FROM employee WHERE title = 'Sales Support Agent' 
  

--#04 | Liste todos os países únicos de faturamento presentes na tabela Invoice.
SELECT DISTINCT billing_country
FROM invoice 
  

--#05 | Liste todas as Invoices de clientes do Brasil, exibindo: nome completo do cliente, InvoiceId, data da invoice e billing country.
SELECT c.customer_id,
      concat(c.first_name, ' ', c.last_name) AS customer_fullname,
      i.invoice_id,
      i.invoice_date,
      i.billing_country
FROM invoice i
INNER JOIN customer c ON i.customer_id = c.customer_id WHERE c.country = 'Brazil' 
  

  --#06 | Liste todas as Invoices associadas a cada Sales Agent, incluindo o nome completo do agente.
SELECT i.invoice_id,
      concat(e.first_name, ' ', e.last_name) AS sales_agent_fullname
FROM invoice i
INNER JOIN customer c ON i.customer_id = c.customer_id
INNER JOIN employee e ON c.support_rep_id = e.employee_id 
  

--#07 | Liste todas as invoices exibindo: Total da invoice, Nome do cliente, Pais, Nome do Sales Agent
SELECT i.invoice_id,
      i.total,
      concat(c.first_name, ' ', c.last_name) AS customer_fullname,
      c.country,
      concat(e.first_name, ' ', e.last_name) AS sales_agent_fullname
FROM invoice i
INNER JOIN customer c ON i.customer_id = c.customer_id
INNER JOIN employee e ON c.support_rep_id = e.employee_id 
 

--#08 | Liste todas as invoice lines incluindo o nome da track.
SELECT il.invoice_line_id,
      t.name AS track_name
FROM invoice_line il
INNER JOIN track t ON il.track_id = t.track_id 


--#09 | Liste todas as invoice lines incluindo: Nome da track e Nome do artista
SELECT il.invoice_line_id,
      t.name AS track_name,
      a2.name AS artist_name
FROM invoice_line il
INNER JOIN track t ON il.track_id = t.track_id
INNER JOIN album a ON t.album_id = a.album_id
INNER JOIN artist a2 ON a.artist_id = a2.artist_id 
  

--#10 | Quantas invoices existem por país?
SELECT billing_country,
       COUNT(*) AS total_invoices
FROM invoice
GROUP BY billing_country
ORDER BY total_invoices DESC 


--#11 | Quantas invoice lines existem por invoice?
SELECT invoice_id,
       COUNT(*)AS total_invoice_line
FROM invoice_line
GROUP BY invoice_id
ORDER BY invoice_id 


--#12 | Liste todas as invoices incluindo o número de line items em cada uma.
SELECT i.invoice_id,
       i.invoice_date,
       i.total,
       COUNT(il.invoice_line_id) AS total_line_items
FROM invoice i
LEFT JOIN invoice_line il ON i.invoice_id = il.invoice_id
GROUP BY i.invoice_id,
         i.invoice_date,
         i.total
ORDER BY i.invoice_id;


--#13 | Mostre o total de tracks existentes em cada playlist (incluir nome da playlist).
SELECT p.name AS playlist,
       COUNT(*) AS total_tracks
FROM playlist_track pt
INNER JOIN playlist p ON pt.playlist_id = p.playlist_id
GROUP BY p.name
ORDER BY total_tracks DESC;


--#14 | Liste todas as tracks exibindo: Nome da track, Nome do álbum, Media type, Gênero (Não exibir IDs)
SELECT t.name AS track_name,
       a.title AS album_title,
       mt.name AS media_type,
       g.name AS genre
FROM track t
INNER JOIN album a ON t.album_id = a.album_id
INNER JOIN genre g ON t.genre_id = g.genre_id
INNER JOIN media_type mt ON t.media_type_id = mt.media_type_id 


--#15 | Quantas invoices foram emitidas em 2009 e 2011? Qual o total de vendas para cada ano?
SELECT EXTRACT(YEAR
               FROM invoice_date) AS invoice_year,
       COUNT(*) AS total_invoices,
       SUM(total) AS total_sales
FROM invoice
WHERE invoice_date >= '2009-01-01'
  AND invoice_date < '2012-01-01'
GROUP BY invoice_year
ORDER BY invoice_year;


--#16 | Mostre o total de vendas realizadas por cada Sales Agent.
SELECT e.employee_id,
       concat(e.first_name, ' ', e.last_name) AS sales_agent_fullname,
       COUNT (i.invoice_id) AS invoice_total,
             SUM(i.total) AS sales_total
FROM employee e
INNER JOIN customer c ON e.employee_id = c.support_rep_id
INNER JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY sales_agent_fullname,
         e.employee_id 

         
--#17 | Crie um ranking de Sales Agents por vendas:
 --Por ano
SELECT EXTRACT(YEAR
               FROM i.invoice_date) AS YEAR,
       concat(e.first_name, ' ', e.last_name) AS sales_agent_fullname,
       SUM(i.total) AS sales_total,
       RANK() OVER (PARTITION BY EXTRACT(YEAR
                                         FROM i.invoice_date)
                    ORDER BY SUM(i.total) DESC) AS sales_rank
FROM employee e
INNER JOIN customer c ON e.employee_id = c.support_rep_id
INNER JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY YEAR,
         e.employee_id,
         e.first_name,
         e.last_name
ORDER BY YEAR,
         sales_rank;

--por total geral
SELECT concat(e.first_name, ' ', e.last_name) AS sales_agent_fullname,
       SUM(i.total) AS sales_total,
       RANK() OVER (
                    ORDER BY SUM(i.total) DESC) AS sales_rank
FROM employee e
INNER JOIN customer c ON e.employee_id = c.support_rep_id
INNER JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY e.employee_id,
         e.first_name,
         e.last_name
ORDER BY sales_rank;


--#18 | Qual Sales Agent vendeu mais em 2009?
WITH sales_2009 AS
  (SELECT e.employee_id,
          concat(e.first_name, ' ', e.last_name) AS sales_agent,
          SUM(i.total) AS total_sales
   FROM employee e
   INNER JOIN customer c ON e.employee_id = c.support_rep_id
   INNER JOIN invoice i ON c.customer_id = i.customer_id
   WHERE EXTRACT(YEAR
                 FROM i.invoice_date) = 2009
   GROUP BY e.employee_id,
            e.first_name,
            e.last_name)
SELECT *
FROM sales_2009
ORDER BY total_sales DESC
LIMIT 1;


--#19 | Qual Sales Agent vendeu mais em 2010?
WITH sales_2010 AS
  (SELECT e.employee_id,
          concat(e.first_name, ' ', e.last_name) AS sales_agent,
          SUM(i.total) AS total_sales
   FROM employee e
   INNER JOIN customer c ON e.employee_id = c.support_rep_id
   INNER JOIN invoice i ON c.customer_id = i.customer_id
   WHERE EXTRACT(YEAR
                 FROM i.invoice_date) = 2010
   GROUP BY e.employee_id,
            e.first_name,
            e.last_name)
SELECT *
FROM sales_2010
ORDER BY total_sales DESC
LIMIT 1;


--#20 | Qual Sales Agent vendeu mais no total geral?
WITH total_sales AS
  (SELECT e.employee_id,
          concat(e.first_name, ' ', e.last_name) AS sales_agent,
          SUM(i.total) AS total_sales
   FROM employee e
   INNER JOIN customer c ON e.employee_id = c.support_rep_id
   INNER JOIN invoice i ON c.customer_id = i.customer_id
   GROUP BY e.employee_id,
            e.first_name,
            e.last_name)
SELECT *
FROM total_sales
ORDER BY total_sales DESC
LIMIT 1;


--#21 | Quantos clientes estão atribuídos a cada Sales Agent?
SELECT e.employee_id,
       concat(e.first_name, ' ', e.last_name) AS sales_agent,
       COUNT(c.customer_id) AS total_customers
FROM employee e
LEFT JOIN customer c ON e.employee_id = c.support_rep_id
GROUP BY e.employee_id,
         e.first_name,
         e.last_name
ORDER BY total_customers DESC;


--#22 | Total de vendas por país + país que mais gastou
SELECT billing_country,
       SUM(total) AS total_sales
FROM invoice
GROUP BY billing_country
ORDER BY total_sales DESC;


--#23 | Track mais comprada de 2013
SELECT t.name AS track_name,
       SUM(il.quantity) AS total_purchases
FROM invoice_line il
INNER JOIN invoice i ON il.invoice_id = i.invoice_id
INNER JOIN track t ON il.track_id = t.track_id
WHERE EXTRACT(YEAR
              FROM i.invoice_date) = 2013
GROUP BY t.track_id,
         t.name
ORDER BY total_purchases DESC
LIMIT 1;


--#24 | Top 5 tracks mais compradas no geral
SELECT t.name AS track_name,
       SUM(il.quantity) AS total_purchases
FROM invoice_line il
INNER JOIN track t ON il.track_id = t.track_id
GROUP BY t.track_id,
         t.name
ORDER BY total_purchases DESC
LIMIT 5;


--#25 | Top 3 artistas que mais venderam
SELECT a.name AS artist_name,
       SUM(il.quantity) AS total_tracks_sold
FROM invoice_line il
INNER JOIN track t ON il.track_id = t.track_id
INNER JOIN album al ON t.album_id = al.album_id
INNER JOIN artist a ON al.artist_id = a.artist_id
GROUP BY a.artist_id,
         a.name
ORDER BY total_tracks_sold DESC
LIMIT 3;


--#26 | Media Type mais comprado
SELECT mt.name AS media_type,
       SUM(il.quantity) AS total_sold
FROM invoice_line il
INNER JOIN track t ON il.track_id = t.track_id
INNER JOIN media_type mt ON t.media_type_id = mt.media_type_id
GROUP BY mt.media_type_id,
         mt.name
ORDER BY total_sold DESC
LIMIT 1;


--#27 | Número de tracks compradas em invoices que contêm mais de um gênero
WITH multi_genre_invoices AS
  (SELECT il.invoice_id
   FROM invoice_line il
   INNER JOIN track t ON il.track_id = t.track_id
   GROUP BY il.invoice_id
   HAVING COUNT(DISTINCT t.genre_id) > 1)
SELECT SUM(il.quantity) AS total_tracks_sold
FROM invoice_line il
INNER JOIN multi_genre_invoices mgi ON il.invoice_id = mgi.invoice_id;