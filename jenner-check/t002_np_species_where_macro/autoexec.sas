options obs=100; /* cap input rows for the captured run */
/* sample stand-in for the course table pg1.np_species */
libname pg1 ".";
data pg1.np_species;
  length Species_ID $10 Category $10 Scientific_Name $30 Common_Names $30 Abundance $12 Conservation_Status $20;
  input Species_ID $ Category $ Scientific_Name & $30. Common_Names & $30. Abundance & $12. Conservation_Status & $20.;
  datalines;
YOSE-1001 Mammal Ursus americanus  Black Bear  Common  Species of Concern
YOSE-1002 Mammal Puma concolor  Mountain Lion  Uncommon  Species of Concern
YOSE-1003 Mammal Marmota flaviventris  Yellow-bellied Marmot  Abundant  Not Listed
YOSE-2001 Bird Aquila chrysaetos  Golden Eagle  Rare  Protected
ZION-1001 Mammal Ovis canadensis  Bighorn Sheep  Uncommon  Not Listed
ZION-2001 Bird Gymnogyps californianus  California Condor  Rare  Endangered
ZION-2002 Bird Falco peregrinus  Peregrine Falcon  Uncommon  Species of Concern
ZION-2003 Bird Cyanocitta stelleri  Steller's Jay  Common  Not Listed
;
run;
