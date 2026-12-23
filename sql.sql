SELECT
  order_id,
  CASE
    WHEN (
      total_amount >=(
        SELECT
          avg(total_amount)
        FROM
          order_details
      )
    ) THEN "AboveAverage"
    ELSE "below Average"
  END AS order_valuse_tag
FROM
  order_details
