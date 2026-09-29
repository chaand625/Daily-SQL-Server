SELECT *
FROM (VALUES
    ('Chand', 25),
    ('Asha', 30),
    ('Ravi', 28),
    ('Priya', 27),
    ('Neha', 32),
    ('Arjun', 29),
    ('Meera', 31),
    ('Vikram', 35),
    ('Sneha', 26)) AS t(Name, Age)
WHERE 1=1
    AND Name LIKE '%c%'
    -- AND Age > 28;