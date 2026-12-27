options obs=100; /* cap input rows for the captured run */
/* sample stand-ins for the course tables pg1.np_summary, pg1.eu_occ, pg1.np_traffic */
libname pg1 ".";
data pg1.np_summary;
  length Type $20 ParkName $40;
  input Type $ ParkName & $40.;
  datalines;
NP Yosemite National Park
NPRES Big Cypress National Preserve
NPRES Denali National Park and Preserve
NM Muir Woods National Monument
;
run;
data pg1.eu_occ;
  input Hotel ShortStay Camp;
  datalines;
. . .
50000000 2000 3000
30000000 . 1000
. . .
45000000 500 .
;
run;
data pg1.np_traffic;
  length ParkName $30 Location $30;
  input ParkName & $30. Location & $30. Count;
  datalines;
Acadia National Park  MAIN ENTRANCE  120
Acadia National Park  Main Entrance  80
Zion National Park  MAIN ENTRANCE  0
Zion National Park  East Entrance  55
Yosemite National Park  Main Entrance  300
Yosemite National Park  MAIN ENTRANCE NORTH  210
;
run;
