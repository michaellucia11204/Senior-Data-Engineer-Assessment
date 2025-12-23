WITH latest_redemptions AS (
  SELECT
    rbd.redemptionDate,
    rbd.redemptionCount,
    rbd.createDateTime,
    ROW_NUMBER() OVER (
      PARTITION BY rbd.redemptionDate
      ORDER BY rbd.createDateTime DESC
    ) AS rn
  FROM `raje-255408.b.tblRedemptions-ByDay` rbd
  JOIN `raje-255408.b.tblRetailers` r
    ON rbd.retailerId = r.id
  WHERE r.retailerName = 'ABC Store'
    AND rbd.redemptionDate BETWEEN '2023-10-30' AND '2023-11-05'
)
SELECT
  redemptionDate,
  redemptionCount,
  createDateTime
FROM latest_redemptions
WHERE rn = 1
ORDER BY redemptionDate;
