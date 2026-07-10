Submodule ( input_file_data_mod ) input_file_data_smod
!
  Use kind_parameters_mod
  Use parameters_mod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Read_Input_File
!
     Use string_data_mod
!
    Integer(KIND=ikind)  :: i, j
    Character(LEN=2)     :: ctemp
    Type ( String_Data ) :: SD
!
!***********************************************************************
! Set success
!***********************************************************************
!
    Error = .false.
!
!***********************************************************************
! Q1: Get the output file name
!***********************************************************************
!
    Write (OU,15)
    Write (OU,10) 'The file name for output:'
    Read  (IU,* ) IFD%outfile
    Write (OU,11) 'You named the output file: ', trim(IFD%outfile)
!
!***********************************************************************
! Determine output type by extension of the file name
!      If .csv -> csv file output
!      If not .csv -> regular spaced output
!***********************************************************************
!
    If ( SD%String_Compare ( IFD%outfile ( len_trim(IFD%outfile)-3:len_trim(IFD%outfile) ), '.csv' ) ) Then
       IFD%CSV = .true.
    Else
       IFD%CSV = .false.
    End If
!
!***********************************************************************
! Q2: Get the number of tallies to extract
!***********************************************************************
!
    Write (OU,15)
    Write (OU,10) 'How many tallies do you want to plot?'
    Read  (IU,* ) IFD%number_tallies
    Write (OU,12) 'You want this many tallies: ', IFD%number_tallies
!
!***********************************************************************
! Q3: Get total flag
!***********************************************************************
!
    Write (OU,15)
    Write (OU,10) 'Do you want (-1) Tally Comment Output, (0) GENXS output, (1) totals over all surfaces, (2) distributions over inputted surfaces, or (3) total bin from the FT RES user bins?'
    Read (IU,*) ctemp
    If      ( SD%String_Compare ( ctemp, '-1' ) ) Then
       IFD%total = number_comment
       Write (OU,10) 'You want the tally number and comments writen out'
    Else If ( SD%String_Compare ( ctemp,  '0' ) ) Then
       IFD%total = genxs
       Write (OU,10) 'You want the special GENXS output for Tally 50'
       Write (OU,10) 'Reading in the isotopes_tracked.dat file'
       Call MC%Initialize_Isotopes_Tracked ()
    Else If ( SD%String_Compare ( ctemp,  '1' ) ) Then
       IFD%total = total_surf
       Write (OU,10) 'You want the totals over all surfaces'
    Else If ( SD%String_Compare ( ctemp,  '2' ) ) Then
       IFD%total = total_dist_inp
       Write (OU,10) 'You want the distributions over the inputted surfaces'
    Else If ( SD%String_Compare ( ctemp,  '3' ) ) Then
       IFD%total = total_dist_tot
       Write (OU,10) 'You want the total bin from the FT RES user bins'
    Else
       Write (OU,11) 'Input needs to be 0, 1, 2, or 3 - your input is: ', trim(ctemp)
       Error = .true.
       Go To 9
    End If
!
!***********************************************************************
! Q4: Get independant data flag
!***********************************************************************
!
    Write (OU,15)
    If ( IFD%total .eq. total_dist_inp ) Then
       Write (OU,10) 'Do you want the distribution over (x-axis or independent value) Energy (1) or Cosine (2)'
       Read (IU,*) ctemp
       If      ( SD%String_Compare ( ctemp, '1' ) ) Then
          IFD%indep = indep_energy
          Write (OU,10) 'You want the distributions by energy (independent axis plots - energy)'
       Else If ( SD%String_Compare ( ctemp, '2' ) ) Then
          IFD%indep = indep_cosine
          Write (OU,10) 'You want the distributions by cosine (independent axis plots - cosine)'
       Else
          Write (OU,11) 'Input needs to be 1 or 2 - your input is: ', trim(ctemp)
          Error = .true.
          Go To 9
       End If
    Else If ( ( IFD%total .eq. total_surf )  .or.  ( IFD%total .eq. genxs ) ) Then
       Write (OU,10) 'Do you want the total over (x-axis or independent value) Nothing (0), Energy (1), or Cosine (2)'
       Read (IU,*) ctemp
       If      ( SD%String_Compare ( ctemp, '0' ) ) Then
          IFD%indep = indep_none
          Write (OU,10) 'You want the totals by nothing (no cosine/energy bins) and just a single value or by Z for GENXS output'
       Else If ( SD%String_Compare ( ctemp, '1' ) ) Then
          IFD%indep = indep_energy
          Write (OU,10) 'You want the totals by energy (independent axis plots - energy)'
       Else If ( SD%String_Compare ( ctemp, '2' ) ) Then
          IFD%indep = indep_cosine
          Write (OU,10) 'You want the totals by cosine (independent axis plots - cosine)'
       Else
          Write (OU,11) 'Input needs to be 0, 1, or 2 - your input is: ', trim(ctemp)
          Error = .true.
          Go To 9
       End If
    Else If ( IFD%total .eq. total_dist_tot ) Then
       Write (OU,10) 'Do you want the total over (x-axis or independent value) Nothing (0)'
       Read (IU,*) ctemp
       If ( SD%String_Compare ( ctemp, '0' ) ) Then
          IFD%indep = indep_none
          Write (OU,10) 'You want the totals by nothing (no cosine/energy bins) and just a single value'
       Else
          Write (OU,11) 'Input needs to be 0 - your input is: ', trim(ctemp)
          Error = .true.
          Go To 9
       End If
    End If
!
!***********************************************************************
! Output per MeV?
!***********************************************************************
!
    Write (OU,15)
    If ( IFD%total .eq. total_dist_inp ) Then
       Write (OU,10) 'Output in per MeV (y/n)?'
       Read (IU,*) ctemp
       If ( SD%String_Compare ( ctemp, 'y' ) ) then
          IFD%permev = .true.
          Write (OU,10) 'Output in per MeV units'
       Else
          IFD%permev = .false.
          Write (OU,10) 'Output in MCNP units'
       End If
    Else
       IFD%permev = .false.
    End If
!
!***********************************************************************
! User bin flag
!***********************************************************************
!
    Write (OU,15)
    Write (OU,10) 'User Bins (Isotopes, Z>2):: 0) No User Bins Exist, 1) No Map, 2) Map MCNP6 Isotopes to OLTARIS Isotopes, 3) Map MCNP5 Isotopes by Z, 4) Map MCNP6 Isotopes to Z Groups, 5) All values summed'
    Read (IU, *) ctemp
    If      ( SD%String_Compare ( ctemp, '0' ) ) Then
       IFD%utal = utal_none
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is No User Bins Exist'
    Else If ( SD%String_Compare ( ctemp, '1' ) ) Then
       IFD%utal = utal_no_map
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is User Bins with No Map'
    Else If ( SD%String_Compare ( ctemp, '2' ) ) Then
       IFD%utal = utal_OLTARIS_map
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is MCNP6 to OLTARIS Isotopes'
    Else If ( SD%String_Compare ( ctemp, '3' ) ) Then
       IFD%utal = utal_Z_map
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is MCNP6 to Z'
    Else If ( SD%String_Compare ( ctemp, '4' ) ) Then
       IFD%utal = utal_GZ_map
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is MCNP6 to Groups of Zs: 3-10, 11-20, 21-30, 31+'
    Else If ( SD%String_Compare ( ctemp, '5' ) ) Then
       IFD%utal = utal_sum
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is MCNP6 to sum all values'
    Else If ( SD%String_Compare ( ctemp, '6' ) ) Then
       IFD%utal = segment_div
       Write (OU,13) 'Map Flag is ', IFD%utal, ' which is by segment divisor'
    Else
       Write (OU,11) 'Map Flag must be 0 to 6, it is ', trim(ctemp)
       Error = .true.
       Go To 9
    End If
!
!***********************************************************************
! Allocating memory
!***********************************************************************
!
    Allocate ( IFD%mtal  (IFD%number_tallies), IFD%surfcell(IFD%number_tallies) )
    Allocate ( IFD%found1(IFD%number_tallies), IFD%found2  (IFD%number_tallies) )
    Allocate ( IFD%ital  (IFD%number_tallies), IFD%isuf    (IFD%number_tallies) )
    IFD%ital = 0_ikind
    IFD%isuf = 0_ikind
!
!***********************************************************************
! Loop over tallies
!***********************************************************************
!
    Do i = 1_ikind, IFD%number_tallies
!
!***********************************************************************
! If just printing tally numbers and comments, skip!
!***********************************************************************
!
       If ( IFD%total .eq. number_comment ) Exit
!
!***********************************************************************
! get input for tallies and surface, cell, or total for that tally
!    for cross section tallies (tally mod 10 = 0), set surface = 1
!***********************************************************************
!
       Write (OU,15)
       Write (OU,10) 'What is the tally number you like to print?'
       Read (IU,*) IFD%mtal(i)
       If ( ( IFD%total .ne. total_surf )  .and.  ( IFD%total .ne. total_dist_tot ) ) Then
          If ( mod(IFD%mtal(i),10) .eq. 0 ) Then
             IFD%surfcell(i) = 1
             Write (OU,14) 'Tally: ', IFD%mtal(i)
          Else
             Write (OU,10) 'What surface/cell number to print?'
             Read (IU,*) IFD%surfcell(i)
             Write (OU,14) 'Tally, surface/cell: ', IFD%mtal(i), IFD%surfcell(i)
          End If
       Else
          IFD%surfcell(i) = -1_ikind
          Write (OU,12) 'Asking for totals for Tally: ', IFD%mtal(i)
       End If
!
!***********************************************************************
! Find the wanted MCNP tally
!***********************************************************************
!
       IFD%found1(i) = .false.
       Do j = 1, MC%ntal
          If ( MC%tallynum(j) .eq. IFD%mtal(i) ) Then
             IFD%ital(i) = j
             IFD%found1(i) = .true.
             Exit
          End If
       End Do
!
       If ( .not. IFD%found1(i) ) Then
          Write (OU,12) 'Tally not found: ', IFD%mtal(i)
          Error = .true.
          Go To 9
       End If
!
       If ( mod(IFD%mtal(i),10) .eq. 0 ) Then
          IFD%isuf(i) = 1
          IFD%found2(i) = .true.
       Else
          If ( IFD%surfcell(i) .gt. 0 ) Then
             IFD%found2(i) = .false.
             Do j = 1, MC%Fbnum(IFD%ital(i))
                If ( MC%celsurf(IFD%ital(i),j) .eq. IFD%surfcell(i) ) Then
                   IFD%isuf(i) = j
                   IFD%found2(i) = .true.
                   Exit
                End If
             End Do
          Else
             IFD%isuf(i) = -1_ikind
             IFD%found2(i) = .true.
          End If
       End If
!
       If ( .not. IFD%found2(i) ) Then
          Write (OU,14) 'For tally #, Surface/Cell not found: ', IFD%mtal(i), IFD%surfcell(i)
          Error = .true.
          Go To 9
       End If
!
    Write (OU,15)
!
    End Do
!
!***********************************************************************
! Error Exit
!***********************************************************************
!
9   Continue
!
!***********************************************************************
! Format Statements
!***********************************************************************
!
10  Format ( a )
11  Format ( a, a )
12  Format ( a, i7 )
13  Format ( a, i7, a )
14  Format ( a, i7, i7 )
15 Format ( 60('*') )
!
  End Procedure Read_Input_File
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule input_file_data_smod
