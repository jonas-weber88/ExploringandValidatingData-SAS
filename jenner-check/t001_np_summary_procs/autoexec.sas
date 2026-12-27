options obs=100; /* cap input rows for the captured run */
/* sample stand-in for the course table pg1.np_summary */
libname pg1 ".";
data pg1.np_summary;
  length Reg $2 Type $20 ParkName $40;
  input Reg $ Type $ ParkName & $40. DayVisits TentCampers RVCampers;
  datalines;
PW NP Yosemite National Park  4000000 120000 60000
PW NP Zion National Park  3500000 90000 70000
IM NP Yellowstone National Park  4200000 150000 110000
IM NP Grand Teton National Park  3000000 70000 50000
SE NP Great Smoky Mountains National Park  12000000 80000 40000
SE NPRES Big Cypress National Preserve  900000 5000 .
AK NPRES Denali National Preserve  500000 3000 2000
PW NM Muir Woods National Monument  1000000 0 0
IM NM Devils Tower National Monument  400000 20000 10000
NE NP Acadia National Park  3300000 30000 25000
;
run;
