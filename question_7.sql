WITH ranked_redemptions AS (
  SELECT
    r.retailerName,
    d.redemptionDate,
    d.redemptionCount,
    d.createDateTime,
    ROW_NUMBER() OVER (
      PARTITION BY d.redemptionDate
      ORDER BY d.createDateTime DESC
    ) AS rn
  FROM `project.dataset.tblRedemptions-ByDay` d
  JOIN `project.dataset.tblRetailers` r
    ON d.retailerId = r.id
  WHERE r.retailerName = 'ABC Store'
    AND d.redemptionDate BETWEEN '2023-10-30' AND '2023-11-05'
)

SELECT
  redemptionDate,
  redemptionCount
FROM ranked_redemptions
WHERE rn = 1
ORDER BY redemptionDate;
