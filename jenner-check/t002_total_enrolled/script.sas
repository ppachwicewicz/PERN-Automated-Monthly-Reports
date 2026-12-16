/* mock inputs for the script's two source tables */
data enrollment;
  input redcap_data_access_group :$12. eligible eligible_decline consented_enrolled nonconsented_enrolled missed_eligible;
  datalines;
Cincinnati 1 0 1 0 0
Cincinnati 1 1 0 0 0
Cincinnati 1 0 1 0 0
Boston 1 0 1 0 0
Boston 1 0 0 1 0
Lima 1 0 0 0 1
;
run;

data pi_contacts;
  input site :$12. db_access :$3. first_enrollment_dt :date9. enrollment_numbers site_pi :$12. pi_email :$20. pi_phone :$12.;
  format first_enrollment_dt date9.;
  datalines;
Cincinnati yes 05JAN2019 2 Dr_A a@site.example 555-0101
Boston yes 12MAR2019 2 Dr_B b@site.example 555-0102
Lima no 01JUN2019 1 Dr_C c@site.example 555-0103
;
run;

proc sql; create table Summary as
select distinct
redcap_data_access_group as site
,pi.db_access
,pi.first_enrollment_dt 
,sum(eligible) as CNT_Eligible
,sum(eligible_decline) as CNT_Decline
,sum(consented_enrolled) as CNT_Enrolled
,pi.enrollment_numbers  as KT_Count_enrolled
,sum(nonconsented_enrolled) as CNT_EnrollError
,sum(missed_eligible) as CNT_Missed_Eligible
,pi.site_pi
,pi.pi_email
,pi.pi_phone
from enrollment e
left join work.pi_contacts pi on e.redcap_data_access_group = pi.site 
group by redcap_data_access_group;run;

proc print data=Summary noobs; run;
