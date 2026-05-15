--  Sintaksis: Oracle (PL/SQL)
--  Mühit: Oracle Live SQL (livesql.oracle.com)
--  Sxema: HR (Human Resources) — Oracle-ın standart test sxeması

-- ============================================================
--  İstifadə ediləcək cədvəllər:
--    HR.EMPLOYEES   (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL,
--                    PHONE_NUMBER, HIRE_DATE, JOB_ID, SALARY,
--                    COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID)
--    DUAL           (birdəfəlik hesablamalar üçün)
--
-- ============================================================

 select * from hr.EMPLOYEES

-- ============================================================
--  TAPŞIRIQ 1                                      

--  Biznes ssenarisi: Köhnə sistemdən köçürülən məlumatlarda
--  adlar tam böyük hərflə yazılıb. DEPARTMENT_ID-si 50 olan
--  işçilərin adını və soyadını hər sözün ilk hərfi böyük
--  olacaq şəkildə göstər. JOB_ID-ni də qoy.
--  Cədvəl: HR.EMPLOYEES

-- ============================================================
-- Cavab :

--1
select
    initcap(first_name) as Ad,
    initcap(last_name) as Soyad,
    JOB_ID
FROM HR.EMPLOYEES
WHERE DEPARTMENT_ID = 50

--2
SELECT  
    initcap(first_name|| ' '|| last_name) as Ad_Soyad,
    JOB_ID
from hr.EMPLOYEES  
where DEPARTMENT_ID = 50

-- ============================================================
--  TAPŞIRIQ 2                                      

--  Biznes ssenarisi: JOB_ID-nin ilk 2 hərfi şöbə kodunu
--  bildirir (məs: 'IT_PROG' -> 'IT'). Maaşı 10000-dən çox
--  olan işçilər üçün bu kodu ayrı sütunda göstər.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, JOB_ID, sobe_kodu

-- ============================================================

-- Cavab:

select
    first_name,
    JOB_ID,
    SUBSTR(JOB_ID,1,2) as shobe_kodu
from hr.EMPLOYEES

-- ============================================================
--  TAPŞIRIQ 3                                      

--  Biznes ssenarisi: Xarici partnyor sistem telefon nömrələrində
--  nöqtə yerinə tire qəbul edir. DEPARTMENT_ID si 60 olan
--  işçilərin telefon nömrələrindəki '.' simvolunu '-' ilə
--  əvəzlə.
--  Nümunə: 590.423.4567 -> 590-423-4567
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, PHONE_NUMBER, yeni_telefon

-- ============================================================

-- Cavab :

SELECT
    first_name,
    PHONE_NUMBER,
    replace(PHONE_NUMBER,'.','-') yeni_telefon
from hr.EMPLOYEES
where DEPARTMENT_ID = 60

-- ============================================================
--  TAPŞIRIQ 4                                      

--  Biznes ssenarisi: Dövlət sənədi üçün DEPARTMENT_ID = 90
--  olan işçilərin EMPLOYEE_ID-lərini 6 rəqəmli formata gətir
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: id_format, FIRST_NAME, LAST_NAME

-- ============================================================

-- Cavab :

select
    lpad(EMPLOYEE_ID,6,'0') as id_format,
    first_name,
    last_name
from hr.EMPLOYEES
where DEPARTMENT_ID = 90

-- ============================================================

--  TAPŞIRIQ 5                                      
--  Biznes ssenarisi: ID kart üçün ad və soyad "Ad Soyad"
--  formatında tək sütunda olmalıdır. Yalnız Sales Representative
--  (JOB_ID = 'SA_REP') işçilərini göstər. JOB_ID və SALARY
--  da görünməlidir.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: tam_ad, JOB_ID, SALARY

-- ============================================================

-- Cavab :

 select
    first_name || ' '|| last_name as "Ad Soyad",
    JOB_ID,
    SALARY
from hr.EMPLOYEES
where JOB_ID like 'SA_REP'

-- ============================================================
--  TAPŞIRIQ 6                                      

--  Biznes ssenarisi: Departament rəhbərliyi işçiləri
--  DEPARTMENT_ID üzrə artan, eyni departament daxilində isə
--  SALARY üzrə azalan sırada görmək istəyir.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, DEPARTMENT_ID, SALARY

-- ============================================================

-- Cavab :

select
    first_name,
    DEPARTMENT_ID,
    SALARY
from hr.EMPLOYEES
order by DEPARTMENT_ID asc, salary DESC

-- ============================================================
--  TAPŞIRIQ 7                                      

--  Biznes ssenarisi: HR portalı hər işçi üçün işə qəbul
--  tarixindən bu günə qədər keçən ay sayını göstərməlidir.
--  Vergüldən sonra 1 rəqəmə yuvarlaqlaşdır.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, HIRE_DATE, ay_sayi

-- ============================================================

-- Cavab :

SELECT  
    first_name,
    HIRE_DATE,
    ROUND(MONTHS_BETWEEN(SYSDATE,HIRE_DATE),2) as ay_sayi
from hr.EMPLOYEES

-- ============================================================
--  TAPŞIRIQ 8                                      

--  Biznes ssenarisi: Hüquq şöbəsi hər işçi üçün
--  muqavile_son_tarix (müqavilə bitmə) tarixini hesablayır —
--  işə qəbuldan tam 5 il (60 ay) sonra.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, HIRE_DATE, muqavile_son_tarix

-- ============================================================

-- Cavab :
SELECT
    5*12
from dual

select
    first_name,
    HIRE_DATE,
    add_months(HIRE_DATE,60) as muqavile_son_tarix
from hr.EMPLOYEES  

-- ============================================================
--  TAPŞIRIQ 9                                      

--  Biznes ssenarisi: Hesabat üçün HIRE_DATE-i 'DD-MM-YYYY'
--  formatında yeni sütunda göstər.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, LAST_NAME, HIRE_DATE,
--                       formatli_tarix

-- ============================================================

-- Cavab :

SELECT
    first_name,
    last_name,
    HIRE_DATE,
    TO_CHAR(HIRE_DATE,'dd-mm-yyyy') as formatli_tarix
from hr.EMPLOYEES

-- ============================================================
--  TAPŞIRIQ 10                                      

--  Biznes ssenarisi: Şirkət hər il üzrə neçə işçi işə
--  götürüb? Nəticəni il üzrə artan sırala.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: qebul_ili, isci_sayi

-- ============================================================

-- Cavab :

select
    extract(year from HIRE_DATE) as qebul_ili,
    count(*) as isci_sayi
from hr.EMPLOYEES
GROUP BY extract(year from HIRE_DATE)
order by extract(year from HIRE_DATE) asc

-- ============================================================
--  TAPŞIRIQ 11                                      

--  Biznes ssenarisi: Maliyyə direktoru bütün şirkət üzrə
--  ümumi maaş statistikasını bir baxışda görmək istəyir.
--  Bir SELECT-də aşağıdakı sütunları yarat:
--    - umumi_maas    (ümumi maaş xərci)
--    - orta_maas     (orta maaş, 2 onluq rəqəmə yuvarlaqlaşdır)
--    - min_maas      (ən aşağı maaş)
--    - max_maas      (ən yüksək maaş)
--    - isci_sayi     (işçi sayı)
--  Cədvəl: HR.EMPLOYEES

-- ============================================================

-- Cavab :

select
    sum(salary) as umumi_maas,
    round(avg(salary),2) as orta_maas,
    min(salary) as min_maas,
    max(salary) as max_maas,
    count(*) as isci_sayi
from hr.EMPLOYEES

-- ============================================================
--  TAPŞIRIQ 12                                      

--  Biznes ssenarisi: Hər departament üzrə neçə işçi var
--  və orta maaşları nə qədərdir?
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: DEPARTMENT_ID, isci_sayi, orta_maas
--                       (2 onluq)

-- ============================================================

-- Cavab :

select
    DEPARTMENT_ID,
    count(*) as isci_sayi,
    round(avg(salary),2) as orta_maas
from hr.EMPLOYEES
group by DEPARTMENT_ID
order by DEPARTMENT_ID asc

-- ============================================================

--  TAPŞIRIQ 13                                      
--  Biznes ssenarisi: Hər vəzifə (JOB_ID) üzrə ümumi maaş
--  xərci və ən yüksək maaş nə qədərdir?
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: JOB_ID, umumi_maas, max_maas

-- ============================================================

-- Cavab :

SELECT
    JOB_ID,
    sum(salary) as umumi_maas,
    max(salary) as max_maas
from hr.EMPLOYEES
group by JOB_ID

-- ============================================================
--  TAPŞIRIQ 14                                      

--  Biznes ssenarisi: HR direktoru 5-dən çox işçisi olan
--  departamentləri müəyyən etmək istəyir.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: DEPARTMENT_ID, isci_sayi

-- ============================================================

-- Cavab :

select
    DEPARTMENT_ID,
    count(*) as isci_sayi
from hr.employees
group by DEPARTMENT_ID
having count(*) >5
order by DEPARTMENT_ID asc

-- ============================================================

--  TAPŞIRIQ 15                                      
--  Biznes ssenarisi: Orta maaşı 10000-dən yuxarı olan
--  vəzifələri (JOB_ID) tap.
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: JOB_ID, orta_maas (2 onluq)

-- ============================================================

-- Cavab :

SELECT
    JOB_ID,
    round(avg(salary),2) as orta_maas
from hr.EMPLOYEES
group by JOB_ID
HAVING round(avg(salary),2) > 10000
order by round(avg(salary),2) desc

-- ============================================================

--  TAPŞIRIQ 16                                      

--  Biznes ssenarisi: Maliyyə şöbəsi orta maaş diapazonunda
--  olan işçilərlə görüş təşkil edir. Maaşı 5000 ilə 10000
--  arasında (5000 və 10000 daxildir) olan işçilərin adını,
--  soyadını və maaşını göstər.
--  Cədvəl: HR.EMPLOYEES

-- ============================================================

-- Cavab :
 
select
    first_name,
    last_name,
    salary
from hr.EMPLOYEES
where salary BETWEEN 5000 and 10000

-- ============================================================

--  TAPŞIRIQ 17                                      
--  Biznes ssenarisi: HR direktoru adı 'A' hərfi ilə başlayan
--  bütün işçilərin siyahısını istəyir. Adı, soyadı və işə
--  qəbul tarixini göstər.
--  Cədvəl: HR.EMPLOYEES

-- ============================================================

-- Cavab :
 
select
    first_name,
    last_name,
    HIRE_DATE
from hr.employees
where first_name like 'A%'

-- ============================================================

--  TAPŞIRIQ 18                                      

--  Biznes ssenarisi: Şirkət üç əsas şöbənin (Marketinq = 20,
--  Maliyyə = 100, Satış = 80) işçilərini bir hesabatda
--  birləşdirir. Bu şöbələrin işçilərinin adını, soyadını və
--  şöbə ID-sini göstər.
--  Cədvəl: HR.EMPLOYEES

-- ============================================================

-- Cavab :

select
    first_name,
    last_name,
    DEPARTMENT_ID
from hr.EMPLOYEES
where DEPARTMENT_ID in (20,100,80)

-- ============================================================

--  TAPŞIRIQ 19                                      

--  Biznes ssenarisi: HR şöbəsi komissiya almayan işçilərin
--  sayını öyrənmək istəyir (yəni COMMISSION_PCT NULL olan
--  işçilər).
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütun: komissiyasiz_say

-- ============================================================

-- Cavab :
 
select
    count(*) as isci_sayi,
    COMMISSION_PCT
from hr.EMPLOYEES
where COMMISSION_PCT is null
group by  COMMISSION_PCT

-- ============================================================

--  TAPŞIRIQ 20                                      

--  Biznes ssenarisi: HR hər işçi üçün illik tam kompensasiyanı
--  hesablayır:
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: FIRST_NAME, LAST_NAME, SALARY,
--                       illik_kompensasiya

-- ============================================================

-- Cavab :

select
    first_name,
    last_name,
    salary,
    (salary+ salary* NVL(COMMISSION_PCT,0))*12 as illik_kompensasiya
from hr.EMPLOYEES
 
-- ============================================================

--  TAPŞIRIQ 21                                      

--  Biznes ssenarisi: Maliyyə direktoru hər departament üzrə
--  illik bonus xərcini hesablayır.
--    illik_bonus = SALARY * COMMISSION_PCT * 12
--  COMMISSION_PCT NULL olan işçilər üçün komissiya 0 kimi
--  qəbul edilməlidir (NULL ilə vurma NULL verir!).

--  Hər departament üzrə ümumi illik bonusu tap. Yalnız bonus
--  xərci 0-dan böyük olan departamentləri göstər. Bonus
--  xərcinə görə azalan sırala.

--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: DEPARTMENT_ID, umumi_bonus

-- ============================================================

-- Cavab :

select
    DEPARTMENT_ID,
    sum(salary * nvl(COMMISSION_PCT,0) *12) as illik_bonus
from hr.EMPLOYEES
group by DEPARTMENT_ID
having sum(salary * nvl(COMMISSION_PCT,0) *12) > 0
order by sum(salary * nvl(COMMISSION_PCT,0) *12) DESC

-- ============================================================

--  TAPŞIRIQ 22                                      

--  Biznes ssenarisi: HR işçiləri təlim planı üçün maaş
--  diapazonuna görə qruplaşdırır:
--    - SALARY < 5000               -> 'Junior'
--    - 5000 <= SALARY <= 10000     -> 'Mid'    (5000 və 10000 daxildir)
--    - SALARY > 10000              -> 'Senior'
--  Hər band üzrə işçi sayını və orta maaşı (2 onluq)
--  hesabla.
--
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: maas_diapazon, isci_sayi, orta_maas

-- ============================================================

-- Cavab :

select
    CASE
        WHEN salary < 5000 then 'Junior'
        WHEN salary BETWEEN 5000 and 10000 then 'Mid'
        when salary > 10000 then 'Senior'
    end maas_diapazon,
    count(*) isci_sayi,
    round(avg(salary),2) as orta_maas
from hr.EMPLOYEES
group BY CASE
        WHEN salary < 5000 then 'Junior'
        WHEN salary BETWEEN 5000 and 10000 then 'Mid'
        when salary > 10000 then 'Senior'
    end

-- ============================================================

--  TAPŞIRIQ 23                                    

--  Biznes ssenarisi: 2006-cı il və sonrası işə götürülən
--  (yəni HIRE_DATE >= 01-Yanvar-2006) işçilər arasında hər
--  departament üzrə orta maaşı 5000-dən yuxarı olan
--  departamentləri tap. Nəticəni orta maaşa görə azalan
--  sırada göstər.

--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: DEPARTMENT_ID, isci_sayi,
--                       orta_maas (2 onluq)

-- ============================================================

-- Cavab :
 
select
    department_id,
    count(*) as isci_sayi,
    round(avg(salary),2) as orta_maas
from hr.EMPLOYEES
where HIRE_DATE > date '2006-01-01'
group by department_id
HAVING round(avg(salary),2) >5000
order by avg(salary) DESC

-- ============================================================

--  TAPŞIRIQ 24                                      

--  Biznes ssenarisi: Maliyyə direktoru işə qəbul mövsümlərinin
--  trendini analiz edir. HIRE_DATE-in ayına görə mövsümü təyin
--  et:
--    - 12, 1, 2  -> 'Qis'
--    - 3, 4, 5   -> 'Yaz'
--    - 6, 7, 8   -> 'Yay'
--    - 9, 10, 11 -> 'Payiz'
--
--  Hər mövsüm üzrə neçə işçi qəbul olunub? Nəticəni işçi
--  sayına görə azalan sırala.
--
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: movsum, isci_sayi

-- ============================================================

-- Cavab :

select
    CASE
        when extract(MONTH from HIRE_DATE) in (12,1,2) THEN 'Qis'
        when extract(month from HIRE_DATE) in (3,4,5) THEN 'Yaz'
        when extract(month from HIRE_DATE) in (6,7,8) then 'Yay'
        when extract(month from HIRE_DATE) in (9,10,11) then 'Payiz'
    END as movsum,
    count(*) as isci_sayi
from hr.EMPLOYEES
group by CASE
        when extract(MONTH from HIRE_DATE) in (12,1,2) THEN 'Qis'
        when extract(month from HIRE_DATE) in (3,4,5) THEN 'Yaz'
        when extract(month from HIRE_DATE) in (6,7,8) then 'Yay'
        when extract(month from HIRE_DATE) in (9,10,11) then 'Payiz'
    END  
 order by count(*) DESC
 

-- ============================================================

--  TAPŞIRIQ 25                                      

--  Biznes ssenarisi: IT şöbəsi yeni daxili sistem üçün hər
--  işçi üçün profil sütunları yaradır. Aşağıdakı sütunları
--  hazırlamaq lazımdır:
--
--    a) elaqe_melumati — ardıcıllıq:
--       1) PHONE_NUMBER doludursa onu göstər
--       2) yoxsa EMAIL göstər
--       3) o da yoxdursa 'Elaqe yoxdur' yaz
--
--    b) sobe_kodu — JOB_ID-nin '_' simvolundan əvvəlki hissəsi
--       Nümunə: 'IT_PROG' -> 'IT', 'SA_MAN' -> 'SA'
--
--    c) maas_status —
--       SALARY < 5000               -> 'Ashagi'
--       5000 <= SALARY <= 10000     -> 'Orta'    (5000 və 10000 daxildir)
--       SALARY > 10000              -> 'Yuksek'
--
--    d) komissiya_nisbeti — SALARY / COMMISSION_PCT
--       AMMA: divide-by-zero ehtimalıyla qoruyucu lazımdır
--       (komissiya 0 olarsa səhv verməsin).
--
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: EMPLOYEE_ID, elaqe_melumati,
--                       sobe_kodu, maas_status,
--                       komissiya_nisbeti

-- ============================================================

-- Cavab :
 
SELECT
    EMPLOYEE_ID,
    COALESCE(PHONE_NUMBER,EMAIL,'Elaqe yoxdur') as elaqe_melumati,
    SUBSTR(JOB_ID,1,2) as sobe_kodu,
    CASE
        WHEN salary < 5000 THEN 'Ashagi'
        when salary BETWEEN 5000 and 10000 then 'Orta'
        when salary > 10000 then 'Yuksek'
    end maas_status,
    salary / NULLIF(COMMISSION_PCT,0) as komissiya_nisbeti
from hr.employees

-- ============================================================

--  TAPŞIRIQ 26                                      

--  Biznes ssenarisi: HR direktoru həm böyük, həm də yaxşı
--  ödənilən departamentləri müəyyən etmək istəyir. Ən az
--  3 işçisi olan VƏ orta maaşı 6000-dən yuxarı olan
--  departamentləri tap. İşçi sayına görə azalan sırala.
--
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: DEPARTMENT_ID, isci_sayi,
--                       orta_maas (2 onluq)
--
--  Hint: HAVING-də iki şərt birləşə bilər (AND ilə):
--  HAVING COUNT(*) >= 3 AND AVG(SALARY) > 6000
-- ============================================================
 
-- Cavab :

select
    department_id,
    count(*) as isci_sayi,
    round(avg(salary),2) as orta_maas
from hr.EMPLOYEES
group by department_id
having count(*) >=3 
and Avg(salary) > 6000
order by count(*) DESC


-- ============================================================

--  TAPŞIRIQ 27                                      

--  Biznes ssenarisi: HR direktoru aylıq qəbul tendensiyasını
--  görmək istəyir. Hər il-ay (YYYY-MM formatında) üzrə neçə
--  işçi qəbul olunub? Nəticəni tarix üzrə artan sırala.
--
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: il_ay, isci_sayi
-- ============================================================
 
-- Cavab :
 
select
    TO_CHAR(HIRE_DATE,'yyyy-mm') as il_ay,
    count(*) as isci_sayi
from hr.EMPLOYEES
group by TO_CHAR(HIRE_DATE,'yyyy-mm')
ORDER by TO_CHAR(HIRE_DATE,'yyyy-mm') asc

-- ============================================================

  --  TAPŞIRIQ 28                                      

  --  Biznes ssenarisi: HR şöbəsi işçi profili hesabatı
  --  hazırlayır. Hər işçi üçün iki fərqli kateqoriya yarat:
  --
  --    a) maas_kategori —
  --       - SALARY < 5000              -> 'Junior'
  --       - 5000 <= SALARY <= 10000    -> 'Mid'
  --       - SALARY > 10000             -> 'Senior'
  --
  --    b) komissiya_var — komissiyası varsa 'Beli', yoxsa 'Xeyr'
  --
  --  Cədvəl: HR.EMPLOYEES
  --  Lazım olan sütunlar: EMPLOYEE_ID, FIRST_NAME,
  --                       maas_kategori, komissiya_var

  -- ============================================================

-- Cavab :
--1
select
    EMPLOYEE_ID,
    first_name,
    CASE
        when salary < 5000 then 'Junior'
        when salary between 5000 and 10000 then 'Mid'
        when salary > 10000 then 'Senior'
    end maas_kategori,
    NVL2(COMMISSION_PCT,'Beli','Xeyr') as komissiya_var
from hr.EMPLOYEES

--2
SELECT  
    EMPLOYEE_ID,
    first_name,
    CASE
        when SALARY < 5000 then 'Junior'
        when salary between 5000 and 10000 then 'Mid'
        when salary > 10000 then 'Senior'
    end maas_kategori,
    CASE
        when COMMISSION_PCT is not null then 'Beli'
        else 'Xeyr'
    end komissiya_var
from hr.employees

-- ============================================================

--  TAPŞIRIQ 29                                      

--  Biznes ssenarisi: HR direktoru hər departament üzrə maaş
--  bərabərsizliyini analiz edir. Hər departamentin maaş
--  aralığını (ən yüksək maaş - ən aşağı maaş) hesabla.
--  Yalnız maaş aralığı 5000-dən çox olan departamentləri
--  göstər. Aralığa görə azalan sırala.
--
--  Cədvəl: HR.EMPLOYEES
--  Lazım olan sütunlar: DEPARTMENT_ID, max_maas, min_maas,
--                       maas_araligi
--
--  Hint: SELECT-də (MAX(SALARY) - MIN(SALARY)) AS maas_araligi
--  + GROUP BY + HAVING (MAX - MIN) > 5000 + ORDER BY DESC.
-- ============================================================

-- Cavab :

select
    department_id,
    max(SALARY) as max_maas,
    min(SALARY) as min_maas,
    max(salary)-min(salary) as maas_araligi
from hr.EMPLOYEES
where salary > 5000
group by department_id
order by max(salary)-min(salary) desc
 

 -- ============================================================

  --  TAPŞIRIQ 30                                      

  --  Biznes ssenarisi: Maliyyə direktoru sadiqlik mükafatı
  --  programı tətbiq edir. Yalnız komissiyalı işçilər üçün
  --  illik bonus belə hesablanır:
  --
  --    - 5 ildən artıq işləyən işçilər üçün:
  --        bonus = SALARY * COMMISSION_PCT * 12 * 1.5
  --        (sadiqlik əmsalı 1.5)
  --    - 5 ildən az işləyənlər üçün:
  --        bonus = SALARY * COMMISSION_PCT * 12
  --
  --  EMPLOYEE_ID, FIRST_NAME, HIRE_DATE, illik_bonus göstər.
  --  Yalnız komissiyalı işçiləri seç (WHERE ilə) və bonusa
  --  görə azalan sırala.
  --
  --  Cədvəl: HR.EMPLOYEES
  --  Lazım olan sütunlar: EMPLOYEE_ID, FIRST_NAME, HIRE_DATE,
  --                       illik_bonus

  -- ============================================================

-- Cavab :

SELECT
    5*12
from dual

select
    EMPLOYEE_ID,
    first_name,
    HIRE_DATE,
    CASE
        when MONTHS_BETWEEN(SYSDATE,HIRE_DATE) > 60 
        THEN salary * COMMISSION_PCT * 12 * 1.5
        else salary * COMMISSION_PCT * 12
    END illik_bonus
from hr.EMPLOYEES
where COMMISSION_PCT is not null
 

 

-- ************************************************************