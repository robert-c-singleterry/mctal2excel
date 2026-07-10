Program mctal2excel
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
!
  Use mctal_data_mod
!
  Use parameters_mod
  Use input_file_data_mod
  Use output_file_data_mod
  Use write_data_mod
!
!***********************************************************************
!
! Reads an MCTALLY file and creates an EXCEL formatted file for EXCEL or SIGMAPLOT
!
!***********************************************************************
!
! % mctal2excel <+/- number of tallies to process> <name of the mctal file>
!      +<number of tallies>: with no debug on read_mctal_file
!      -<number of tallies>: with debug on read_mctal_file
!
!***********************************************************************
!
!   Questions that are to be answered in the input deck:
!
!     1) File name for output: <name>.<csv|anything>
!           file name ending in '.csv' produces a CSV file
!           all other extensions produce a columnated ASCII file
!     2) The number of tallies to read
!     3) total = <-1|0|1|2|3>
!          -1: print out tally number with comment
!           0: special output from genxs mctal file for tally 50
!           1: total over all surfaces
!           2: distribution (entry 4) over the inputted surfaces
!           3: total user tally bin (already exists in the tally FT RES)
!     4) independent axis or x-axis value (rows in output) = <0|1|2>
!           0: none
!           1: energy
!           2: cosine
!     5) If total = 2 or 3: <Y|y|anything>
!           Y|y: flux (#/cm^2-MeV)
!           !Y|!y: histogram or current (#/cm^2)
!     6) tally user bin output = <0|1|2|3|4|5>
!           0: no user bins in tally
!           1: no user bin map (raw user bins)
!           2: OLTARIS Z map
!           3: Individual Z map
!           4: grouped Z map
!           5: summed over all user bins
!           6: Segement Divisor bins (no map)
!
!     Loop over Entry 2:
!       tally number from MCNP6 input file F command
!       If total (Q3) = 2 or 3: Surface or cell from the tally
!
!***********************************************************************
!
! Output:
!      Fmt      Q3  Q4  Q5   Q6       Rows       Columns
! AAA: 330/100  2   2   y/n  0        Cosine     <tal>/<err> pairs for all Energy and surf                      (F1 and F2)
!
! BBB: 320/100  2   1   y/n  0        Energy     <tal>/<err> pairs for all Cosine and surf                      (F1 and F2)
! CCC: 310/100  2   1   y/n  1        Energy     <tal>/<err> pairs for all Cosine and U and surf                (F1 and F2)
! EEE: 300/100  2   1   y/n  2/3/4/5  Energy     <tal>/<err> pairs for all Cosine and OLTARIS/Z/GZ/sum and surf (F1 and F2)
! OOO: 320/100  2   1   y/n  6        Energy     <tal>/<err> pairs for all Segments and surf                    (F1 and F2)
!
! FFF: 340/120  1   2        0        surf       <tal>/<err> pairs for all C                                    (F1 and F2)
! GGG: 340/120  1   1        0        surf/cell  <tal>/<err> pairs for all E                                    (F1, F2, F4, and F6)
! HHH: 340/120  1   0        0        surf/cell  <tal>/<err> pair                                               (F1, F2, F4, and F6)
!
! III: 350/120  1   2        1        surf       <tal>/<err> pairs for all U and C                              (F1 and F2)
! JJJ: 340/120  1   1        1        surf       <tal>/<err> pairs for all U and E                              (F1 and F2)
! KKK: 350/120  1   0        1        cell       <tal>/<err> pairs for all U                                    (F4 and F6)
! PPP: 390/120  3   0        1        cell       <tal>/<err> pairs for all total U                              (F4 and F6)
!
! LLL: 360/120  1   2        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and C and surf      (F1 and F2)
! MMM: 360/120  1   1        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and E and surf      (F1 and F2)
! NNN: 370/120  1   0        2/3/4/5  surf/cell  <tal>/<err> pairs for all OLTARIS/Z/GZ/sum and surf/cell       (F1, F2, F4, and F6)
!
! QQQ: set     -1   0                 tally      <tal#>/<comment>                                               (F1, F2, F4, and F6)
!
! DDD: 380/130  0   0        0        Z          <A>/<tal>/<err> triplets for all A's with values for a particlular Z
!
!***********************************************************************
!
    Implicit None
!
!***********************************************************************
! Parameters
!***********************************************************************
!
    Integer(KIND=ikind), Parameter :: IU = 5, OU = 6
!
!***********************************************************************
! Integers
!***********************************************************************
!
    Integer(KIND=ikind) :: LU, i, j, k, l, m, len, status, nloop, ccla, ios
!
!***********************************************************************
! Logicals
!***********************************************************************
!
    Logical :: debug, mctal_ex, Error
!
!***********************************************************************
! Characters
!***********************************************************************
!
    Character(LEN=1024) :: arg, MCTAL_FILE
!
!***********************************************************************
! User defined variables
!***********************************************************************
!
    Type ( Command_Line_Argument_Data ) :: CLAD
    Type ( MCTAL_Data )                 :: MC
    Type ( Input_File_Data )            :: IFD
    Type ( Output_File_Data )           :: OFD
    Type ( Write_Data )                 :: WD
!
!***********************************************************************
! Command line is number of loops (negative means debug in read_mctal)
!***********************************************************************
!
    If ( CLAD%Command_Line_Argument ( 1, arg ) ) Then
       Write (OU,10) 'Questions that are to be answered in the input deck:'
       Write (OU,10) 'Command Line Argument: number of loops (negative for debug)'
       Write (OU,10) '1) File name for output'
       Write (OU,10) '2) The number of tallies to read'
       Write (OU,10) '3) total entry = -1, 0, 1, 2, or 3'
       Write (OU,10) '       -1: tally number and comments'
       Write (OU,10) '        0: genxs output for tally 50'
       Write (OU,10) '        1: total over all surfaces'
       Write (OU,10) '        2: distribution (entry 4) over the inputted surfaces'
       Write (OU,10) '        3: total user bin (already exists for the FT RES bins)'
       Write (OU,10) '4) independant axis variable entry = 0, 1, or 2'
       Write (OU,10) '        0: none'
       Write (OU,10) '        1: energy'
       Write (OU,10) '        2: cosine'
       Write (OU,10) '5) If total = 2 or 3:'
       Write (OU,10) '        Y/y:     plot flux (#/cm^2-MeV)'
       Write (OU,10) '        not Y/y: plot histogram (#/cm^2))'
       Write (OU,10) '6) User tally manipulation = 0, 1, 2, 3, 4, or 5'
       Write (OU,10) '        0: no user bins'
       Write (OU,10) '        1: no user bin map'
       Write (OU,10) '        2: OLTARIS map'
       Write (OU,10) '        3: Z map'
       Write (OU,10) '        4: grouped Z map'
       Write (OU,10) '        5: summed'
       Write (OU,10) '7) loop over 2):tally number from MCNP6'
       Write (OU,10) '        1: tally number from MCNP6'
       Write (OU,10) '        2: If total entry = 2 or 3: Surface or cell from the tally'
       Go To 999
    End If
    Read ( arg, *, iostat=ios ) nloop
    If ( ios .ne. 0_ikind ) Then
       Write (OU,12) 'I/O Error Number = ', ios
       Write (OU,11) 'arg = ', trim(arg)
       Go To 999
    End If
!
    debug = .false.
    If ( nloop .lt. 0_ikind ) Then
       debug = .true.
       nloop = -nloop
    End If
    Write (OU,13) 'Looping ', nloop, ' times'
!
!***********************************************************************
! Command line name of mctal file
!***********************************************************************
!
    If ( CLAD%Command_Line_Argument ( 2, arg ) ) Then
       MCTAL_FILE = 'mctally.dat'
    Else
       MCTAL_FILE = trim(arg)
    End If
    Inquire ( file=MCTAL_FILE, exist=mctal_ex )
    If ( mctal_ex ) Then
       Write (OU,11) 'The MCTAL filename used: ', trim(MCTAL_FILE)
    Else
       Write (OU,10) 'The mctal file does not exist: ', trim(MCTAL_FILE)
       Go To 999
    End If
!
!***********************************************************************
! Read the MCTAL file and place the data in the common for use
!***********************************************************************
!
    Write (OU,10) 'Reading mctally.dat'
    Open ( newunit=LU, file=MCTAL_FILE, status='old' )
    Call MC%Read_MCTAL ( LU, debug )
    Close ( unit=LU )
!
!***********************************************************************
! Loop over the number of files to produce
!***********************************************************************
!
    Do ccla = 1_ikind, nloop
!
       Write (OU,12) '**************************  Start of Loop ', ccla
!
!***********************************************************************
! Get input from user
!***********************************************************************
!
       Call IFD%Read_Input_File ( IU, OU, MC, Error )
       If ( Error ) Then
          Write (OU,10) 'Error in Read_Input_File'
          Go To 999
       End If
!
!***********************************************************************
! Check if not the tally/comment output
!***********************************************************************
!
       If ( IFD%total .ne. number_comment ) Then
!
!***********************************************************************
! Set and Check maximum number of energy bins
!***********************************************************************
!
          OFD%maxE = OFD%Max_Bins ( IFD%number_tallies, IFD%ital, MC%Ebnum, MC%tenergy, Error )
          If ( Error ) Then
             Write (OU,10) 'Energy Bins did not check out'
             Go To 999
          End If
!
!***********************************************************************
! Set and Check maximum number of cosine bins
!***********************************************************************
!
          OFD%maxC = OFD%Max_Bins ( IFD%number_tallies, IFD%ital, MC%Cbnum, MC%tcos, Error )
          If ( Error ) Then
             Write (OU,10) 'Cosine Bins did not check out'
             Go To 999
          End If
!
!***********************************************************************
! Set and Check maximum number of segment bins
!***********************************************************************
!
          OFD%maxS = OFD%Max_Bins ( IFD%number_tallies, IFD%ital, MC%Sbnum, MC%tseg, Error )
          If ( Error ) Then
             Write (OU,10) 'Segment Bins did not check out'
             Go To 999
          End If
!
!***********************************************************************
! Set and Check User Bins (for isotopes only)
!***********************************************************************
!
          Call OFD%Max_User_Bins ( MC%ntal, MC%Ubnum, MC%tuser )
!
!***********************************************************************
! Check that user bins are appropriate and get the data out of the user bins in the proper format
!***********************************************************************
!
          If ( OFD%Set_and_Check_User_Bins ( OU, IFD%utal, IFD%number_tallies, IFD%mtal, IFD%ital, MC ) ) Then
             Write (OU,10) 'User Bins did not check out'
             Go To 999
          End If
!
!***********************************************************************
! End of check for tally/comment
!***********************************************************************
!
       End If
!
!***********************************************************************
! Write the data out in 2D plots
!***********************************************************************
!
       Write (OU,10) 'Writting data to 2D file'
!
       Open ( newunit=LU, file=IFD%outfile, status='replace' )
!
!***********************************************************************
! AAA (2 2 y/n 0)
!***********************************************************************
!
       If      ( ( IFD%total .eq. total_dist_inp )  .and.  ( IFD%indep .eq. indep_cosine )  .and.  ( IFD%utal .eq. utal_none )   ) Then
          Call WD%AAA ( LU, IFD, OFD, MC )
!
!***********************************************************************
! BBB (2 1 y/n 0)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_dist_inp )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. utal_none )   ) Then
          Call WD%BBB ( LU, IFD, OFD, MC )
!
!***********************************************************************
! CCC (2 1 y/n 1)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_dist_inp )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. utal_no_map ) ) Then
          Call WD%CCC ( LU, IFD, OFD, MC )
!
!***********************************************************************
! DDD (0 0 0)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. genxs )           .and.  ( IFD%indep .eq. indep_none )    .and.  ( IFD%utal .eq. utal_none )   ) Then
          Call WD%DDD ( LU, IFD, OFD, MC )
!
!***********************************************************************
! EEE (2 1 y/n 2/3/4/5)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_dist_inp )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. utal_OLTARIS_map  .or.  IFD%utal .eq. utal_Z_map  .or.  IFD%utal .eq. utal_GZ_map  .or.  IFD%utal .eq. utal_sum ) ) Then
          Call WD%EEE ( LU, IFD, OFD, MC )
!
!***********************************************************************
! FFF (1 2 0)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_cosine )  .and.  ( IFD%utal .eq. utal_none ) ) Then
          Call WD%FFF ( LU, IFD, OFD, MC )
!
!***********************************************************************
! GGG (1 1 0)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. utal_none ) ) Then
          Call WD%GGG ( LU, IFD, OFD, MC )
!
!***********************************************************************
! HHH (1 0 0)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_none )    .and.  ( IFD%utal .eq. utal_none ) ) Then
          Call WD%HHH ( LU, IFD, OFD, MC )
!
!***********************************************************************
! III (1 2 1)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_cosine )  .and.  ( IFD%utal .eq. utal_no_map ) ) Then
          Call WD%III ( LU, IFD, OFD, MC )
!
!***********************************************************************
! JJJ (1 1 1)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. utal_no_map ) ) Then
          Call WD%JJJ ( LU, IFD, OFD, MC )
!
!***********************************************************************
! KKK (1 0 1)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_none )  .and.  ( IFD%utal .eq. utal_no_map ) ) Then
          Call WD%KKK ( LU, IFD, OFD, MC )
!
!***********************************************************************
! LLL (1 2 2/3/4/5)
!***********************************************************************
!  
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_cosine )  .and.  ( IFD%utal .eq. utal_OLTARIS_map  .or.  IFD%utal .eq. utal_Z_map  .or.  IFD%utal .eq. utal_GZ_map  .or.  IFD%utal .eq. utal_sum ) ) Then
          Call WD%LLL ( LU, IFD, OFD, MC )
!
!***********************************************************************
! MMM (1 1 2/3/4/5)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. utal_OLTARIS_map  .or.  IFD%utal .eq. utal_Z_map  .or.  IFD%utal .eq. utal_GZ_map  .or.  IFD%utal .eq. utal_sum ) ) Then
          Call WD%MMM ( LU, IFD, OFD, MC )
!
!***********************************************************************
! NNN (1 0 2/3/4/5)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_surf )  .and.  ( IFD%indep .eq. indep_none )  .and.  ( IFD%utal .eq. utal_OLTARIS_map  .or.  IFD%utal .eq. utal_Z_map  .or.  IFD%utal .eq. utal_GZ_map  .or.  IFD%utal .eq. utal_sum ) ) Then
          Call WD%NNN ( LU, IFD, OFD, MC )
!
!***********************************************************************
! OOO (2 1 y/n 6)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_dist_inp )  .and.  ( IFD%indep .eq. indep_energy )  .and.  ( IFD%utal .eq. segment_div ) ) Then
          Call WD%OOO ( LU, IFD, OFD, MC )
!
!***********************************************************************
! PPP (3 0 1)
!***********************************************************************
!
       Else If ( ( IFD%total .eq. total_dist_tot )  .and.  ( IFD%indep .eq. indep_none )  .and.  ( IFD%utal .eq. utal_no_map ) ) Then
          Call WD%PPP ( LU, IFD, OFD, MC )
!
!***********************************************************************
! QQQ (-1 0 0)
!***********************************************************************
!
       Else If ( IFD%total .eq. number_comment ) Then
          Call WD%QQQ ( LU, IFD, OFD, MC )
!
!***********************************************************************
! Combination not done yet
!***********************************************************************
!
       Else
!
          Write (OU,10) '*******************************  Write routine not implemented yet!!!!'
          Write (OU,15) 'entry ', ccla, ' out of ', nloop
          Write (OU,11) 'Filename    = ', trim(IFD%outfile)
          Write (OU,12) 'total       = ', IFD%total
          Write (OU,12) 'indep       = ', IFD%indep
          Write (OU,16) 'permev      = ', IFD%permev
          Write (OU,12) 'utal        = ', IFD%utal
!
       End If
!
!***********************************************************************
! Close file
!***********************************************************************
!
       Close ( unit=LU )
!
!***********************************************************************
! End of loop
!***********************************************************************
!
    End Do
!
!***********************************************************************
! Stop Program
!***********************************************************************
!
    Stop 'mctal2excel Finished Successfully'
!
999 Continue
    Write (*,'(a)') '***********************************************************************************************************************************************************************************'
    Write (*,'(a)') '***********************************************************************************************************************************************************************************'
    Write (*,'(a)') '                                                                               mctal2excel Aborted'
    Write (*,'(a)') '***********************************************************************************************************************************************************************************'
    Write (*,'(a)') '***********************************************************************************************************************************************************************************'
    Error Stop "Program aborted: mctal2excel"
!
!***********************************************************************
! Format Statements
!***********************************************************************
!
10  Format ( a )
11  Format ( a, a )
12  Format ( a, i6 )
13  Format ( a, i6, a )
14  Format ( a, i6, i6 )
15  Format ( a, i6, a, i6 )
16  Format ( a, l1 )
!
End Program mctal2excel
