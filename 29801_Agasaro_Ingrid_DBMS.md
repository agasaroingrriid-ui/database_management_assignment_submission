# **1.**

**SELECT**

&#x20;   **tp.taxpayer\_tin,tp.taxpayer\_name,tp.taxpayer\_type,tt.tax\_type\_name,tt.filing\_frequency,tc.centre\_name,tc.district\_name,SUM(td.declared\_amount) AS total\_declared\_amount,SUM(ta.assessed\_amount) AS total\_assessed\_amount,SUM(tpay.payment\_amount) AS total\_payment\_amount**

**FROM taxpayer tp**

**INNER JOIN tax\_registration tr**

&#x20;   **ON tp.taxpayer\_id = tr.taxpayer\_id**

**INNER JOIN tax\_type tt**

&#x20;   **ON tr.tax\_type\_id = tt.tax\_type\_id**

**INNER JOIN tax\_centre tc**

&#x20;   **ON tr.tax\_centre\_id = tc.tax\_centre\_id**

**INNER JOIN tax\_declaration td**

&#x20;   **ON tr.registration\_id = td.registration\_id**

**INNER JOIN tax\_assessment ta**

&#x20;   **ON td.declaration\_id = ta.declaration\_id**

**INNER JOIN tax\_payment tpay**

&#x20;   **ON ta.assessment\_id = tpay.assessment\_id**

**GROUP BY tp.taxpayer\_tin,tp.taxpayer\_name,tp.taxpayer\_type,tt.tax\_type\_name,tt.filing\_frequency,tc.centre\_name,tc.district\_name**

**HAVING SUM(ta.assessed\_amount) > 1000000;**





# **2.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **t.registration\_date,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tr.registration\_date,**

&#x20;   **tc.centre\_name,**

&#x20;   **COUNT(td.declaration\_id) AS number\_of\_declarations,** 

&#x20;   **COALESCE(SUM(td.declared\_amount), 0) AS total\_declared\_amount**

**FROM** 

&#x20;   **taxpayer t**

**INNER JOIN tax\_centre tc ON t.taxpayer\_id= tc.tax\_centre\_id**

**INNER JOIN tax\_registration tr ON t.taxpayer\_id= tr.taxpayer\_id**

**INNER JOIN tax\_type tt ON tr.tax\_type\_id= tt.tax\_type\_id**

**LEFT JOIN tax\_declaration td ON tr.registration\_id= td.registration\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **t.registration\_date,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tr.registration\_date,**

&#x20;   **tc.centre\_name**

**HAVING** 

&#x20;   **COUNT(td.declaration\_id) < 3;**





# **3.**

**SELECT** 

&#x20;   **tt.tax\_type\_id,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tt.filing\_frequency,**

&#x20;   **COUNT(DISTINCT tr.taxpayer\_id) AS number\_of\_registered\_taxpayers,**

&#x20;   **SUM(td.declared\_amount)AS total\_declared\_amount,**

&#x20;   **SUM(ta.assessed\_amount)AS total\_assessed\_amount**

**FROM** 

&#x20;   **tax\_declaration td**

**INNER JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**RIGHT JOIN tax\_registration tr ON td.registration\_id= tr.registration\_id**

**RIGHT JOIN tax\_type tt ON tr.tax\_type\_id= tt.tax\_type\_id**

**GROUP BY** 

&#x20;   **tt.tax\_type\_id,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tt.filing\_frequency**

**HAVING** 

&#x20;   **SUM(td.declared\_amount) < 5000000;**





# **4.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **b.business\_name,**

&#x20;   **b.business\_sector,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tc.centre\_name,**

&#x20;   **SUM(td.declared\_amount) AS total\_declared\_amount,**

&#x20;   **SUM(ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **SUM(p.penalty\_amount) AS total\_penalty\_amount**

**FROM** 

&#x20;   **taxpayer t**

**INNER JOIN tax\_centre tc ON t.taxpayer\_id = tc.tax\_centre\_id**

**INNER JOIN business b ON t.taxpayer\_id= b.taxpayer\_id**

**INNER JOIN tax\_declaration td ON t.taxpayer\_id= td.declaration\_id**

**INNER JOIN tax\_type tt ON td.declaration\_id= tt.tax\_type\_id**

**INNER JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**INNER JOIN tax\_payment tp ON ta.assessment\_id= tp.assessment\_id**

**LEFT JOIN penalty p ON ta.assessment\_id= p.assessment\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **b.business\_name,**

&#x20;   **b.business\_sector,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tc.centre\_name**

**HAVING** 

&#x20;   **SUM(ta.assessed\_amount) > 10000000;**





# **5.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **p.property\_location,**

&#x20;   **p.property\_value,**

&#x20;   **COUNT(DISTINCT td.declaration\_id) AS number\_of\_declarations,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(tp.payment\_amount) AS total\_payment\_amount**

**FROM** 

&#x20;   **property p**

**INNER JOIN taxpayer t ON p.taxpayer\_id= t.taxpayer\_id** 

**LEFT JOIN tax\_declaration td ON t.taxpayer\_id= td.declaration\_id**

**LEFT JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**LEFT JOIN tax\_payment tp ON ta.assessment\_id = tp.assessment\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **p.property\_location,**

&#x20;   **p.property\_value**

**HAVING** 

&#x20;   **SUM(tp.payment\_amount) <SUM(DISTINCT ta.assessed\_amount);**





# **6.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **v.plate\_number,**

&#x20;   **v.vehicle\_value,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **COUNT(td.declaration\_id) AS number\_of\_declarations,**

&#x20;   **SUM(td.declared\_amount) AS total\_declared\_amount,**

&#x20;   **SUM(ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(p.penalty\_amount) AS total\_penalties**

**FROM** 

&#x20;   **tax\_declaration td**

**INNER JOIN tax\_type tt ON td.declaration\_id= tt.tax\_type\_id**

**INNER JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**LEFT JOIN penalty p ON ta.assessment\_id = p.assessment\_id**

**RIGHT JOIN vehicle v ON td.declaration\_id= v.taxpayer\_id**

**INNER JOIN taxpayer t ON v.taxpayer\_id= t.taxpayer\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **v.plate\_number,**

&#x20;   **v.vehicle\_value,**

&#x20;   **tt.tax\_type\_name**

**HAVING** 

&#x20;   **v.vehicle\_value > 100000;**



# **7.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tp.period\_start\_date,**

&#x20;   **tp.period\_end\_date,**

&#x20;   **tp.filing\_due\_date,**

&#x20;   **COUNT(DISTINCT td.declaration\_id) AS number\_of\_declarations,**

&#x20;   **SUM(DISTINCT td.declared\_amount) AS total\_declared\_amount,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(tpay.payment\_amount) AS total\_amount\_paid,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) - SUM(tpay.payment\_amount) AS outstanding\_balance**

**FROM** 

&#x20;   **taxpayer t**

**INNER JOIN tax\_declaration td ON t.taxpayer\_id= td.declaration\_id**

**INNER JOIN tax\_type tt ON td.declaration\_id = tt.tax\_type\_id**

**INNER JOIN tax\_period tp ON tt.tax\_type\_id = tp.tax\_type\_id** 

**INNER JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**INNER JOIN tax\_payment tpay ON ta.assessment\_id= tpay.assessment\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tp.period\_start\_date,**

&#x20;   **tp.period\_end\_date,**

&#x20;   **tp.filing\_due\_date**

**HAVING** 

&#x20;   **SUM(DISTINCT ta.assessed\_amount) - SUM(tpay.payment\_amount) > 0;**





# **8.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **ta.audit\_status,**

&#x20;   **o.officer\_name,**

&#x20;   **tc.centre\_name,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **COUNT(af.finding\_id) AS number\_of\_audit\_findings,** 

&#x20;   **SUM(af.finding\_amount) AS total\_finding\_amount**

**FROM** 

&#x20;   **taxpayer t**

**INNER JOIN tax\_centre tc ON t.taxpayer\_id = tc.tax\_centre\_id**

**INNER JOIN tax\_audit ta ON t.taxpayer\_id = ta.taxpayer\_id**

**INNER JOIN tax\_officer o ON ta.officer\_id= o.officer\_id**

**INNER JOIN tax\_type tt ON ta.taxpayer\_id= tt.tax\_type\_id**

**LEFT JOIN audit\_finding af ON ta.audit\_id= af.audit\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **ta.audit\_status,**

&#x20;   **o.officer\_name,**

&#x20;   **tc.centre\_name,**

&#x20;   **tt.tax\_type\_name**

**HAVING** 

&#x20;   **SUM(af.finding\_amount) > 2000000;**





# **9.**

**SELECT**

&#x20;   **off.officer\_id,**

&#x20;   **off.officer\_name,**

&#x20;   **off.officer\_position,**

&#x20;   **tc.centre\_name,**

&#x20;   **tc.district\_name,**



&#x20;   **COUNT(DISTINCT aud.audit\_id) AS number\_of\_audits,**

&#x20;   **COALESCE(SUM(af.finding\_amount), 0) AS total\_audit\_finding\_amount,**

&#x20;   **COALESCE(AVG(af.finding\_amount), 0) AS average\_finding\_amount**



**FROM tax\_audit aud**

**RIGHT JOIN TAX\_OFFICER off ON off.officer\_id = aud.officer\_id**

**INNER JOIN TAX\_CENTRE tc   ON tc.tax\_centre\_id = off.tax\_centre\_id**

**LEFT JOIN AUDIT\_FINDING af ON af.audit\_id = aud.audit\_id**

**GROUP BY off.officer\_id, off.officer\_name, off.officer\_position, tc.centre\_name, tc.district\_name**

**HAVING COALESCE(AVG(af.finding\_amount), 0) > 500000;**



# 

# **10.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **ta.assessment\_id,**

&#x20;   **ta.assessment\_date,**

&#x20;   **ta.assessed\_amount,**

&#x20;   **tob.objection\_status,**

&#x20;   **SUM(DISTINCT tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **SUM(DISTINCT p.penalty\_amount) AS total\_penalty\_amount**

**FROM** 

&#x20;   **taxpayer t**

**INNER JOIN tax\_assessment ta ON t.taxpayer\_id = ta.assessment\_id**

**INNER JOIN tax\_objection tob ON ta.assessment\_id= tob.assessment\_id AND t.taxpayer\_id= tob.taxpayer\_id**

**INNER JOIN tax\_payment tp ON ta.assessment\_id= tp.assessment\_id**

**INNER JOIN penalty p ON ta.assessment\_id= p.assessment\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **ta.assessment\_id,**

&#x20;   **ta.assessment\_date,**

&#x20;   **ta.assessed\_amount,**

&#x20;   **tob.objection\_status**

**HAVING** 

&#x20;   **COUNT(tob.objection\_id) >= 1** 

&#x20;   **AND SUM(DISTINCT p.penalty\_amount) > 100000;**





# **11.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **ta.assessment\_id,**

&#x20;   **ta.assessed\_amount,**

&#x20;   **COUNT(DISTINCT tob.objection\_id) AS number\_of\_objections,**

&#x20;   **COALESCE(SUM(DISTINCT tp.payment\_amount), 0) AS total\_payment\_amount,**

&#x20;   **(ta.assessed\_amount - COALESCE(SUM(DISTINCT tp.payment\_amount), 0)) AS outstanding\_balance**

**FROM** 

&#x20;   **tax\_assessment ta**

**INNER JOIN taxpayer t ON ta.assessment\_id= t.taxpayer\_id**

**LEFT JOIN tax\_objection tob ON ta.assessment\_id= tob.assessment\_id**

**LEFT JOIN tax\_payment tp ON ta.assessment\_id= tp.assessment\_id**    

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **ta.assessment\_id,**

&#x20;   **ta.assessed\_amount**

**HAVING** 

&#x20;   **(ta.assessed\_amount - COALESCE(SUM(DISTINCT tp.payment\_amount), 0)) > 500000;**



# 

# **12.**

**SELECT** 

&#x20;   **b.bank\_id,**

&#x20;   **b.bank\_name,**

&#x20;   **b.bank\_code,**

&#x20;   **b.branch\_name,**

&#x20;   **COUNT(tp.payment\_id) AS number\_of\_payments,**

&#x20;   **SUM(tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **AVG(tp.payment\_amount) AS average\_payment\_amount,**

&#x20;   **MAX(tp.payment\_amount) AS maximum\_payment\_amount,**

&#x20;   **MIN(tp.payment\_amount) AS minimum\_payment\_amount**

**FROM** 

&#x20;   **tax\_payment tp**

**RIGHT JOIN bank b ON tp.bank\_id = b.bank\_id**

**GROUP BY** 

&#x20;   **b.bank\_id,**

&#x20;   **b.bank\_name,**

&#x20;   **b.bank\_code,**

&#x20;   **b.branch\_name**

**HAVING** 

&#x20;   **SUM(tp.payment\_amount) < 20000000;**





# **13.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **tp.payment\_date,**

&#x20;   **b.bank\_name,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **COUNT(DISTINCT tp.payment\_id) AS number\_of\_payments,**

&#x20;   **SUM(DISTINCT tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **SUM(tr.refund\_amount) AS total\_refund\_amount,**

&#x20;   **SUM(DISTINCT tp.payment\_amount) - SUM(tr.refund\_amount) AS net\_revenue\_collected**

**FROM** 

&#x20;   **taxpayer t**

**INNER JOIN tax\_declaration td ON t.taxpayer\_id = td.declaration\_id**

**INNER JOIN tax\_type tt ON td.declaration\_id= tt.tax\_type\_id**

**INNER JOIN tax\_assessment ta ON td.declaration\_id = ta.declaration\_id**

**INNER JOIN tax\_payment tp ON ta.assessment\_id= tp.assessment\_id**

**INNER JOIN bank b ON tp.bank\_id = b.bank\_id**

**LEFT JOIN tax\_refund tr ON tp.payment\_id= tr.payment\_id** 

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **tp.payment\_date,**

&#x20;   **b.bank\_name,**

&#x20;   **tt.tax\_type\_name**

**HAVING** 

&#x20;   **SUM(DISTINCT tp.payment\_amount) - SUM(tr.refund\_amount) > 1000000;**





# **14.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **tp.payment\_id,**

&#x20;   **tp.payment\_amount,**

&#x20;   **tr.refund\_amount,**

&#x20;   **tr.refund\_date,**

&#x20;  **(tr.refund\_amount / tp.payment\_amount) \* 100 AS refund\_percentage** 

**FROM** 

&#x20;   **tax\_payment tp**

**INNER JOIN tax\_assessment ta ON tp.assessment\_id= ta.assessment\_id**

**INNER JOIN taxpayer t ON ta.assessment\_id = t.taxpayer\_id**

**LEFT JOIN tax\_refund tr ON tp.payment\_id= tr.payment\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **tp.payment\_id,**

&#x20;   **tp.payment\_amount,**

&#x20;   **tr.refund\_amount,**

&#x20;   **tr.refund\_date**

**HAVING** 

&#x20;   **(tr.refund\_amount / tp.payment\_amount) \* 100 > 10 AND tp.payment\_amount>0.00;**





# **15.**

**SELECT**

&#x20;   **tc.tax\_centre\_id,**

&#x20;   **tc.centre\_name,**

&#x20;   **tc.district\_name,**

&#x20;   **tc.centre\_manager,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **rt.target\_year,**

&#x20;   **rt.target\_amount,**

&#x20;   **COALESCE(SUM(DISTINCT dcl.declared\_amount), 0) AS total\_declared\_amount,**

&#x20;   **COALESCE(SUM(DISTINCT asm.assessed\_amount), 0) AS total\_assessed\_amount,**

&#x20;   **COALESCE(SUM(pay.payment\_amount), 0) AS total\_revenue\_collected**

**FROM tax\_registration reg**

**INNER JOIN tax\_declaration dcl ON dcl.registration\_id = reg.registration\_id**

**INNER JOIN tax\_assessment asm  ON asm.declaration\_id = dcl.declaration\_id**

**INNER JOIN tax\_payment pay     ON pay.assessment\_id = asm.assessment\_id**

**RIGHT JOIN revenue\_target rt   ON rt.tax\_centre\_id = reg.tax\_centre\_id AND rt.tax\_type\_id = reg.tax\_type\_id**

**INNER JOIN tax\_centre tc       ON tc.tax\_centre\_id = rt.tax\_centre\_id**

**INNER JOIN tax\_type tt         ON tt.tax\_type\_id = rt.tax\_type\_id**

**GROUP BY tc.tax\_centre\_id, tc.centre\_name, tc.district\_name, tc.centre\_manager,**

&#x20;        **tt.tax\_type\_name, rt.target\_year, rt.target\_amount**

**HAVING COALESCE(SUM(pay.payment\_amount), 0) < rt.target\_amount;**





# **16.**

**SELECT** 

&#x20;   **o.officer\_id,**

&#x20;   **o.officer\_name,**

&#x20;   **o.officer\_position,**

&#x20;   **tc.center\_name AS tax\_centre\_name,**

&#x20;   **COUNT(DISTINCT ta.assessment\_id) AS number\_of\_assessments,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **COUNT(DISTINCT tau.audit\_id) AS number\_of\_audits,**

&#x20;   **SUM(DISTINCT af.finding\_amount) AS total\_audit\_finding\_amount,**

&#x20;   **COUNT(DISTINCT ec.enforcement\_id) AS number\_of\_enforcement\_cases,**

&#x20;   **SUM(DISTINCT ec.outstanding\_amount) AS total\_enforcement\_outstanding\_amount**

**FROM** 

&#x20;   **tax\_officer o**

**INNER JOIN tax\_centre tc ON o.tax\_centre\_id = tc.tax\_centre\_id**

**INNER JOIN tax\_assessment ta ON o.officer\_id = ta.officer\_id**

**LEFT JOIN tax\_audit tau ON o.officer\_id = tau.officer\_id**

**LEFT JOIN audit\_finding af ON tau.audit\_id= af.audit\_id**

**INNER JOIN enforcement\_case ec ON o.officer\_id = ec.officer\_id**

**GROUP BY** 

&#x20;   **o.officer\_id,**

&#x20;   **o.officer\_name,**

&#x20;   **o.officer\_position,**

&#x20;   **tc.center\_name**

**HAVING** 

&#x20;   **COUNT(DISTINCT ta.assessment\_id) > 5**

&#x20;   **AND SUM(DISTINCT ec.outstanding\_amount) > 1000000;**





# **17.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **COUNT(DISTINCT b.business\_id) AS number\_of\_businesses,**

&#x20;   **COUNT(DISTINCT pr.property\_id) AS number\_of\_properties,**

&#x20;   **COUNT(DISTINCT v.vehicle\_id) AS number\_of\_vehicles,**

&#x20;   **SUM(DISTINCT pr.property\_value) AS total\_property\_value,**

&#x20;   **SUM(DISTINCT v.vehicle\_value) AS total\_vehicle\_value,**

&#x20;   **COUNT(DISTINCT td.declaration\_id) AS number\_of\_declarations,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(DISTINCT tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **SUM(DISTINCT tr.refund\_amount) AS total\_refund\_amount**

**FROM** 

&#x20;   **taxpayer t**

**LEFT JOIN business b ON t.taxpayer\_id= b.taxpayer\_id**

**LEFT JOIN property pr ON t.taxpayer\_id = pr.taxpayer\_id**

**LEFT JOIN vehicle v ON t.taxpayer\_id = v.taxpayer\_id**

**LEFT JOIN tax\_declaration td ON t.taxpayer\_id= td.declaration\_id**

**LEFT JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**LEFT JOIN tax\_payment tp ON ta.assessment\_id= tp.assessment\_id**

**LEFT JOIN tax\_refund tr ON tp.payment\_id= tr.payment\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name**

**HAVING** 

&#x20;   **SUM(DISTINCT pr.property\_value) + SUM(DISTINCT v.vehicle\_value) > 5000000;**





# **18.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **b.business\_sector,**

&#x20;   **COUNT(DISTINCT b.business\_id) AS number\_of\_businesses,**

&#x20;   **COUNT(DISTINCT pr.property\_id) AS number\_of\_properties,**

&#x20;   **COUNT(DISTINCT v.vehicle\_id) AS number\_of\_vehicles,**

&#x20;   **SUM(DISTINCT td.declared\_amount) AS total\_declared\_amount,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(DISTINCT tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **SUM(DISTINCT p.penalty\_amount) AS total\_penalty\_amount,**

&#x20;   **SUM(DISTINCT af.finding\_amount) AS total\_audit\_finding\_amount**

**FROM** 

&#x20;   **property pr**

**FULL OUTER JOIN vehicle v ON pr.taxpayer\_id = v.taxpayer\_id** 

**RIGHT JOIN business b ON COALESCE(pr.taxpayer\_id, v.taxpayer\_id) = b.taxpayer\_id**

**INNER JOIN taxpayer t ON b.taxpayer\_id= t.taxpayer\_id**

**LEFT JOIN tax\_declaration td ON t.taxpayer\_id = td.declaration\_id**

**LEFT JOIN tax\_assessment ta ON td.declaration\_id = ta.declaration\_id**

**LEFT JOIN tax\_payment tp ON ta.assessment\_id= tp.assessment\_id**

**LEFT JOIN penalty p ON ta.assessment\_id= p.assessment\_id**

**LEFT JOIN tax\_audit tau ON t.taxpayer\_id= tau.taxpayer\_id**

**LEFT JOIN audit\_finding af ON tau.audit\_id= af.audit\_id**

**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **b.business\_sector**

**HAVING** 

&#x20;   **(COUNT(DISTINCT b.business\_id) + COUNT(DISTINCT pr.property\_id) + COUNT(DISTINCT v.vehicle\_id)) > 1;**



# 

# **19.**

**SELECT**

&#x20;   **tp.taxpayer\_tin,**

&#x20;   **tp.taxpayer\_name,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tc.centre\_name,**

&#x20;   **per.period\_start\_date,**

&#x20;   **per.period\_end\_date,**

&#x20;   **per.filing\_due\_date,**

&#x20;   **SUM(CASE WHEN dcl.declaration\_date > per.filing\_due\_date THEN 1 ELSE 0 END) AS number\_of\_late\_declarations,**

&#x20;   **SUM(dcl.declared\_amount) AS total\_declared\_amount,**

&#x20;   **SUM(asm.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(pen.penalty\_amount)  AS total\_penalty\_amount,**

&#x20;   **SUM(pay.payment\_amount)  AS total\_payment\_amount**

**FROM taxpayer tp**

**INNER JOIN tax\_registration reg ON reg.taxpayer\_id = tp.taxpayer\_id**

**INNER JOIN tax\_type tt          ON tt.tax\_type\_id = reg.tax\_type\_id**

**INNER JOIN tax\_centre tc        ON tc.tax\_centre\_id = reg.tax\_centre\_id**

**INNER JOIN tax\_declaration dcl  ON dcl.registration\_id = reg.registration\_id**

**INNER JOIN tax\_period per       ON per.tax\_period\_id = dcl.tax\_period\_id**

**INNER JOIN tax\_assessment asm   ON asm.declaration\_id = dcl.declaration\_id**

**INNER JOIN penalty pen          ON pen.assessment\_id = asm.assessment\_id**

**INNER JOIN tax\_payment pay      ON pay.assessment\_id = asm.assessment\_id**

**GROUP BY tp.taxpayer\_tin, tp.taxpayer\_name, tt.tax\_type\_name, tc.centre\_name,**

&#x20;        **per.period\_start\_date, per.period\_end\_date, per.filing\_due\_date**

**HAVING SUM(CASE WHEN dcl.declaration\_date > per.filing\_due\_date THEN 1 ELSE 0 END) > 2**





# **20.**

**SELECT** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **t.taxpayer\_type,**

&#x20;   **b.business\_name,**

&#x20;   **pr.property\_location,**

&#x20;   **v.plate\_number,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tt.filing\_frequency,**

&#x20;   **tc.centre\_name,**

&#x20;   **tc.district\_name,**

&#x20;   **o.officer\_name,**

&#x20;   **bnk.bank\_name,**

&#x20;   **COUNT(DISTINCT td.declaration\_id) AS number\_of\_declarations,**

&#x20;   **SUM(DISTINCT td.declared\_amount) AS total\_declared\_amount,**

&#x20;   **SUM(DISTINCT ta.assessed\_amount) AS total\_assessed\_amount,**

&#x20;   **SUM(DISTINCT tp.payment\_amount) AS total\_payment\_amount,**

&#x20;   **SUM(DISTINCT p.penalty\_amount) AS total\_penalty\_amount,**

&#x20;   **SUM(DISTINCT af.finding\_amount) AS total\_audit\_finding\_amount,**

&#x20;   **SUM(DISTINCT tr.refund\_amount) AS total\_refund\_amount,**

&#x20;   **SUM(DISTINCT ec.outstanding\_amount) AS total\_enforcement\_outstanding\_amount,**

&#x20;   **rt.target\_amount,**

&#x20;  **(SUM(DISTINCT tp.payment\_amount) / NULLIF(rt.target\_amount, 0)) \* 100 AS revenue\_performance\_percentage**

**FROM** 

&#x20;   **taxpayer t**



**INNER JOIN tax\_centre tc ON t.taxpayer\_id = tc.tax\_centre\_id**

**INNER JOIN tax\_declaration td ON t.taxpayer\_id= td.declaration\_id**

**INNER JOIN tax\_type tt ON td.declaration\_id= tt.tax\_type\_id**

**INNER JOIN tax\_assessment ta ON td.declaration\_id= ta.declaration\_id**

**INNER JOIN enforcement\_case ec ON t.taxpayer\_id = ec.taxpayer\_id**





**LEFT JOIN business b ON t.taxpayer\_id= b.taxpayer\_id**

**LEFT JOIN property pr ON t.taxpayer\_id= pr.taxpayer\_id**

**LEFT JOIN vehicle v ON t.taxpayer\_id = v.taxpayer\_id**

**LEFT JOIN tax\_payment tp ON ta.assessment\_id = tp.assessment\_id**

**LEFT JOIN penalty p ON ta.assessment\_id= p.assessment\_id**

**LEFT JOIN tax\_objection tob ON ta.assessment\_id = tob.assessment\_id**

**LEFT JOIN tax\_refund tr ON tp.payment\_id= tr.payment\_id**

**LEFT JOIN tax\_audit tau ON t.taxpayer\_id = tau.taxpayer\_id**

**LEFT JOIN audit\_finding af ON tau.audit\_id= af.audit\_id**



**RIGHT JOIN tax\_officer o ON ta.officer\_id = o.officer\_id**

**RIGHT JOIN bank bnk ON tp.bank\_id = bnk.bank\_id**

**RIGHT JOIN revenue\_target rt ON tt.tax\_type\_id= rt.tax\_type\_id AND tc.tax\_centre\_id = rt.tax\_centre\_id**



**GROUP BY** 

&#x20;   **t.taxpayer\_tin,**

&#x20;   **t.taxpayer\_name,**

&#x20;   **t.taxpayer\_type,**

&#x20;   **b.business\_name,**

&#x20;   **pr.property\_location,**

&#x20;   **v.plate\_number,**

&#x20;   **tt.tax\_type\_name,**

&#x20;   **tt.filing\_frequency,**

&#x20;   **tc.centre\_name,**

&#x20;   **tc.district\_name,**

&#x20;   **o.officer\_name,**

&#x20;   **bnk.bank\_name,**

&#x20;   **rt.target\_amount**

**HAVING** 

&#x20;   **SUM(DISTINCT ta.assessed\_amount) > SUM(DISTINCT td.declared\_amount)**

&#x20;   **AND SUM(DISTINCT tp.payment\_amount) > 0**

&#x20;   **AND SUM(DISTINCT ec.outstanding\_amount) > 0;**

