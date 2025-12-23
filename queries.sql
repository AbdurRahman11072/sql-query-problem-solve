--join--
SELECT
  b.booking_id,
  u.name AS customer_name,
  v.vehicle_name,
  b.start_date,
  b.end_date,
  b.booking_status,
  b.total_cost
FROM
  bookings b
  INNER JOIN users u ON b.user_id = u.user_id
  INNER JOIN vehicles v ON b.vehicle_id = v.vehicle_id;

--2
SELECT
  *
FROM
  vehicles v
WHERE
  NOT EXISTS (
    SELECT
      *
    FROM
      bookings b
    WHERE
      b.vehicle_id = v.vehicle_id
  )

  --3
SELECT
  *
FROM
  vehicles
WHERE
  type = 'car'
  AND availability_status = 'available'

  --4
SELECT
  v.vehicle_id,
  v.vehicle_name,
  v.type,
  count(b.booking_id) AS total_booking
FROM
  vehicles v
  INNER JOIN bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY
  v.vehicle_id,
  v.vehicle_name,
  v.type
HAVING
  count(b.booking_id) > 2
