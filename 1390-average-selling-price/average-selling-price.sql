# Write your MySQL query statement below
SELECT pr.product_id ,
ROUND(
    IFNULL(
        sum(pr.price *uni.units)/SUM(uni.units),0

    ),2
     
)AS average_price
FROM Prices pr
LEFT JOIN UnitsSold uni
ON (pr.product_id=uni.product_id)
AND
uni.purchase_date BETWEEN pr.start_date AND pr.end_date
GROUP BY product_id;





