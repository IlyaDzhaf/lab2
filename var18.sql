-- №1
SELECT *
FROM public.laboratory
WHERE nomer_laboratory BETWEEN 101 AND 110 
  AND proektnoe_oborudovanie = TRUE 
  AND kolichestvo_mest > 20;

-- №2
SELECT DISTINCT den_nedeli, nomer_pary
FROM public.timetable
WHERE nomer_laboratory = 106;

-- №3
DROP TABLE IF EXISTS public.lab_106_schedule;

CREATE TABLE public.lab_106_schedule AS
SELECT *
FROM public.timetable
WHERE nomer_laboratory = 106;

-- №4
INSERT INTO public.lab_106_schedule
SELECT t.*
FROM public.timetable t
JOIN public.laboratory l ON t.nomer_laboratory = l.nomer_laboratory
WHERE l.nomer_laboratory BETWEEN 101 AND 110;

-- №5
UPDATE public.lab_106_schedule
SET nomer_laboratory = CASE 
    WHEN nomer_laboratory = 104 THEN 106
    WHEN nomer_laboratory = 106 THEN 104
    ELSE nomer_laboratory
END
WHERE nomer_pary = 5;

-- №6
DELETE FROM public.lab_106_schedule
WHERE den_nedeli = 'Вторник';

-- №7
SELECT 
    nomer_kafedry,
    COUNT(*) FILTER (WHERE proektnoe_oborudovanie = TRUE) AS s_oborudovaniem,
    COUNT(*) FILTER (WHERE proektnoe_oborudovanie = FALSE) AS bez_oborudovaniya
FROM public.laboratory
GROUP BY nomer_kafedry
ORDER BY nomer_kafedry;
