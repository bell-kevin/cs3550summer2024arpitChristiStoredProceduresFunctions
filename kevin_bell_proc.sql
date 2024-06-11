-- While Loop
SELECT SUM(budget) FROM project;

WHILE ((SELECT SUM(budget) FROM project) < 500000)
BEGIN
    PRINT 'here';
    UPDATE project
    SET budget = budget * 1.1;
    IF((SELECT MAX(budget) FROM project) > 240000)
        BREAK;
    ELSE
        CONTINUE;
END;

SELECT sum(budget) FROM project;

--Try-catch
