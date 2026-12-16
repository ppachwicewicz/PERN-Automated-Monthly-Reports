/* mock REDCap extract: same column names the script reads */
data redcap;
  input usubjid :$10. redcap_data_access_group :$12. sdage sddiag sdhosp sdpneum sdlung sdheart sdimmun sdsickle sdchronic sdconsent dmeddisp pfcont1 pfsuccess1 pfcont2 pfsuccess2 pfcont3 pfsuccess3 pfcont4 pfsuccess4 pfcont5 pfsuccess5 pfdoct kapexam;
  datalines;
1001-001 Cincinnati 1 1 0 0 0 0 0 0 0 .  . . . . . . . . . . . . .
1001-002 Cincinnati 1 1 0 0 0 0 0 0 0 1  1 . . . . . . . . . . . 1
1001-003 Cincinnati 1 1 0 0 0 0 0 0 0 1  2 1 0 . . . . . . . . 0 2
1001-004 Cincinnati 1 1 0 0 0 0 0 0 0 1  3 2 1 . . . . . . . . 0 1
1002-001 Boston     1 1 0 0 0 0 0 0 0 1  1 88 . . . . . . . . . . .
1002-002 Boston     1 1 0 0 0 0 0 0 0 1  2 1 0 1 0 . . . . . . . 1
1002-003 Boston     1 1 0 0 0 0 0 0 0 1  4 1 0 1 0 1 0 1 0 1 0 1 1
1002-004 Boston     0 1 0 0 0 0 0 0 0 .  . . . . . . . . . . . . .
1003-001 Lima       1 1 0 0 0 0 0 0 0 1  1 1 0 1 0 1 1 . . . . 0 2
1003-002 Lima       1 1 0 0 0 0 0 0 0 1  3 99 . . . . . . . . . 99 .
;
run;


Proc sql;
	create table subjfollowup as
		select distinct
			usubjid
			,redcap_data_access_group
      
			,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
			and sdimmun = 0 and sdsickle = 0 and sdchronic = 0 and sdconsent=.))
		then 1 else 0 end)
	as FU_Needs_Consent
  
			,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
			and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
			and ((dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4)))
		then 1 else 0 end)
	as FU_Disp_Response_Present

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
			and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
			and ((dmeddisp=.)))
		then 1 else 0 end)
	as FU_Disp_No_Response

		,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
		and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
		and (pfcont1=1 or pfcont1=2 or pfcont1=3 or pfcont1=99))
	then 1 else 0 end)
as FU_1stContactMade

	,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
	and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
	and (dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4) 
	and (pfcont1=. and pfsuccess1=. and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99)))
then 1 else 0 end)
as FU_Pending_Attempt1

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4) 
and (pfcont1=1 or pfcont1=2 or pfcont1=3 or pfcont1=99) and (pfsuccess1=. or pfsuccess1=0) 
and (pfcont2=. and pfsuccess2=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
then 1 else 0 end)
as FU_Pending_Attempt2

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4) 
and (pfcont2=1 or pfcont2=2 or pfcont2=3 or pfcont2=99) and (pfsuccess2=. or pfsuccess2=0) 
and (pfcont3=. and pfsuccess3=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
then 1 else 0 end)
as FU_Pending_Attempt3

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4) 
and (pfcont3=1 or pfcont3=2 or pfcont3=3 or pfcont3=99) and (pfsuccess3=. or pfsuccess3=0) 
and (pfcont4=. and pfsuccess4=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
then 1 else 0 end)
as FU_Pending_Attempt4

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4) 
and (pfcont4=1 or pfcont4=2 or pfcont4=3 or pfcont4=99) and (pfsuccess4=. or pfsuccess4=0) 
and (pfcont5=. and pfsuccess5=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
then 1 else 0 end)
as FU_Pending_Attempt5

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4) 
and (pfcont1=88))
then 1 else 0 end)
as FU_NA_Admitted

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0 and sdconsent = 1)
and (pfdoct=.
OR
((pfcont1=. and pfsuccess1=. and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
OR ((pfcont1=1 or pfcont1=2 or pfcont1=3 or pfcont1=99) and (pfsuccess1=. or pfsuccess1=0) 
and (pfcont2=. and pfsuccess2=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
OR ((pfcont2=1 or pfcont2=2 or pfcont2=3 or pfcont2=99) and (pfsuccess2=. or pfsuccess2=0) 
and (pfcont3=. and pfsuccess3=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
OR ((pfcont3=1 or pfcont3=2 or pfcont3=3 or pfcont3=99) and (pfsuccess3=. or pfsuccess3=0) 
and (pfcont4=. and pfsuccess4=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99))
OR ((pfcont4=1 or pfcont4=2 or pfcont4=3 or pfcont4=99) and (pfsuccess4=. or pfsuccess4=0) 
and (pfcont5=. and pfsuccess5=.) and (pfdoct=. or pfdoct=0 or pfdoct=1 or pfdoct=99)))))
then 1 else 0 end)
as FU_PENDING

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0 and sdconsent = 1)
and ((dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4))and 
((pfdoct=0 or pfdoct=1 or pfdoct=99) and (pfsuccess1=1 or pfsuccess2=1 or pfsuccess3=1 or pfsuccess4=1 or pfsuccess5=1)))
then 1 else 0 end)
as FU_Successful

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0 and sdconsent = 1)
and ((dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4))and 
((pfdoct=1 or pfdoct=2 or pfdoct=99) and pfsuccess5=0))
then 1 else 0 end)
as FU_Unsuccessful

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and ((dmeddisp=1 or dmeddisp=2 or dmeddisp=3 or dmeddisp=4))and (pfdoct=.))
then 1 else 0 end)
as FU_Return_Needs_Response

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (kapexam=1))
then 1 else 0 end)
as Kappa_Conducted

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (kapexam=2))
then 1 else 0 end)
as Kappa_Not_Conducted

,(case when((sdage = 1 and sddiag = 1 and sdhosp = 0 and sdpneum = 0 and sdlung = 0 and sdheart = 0
and sdimmun = 0 and sdsickle = 0 and sdchronic = 0)
and (kapexam=.))
then 1 else 0 end)
as Kappa_No_Response

from redcap
order by usubjid;
run;

*Site specific follow-up metrics;
proc sql;
	create table sitefollowup as
		select
			redcap_data_access_group as site
			,sum(FU_Needs_Consent) as FU_Needs_Consent
			,sum(FU_Disp_Response_Present) as FU_Disp_Response_Present
			,sum(FU_Disp_No_Response) as FU_Disp_No_Response
			,sum(FU_1stContactMade) as FU_1stContactMade
			,sum(FU_Pending_Attempt1) as FU_Pending_Attempt1
			,sum(FU_Pending_Attempt2) as FU_Pending_Attempt2
			,sum(FU_Pending_Attempt3) as FU_Pending_Attempt3
			,sum(FU_Pending_Attempt4) as FU_Pending_Attempt4
			,sum(FU_Pending_Attempt5) as FU_Pending_Attempt5
			,sum(FU_NA_Admitted) as FU_NA_Admitted
			,sum(FU_PENDING) as FU_PENDING
			,sum(FU_Successful) as FU_Successful
			,sum(FU_Unsuccessful) as FU_Unsuccessful
			,sum(FU_Return_Needs_Response) as FU_Return_Needs_Response
			,sum(Kappa_Conducted) as Kappa_Conducted
			,sum(Kappa_Not_Conducted) as Kappa_Not_Conducted
			,sum(Kappa_No_Response) as Kappa_No_Response
		from subjfollowup
			group by redcap_data_access_group;run;

proc print data=sitefollowup noobs; run;
