# Description

Reads an MCTALLY file and creates an EXCEL formatted file for EXCEL or SIGMAPLOT

% mctal2excel <+/- number of tallies to process> <name of the mctal file>

where
    +<number of tallies>: with no debug on read_mctal_file
    -<number of tallies>: with debug on read_mctal_file



## Questions that are to be answered in the input deck:

     1) File name for output: <name>.<csv|anything>
           file name ending in '.csv' produces a CSV file
           all other extensions produce a columnated ASCII file
     2) The number of tallies to read

     3) total = <0|1|2|3>
           0: special output from genxs mctal file for tally 50
           1: total over all surfaces
           2: distribution (entry 4) over the inputted surfaces
           3: total user tally bins (already exists in the tally FT RES)
     4) independent axis or x-axis value (rows in output) = <0|1|2>
           0: none
           1: energy
           2: cosine
     5) If total = 2 or 3: <Y|y|anything>
           Y|y: flux (#/cm^2-MeV)
           !Y|!y: histogram or current (#/cm^2)
     6) tally user bin output = <0|1|2|3|4|5>
           0: no user bins in tally
           1: no user bin map (raw user bins)
           2: OLTARIS Z map
           3: Individual Z map
           4: grouped Z map
           5: summed over all user bins
           6: Segement Divisor bins (no map)

     Loop over Entry 2:
       tally number from MCNP6 input file F command
       If total (Q3) = 2 or 3: Surface or cell from the tally

# Subroutines that produce the output from the question answers:

 Output:
 ```
      Fmt      Q3  Q4  Q5   Q6       Rows       Columns
 AAA: 330/100  2   2   y/n  0        Cosine     <tal>/<err> pairs for all Energy and surf                      (F1 and F2)

 BBB: 320/100  2   1   y/n  0        Energy     <tal>/<err> pairs for all Cosine and surf                      (F1 and F2)
 CCC: 310/100  2   1   y/n  1        Energy     <tal>/<err> pairs for all Cosine and U and surf                (F1 and F2)
 EEE: 300/100  2   1   y/n  2/3/4/5  Energy     <tal>/<err> pairs for all Cosine and OLTARIS/Z/GZ/sum and surf (F1 and F2)
 OOO: ???/???  2   1   y/n  6        Energy     <tal>/<err> pairs for all Segments and surf                    (F1 and F2)

 FFF: 340/120  1   2        0        surf       <tal>/<err> pairs for all C                                    (F1 and F2)
 GGG: 340/120  1   1        0        surf/cell  <tal>/<err> pairs for all E                                    (F1, F2, F4, and F6)
 HHH: 340/120  1   0        0        surf/cell  <tal>/<err> pair                                               (F1, F2, F4, and F6)

 III: 350/120  1   2        1        surf       <tal>/<err> pairs for all U and C                              (F1 and F2)
 JJJ: 340/120  1   1        1        surf       <tal>/<err> pairs for all U and E                              (F1 and F2)
 KKK: 350/120  1   0        1        cell       <tal>/<err> pairs for all U                                    (F4 and F6)
 PPP: 350/120  3   0        1        cell       <tal>/<err> pairs for all total U                              (F4 and F6)

 LLL: 360/120  1   2        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and C and surf      (F1 and F2)
 MMM: 360/120  1   1        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and E and surf      (F1 and F2)
 NNN: 370/120  1   0        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and surf/cell       (F1, F2, F4, and F6)

 DDD: 300/130  0   0        0        Z          <A>/<tal>/<err> triplets for all A's with values for a particlular Z
```