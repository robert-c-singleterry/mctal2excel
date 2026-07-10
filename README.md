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
     3) total = <-1|0|1|2|3>
          -1: print out tally number with comment
           0: special output from genxs mctal file for tally 50
           1: total over all surfaces
           2: distribution (entry 4) over the inputted surfaces
           3: total user tally bins (already exists in the tally FT RES)
     4) independent axis or x-axis value (rows in output) = <0|1|2>
           0: none
           1: energy
           2: cosine
     5) If Q3 total = 2 or 3: <Y|y|anything>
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

# Cross section tallies

If cross sections or yields are wanted from a properly formatted mctal file, then the `${datapath}/genxs_tallies.dat` file is used.  This brings in the potential tally number (checked to see if it exists in the mctal file), an input flag (1, 2, or 3), and the csv file name (minus the extension).  The DDD subroutine is used to output the data for the 50 tally (residual nuclei). The tally numbers are set when the GENXS MCNP card is used and reflected in the `genxs_tallies` file.  For an input flag, these inputs are used:

| Input flag | Q2   | Q3   | Q4   | Q5   | Q6   | Tallies          |
| :---       | :--- | :--- | :--- | :--- | :--- | :---             |
| 1          | 1    | 2    | 1    | n    | 0    | 1000+ (see file) |
| 2          | 1    | 1    | 0    | N/A  |      | 10/20/30/40      |
| 3          | 1    | 0    | 0    | N/A  | 0    | 50               |

# Subroutines that produce the output from the question answers:

 Output:
 ```
               Question answers      Output
      Fmt      Q3  Q4  Q5   Q6       Rows       Columns
 AAA: 330/100  2   2   y/n  0        Cosine     <tal>/<err> pairs for all Energy and surf                      (F1 and F2)

 BBB: 320/100  2   1   y/n  0        Energy     <tal>/<err> pairs for all Cosine and surf                      (F1 and F2)
 CCC: 310/100  2   1   y/n  1        Energy     <tal>/<err> pairs for all Cosine and U and surf                (F1 and F2)
 EEE: 300/100  2   1   y/n  2/3/4/5  Energy     <tal>/<err> pairs for all Cosine and OLTARIS/Z/GZ/sum and surf (F1 and F2)
 OOO: 320/100  2   1   y/n  6        Energy     <tal>/<err> pairs for all Segments and surf                    (F1 and F2)

 FFF: 340/120  1   2        0        surf       <tal>/<err> pairs for all C                                    (F1 and F2)
 GGG: 340/120  1   1        0        surf/cell  <tal>/<err> pairs for all E                                    (F1, F2, F4, and F6)
 HHH: 340/120  1   0        0        surf/cell  <tal>/<err> pair                                               (F1, F2, F4, and F6)

 III: 350/120  1   2        1        surf       <tal>/<err> pairs for all U and C                              (F1 and F2)
 JJJ: 340/120  1   1        1        surf       <tal>/<err> pairs for all U and E                              (F1 and F2)
 KKK: 350/120  1   0        1        cell       <tal>/<err> pairs for all U                                    (F4 and F6)
 PPP: 390/120  3   0        1        cell       <tal>/<err> pairs for all total U                              (F4 and F6)

 LLL: 360/120  1   2        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and C and surf      (F1 and F2)
 MMM: 360/120  1   1        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and E and surf      (F1 and F2)
 NNN: 370/120  1   0        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and surf/cell       (F1, F2, F4, and F6)

 QQQ: set     -1   0                 tally     <tally #>/<comment>                                             (F1, F2, F4, and F6) 

 DDD: 380/130  0   0        0        Z          <A>/<tal>/<err> triplets for all A's with values for a particlular Z (tally 50 for GENXS output)
```

# Current version of the `genxs_tallies.dat` file

Note that the tally number 9990 does not get printed out in the current version as it does not appear as a tally number in MCNP6 but is listed as a potential output in GENXS.  This appears to be a Los Alamos issue and not this project's issue.  This of course will need to be updated when Los Alamos updates MCNP.

```
1050  1   proton
1010  1   neutron
1060  1   pi_plus
1080  1   pi_zero
1070  1   pi_minus
1150  1   k_plus
1170  1   k0
1180  1   Ak0
1160  1   k_minus
9990  1   Aproton
9990  1   Aneutron
1210  1   deuteron
1220  1   triton
1230  1   helion
1240  1   alpha
1020  1   photon
1030  1   electron
1040  1   positron
9990  1   mu_minus
9990  1   mu_plus
9990  1   nu_e
9990  1   Anu_e
9990  1   nu_m
9990  1   Anu_m
1250  1   lambda0
1260  1   sigma_plus
1270  1   sigma_minus
9990  1   xi0
9990  1   xi_minus
9990  1   omega_minus
9990  1   Alambda0
9990  1   Asigma_plus
9990  1   Asigma_minus
9990  1   Axi0
9990  1   xi_plus
9990  1   Aomega_minus
1990  1   elastic_scatter
1980  1   elastic_recoil
10    2   residual_Z
20    2   mean_recoil_Z
30    2   residual_A
40    2   mean_recoil_A
50    3   residual_ZA
```

# Things to be done

1. fix this file! (make it a regular format like the others)
2. make MCTAL_READ private
3. make the app file more moduler (hide the guts in the input/output/write) and have 1 call and 1 module used in the app

