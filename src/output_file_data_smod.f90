Submodule ( output_file_data_mod ) output_file_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Get and check maxX if total bin exists
!***********************************************************************
!
  Module Procedure Max_Bins
     Error = .false.
     maxX = OFD%Set_Max_Bins ( num, ital, Xbnum )
     If ( OFD%Check_Max_Bins ( num, ital, Xbnum, maxX ) ) Then
        Write (*,*) 'Error in bin number - Check_Max_Bins'
        Error = .true.
     End If
     If ( .not. Error ) maxX = OFD%Reset_Max_Bins ( maxX, num, ital, tX )
  End Procedure Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Max_User_Bins
    Integer(KIND=ikind) :: i
    If ( Allocated(OFD%usertal) ) Then
       Deallocate ( OFD%usertal, OFD%maxU )
    End If
    Allocate ( OFD%usertal(ntal) )
    Allocate ( OFD%maxU(ntal) )
    Do i = 1, ntal
       OFD%usertal(i) = .false.
       If ( Ubnum(i) .gt. 1_ikind ) Then
          OFD%usertal(i) = .true.
       End If
    End Do
    Do i = 1, ntal
       If ( OFD%usertal(i) ) Then
          If ( tuser(i) ) Then
             OFD%maxU(i) = Ubnum(i) - 1_ikind
          Else
             OFD%maxU(i) = Ubnum(i)
          End If
       End If
    End Do
  End Procedure Max_User_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Set_and_Check_User_Bins
!
    Integer(KIND=ikind) :: ierr
!
    Error = .false.
!
!***********************************************************************
! No User Bins
!   Check tallies to plot to see if user bins exist
!***********************************************************************
!
    If ( utal .eq. utal_none ) Then
!
       If ( OFD%User_Bins_Exist ( num, ital, ierr ) ) Then
          Write (OU,10) 'You ask for tallies with no user bins and there are User Bins in one or more of the Tallies'
          Error = .true.
          Go to 9
       End If
!
!***********************************************************************
! Pass the user bins with no processing
!    Check tallies to plot to see if user bins exist
!***********************************************************************
!
    Else If ( utal .eq. utal_no_map ) Then
!
       If ( .not. OFD%User_Bins_Exist ( num, ital, ierr ) ) Then
          Write (OU,12) 'You ask to pass user bins and there are no User Bins in Tally ', mtal(ierr)
          Error = .true.
          Go To 9
       End If
!
!***********************************************************************
! Fold MCNP6 isotopes to OLTARIS isotopes
!    In:  OU, mtal(1)
!    Out: nnp, np, ia(nnp:np), iz(nnp:np)
!    Out: mytal(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!    Out: myerr(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!***********************************************************************
!
    Else If ( utal .eq. utal_OLTARIS_map ) Then
!
       If ( .not. OFD%User_Bins_Exist ( num, ital, ierr ) ) Then
          Write (OU,12) 'You ask for the OLTARIS user bin map and there are no User Bins in Tally ', mtal(ierr)
          Error = .true.
          Go To 9
       End If
!
       Call OFD%Map_MCNP_2_OLTARIS ( OU, mtal, OFD%nnp, OFD%np, OFD%ia, OFD%iz, OFD%mytal, OFD%myerr, MC )
!
!***********************************************************************
! Fold MCNP6 isotopes to Z's
!    In:  OU, mtal(1)
!    Out: nnp, np, ia(nnp:np), iz(nnp:np)
!    Out: mytal(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!    Out: myerr(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!***********************************************************************
!
    Else If ( utal .eq. utal_Z_map ) Then
!
       If ( .not. OFD%User_Bins_Exist ( num, ital, ierr ) ) Then
          Write (OU,12) 'You ask for the Z user bin map and there are no User Bins in Tally ', mtal(ierr)
          Error = .true.
          Go To 9
       End If
!
       Call OFD%Map_MCNP_2_Z ( OU, mtal, OFD%nnp, OFD%np, OFD%ia, OFD%iz, OFD%mytal, OFD%myerr, MC )
!
!***********************************************************************
! Fold MCNP6 isotopes to 3 groups:
!    1)   3.ge.Z.le.10
!    2)  11.ge.Z.le.20
!    3)  21.ge.Z.le.30
!    In:  OU, mtal(1)
!    Out: nnp, np, ia(nnp:np), iz(nnp:np)
!    Out: mytal(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!    Out: myerr(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!***********************************************************************
!
    Else If ( utal .eq. utal_GZ_map ) Then
!
       If ( .not. OFD%User_Bins_Exist ( num, ital, ierr ) ) Then
          Write (OU,12) 'You ask for the Z group user bin map and there are no User Bins in Tally ', mtal(ierr)
          Error = .true.
          Go To 9
       End If
!
       Call OFD%Map_MCNP_2_GZ ( OU, mtal, OFD%nnp, OFD%np, OFD%ia, OFD%iz, OFD%mytal, OFD%myerr, MC )
!
!***********************************************************************
! Fold MCNP6 isotopes to be summed:
!    In:  OU, mtal(1)
!    Out: nnp, np, ia(nnp:np), iz(nnp:np)
!    Out: mytal(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!    Out: myerr(ntal,mEbnum,mCbnum,mFbnum,nnp:np)
!***********************************************************************
!
    Else If ( utal .eq. utal_sum ) Then
!
       If ( .not. OFD%User_Bins_Exist ( num, ital, ierr ) ) Then
          Write (OU,12) 'You ask for the Z group user bin map and there are no User Bins in Tally ', mtal(ierr)
          Error = .true.
          Go To 9
       End If
!
       Call OFD%Map_MCNP_2_sum ( OU, mtal, OFD%nnp, OFD%np, OFD%ia, OFD%iz, OFD%mytal, OFD%myerr, MC )
!
    End If
!
!***********************************************************************
! Format Statements
!***********************************************************************
!
9   Continue
!
!***********************************************************************
! Format Statements
!***********************************************************************
!
10  Format ( a )
12  Format ( a, i7 )
!
  End Procedure Set_and_Check_User_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Get maximum energy bins
!***********************************************************************
!
  Module Procedure Set_Max_Bins
    Integer(KIND=ikind) :: i
    maxX = 0_ikind
    Do i = 1, num
       If ( ital(i) .ne. 0 ) Then
          If ( maxX .lt. Xbnum(ital(i)) ) Then
             maxX = Xbnum(ital(i))
          End If
       End If
    End Do
  End Procedure Set_Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Check Bins are the same size
!***********************************************************************
!
  Module Procedure Check_Max_Bins
    Integer(KIND=ikind) :: i
    Error = .false.
    Do i = 1, num
       If ( ital(i) .ne. 0 ) Then
          If ( maxX .ne. Xbnum(ital(i)) ) Then
             Write (*,'(a,i5)') 'bin # is not the same for tally', ital(i)
             Error = .true.
             Exit
          End If
       End If
    End Do
  End Procedure Check_Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Reset maxX if total bin exists
!***********************************************************************
!
  Module Procedure Reset_Max_Bins
    Integer(KIND=ikind) :: i
    maxX_out = maxX
    Do i = 1, num
       If ( ital(i) .ne. 0 ) Then
          If ( tX(ital(i)) ) Then
             maxX_out = maxX - 1_ikind
             Exit
          End If
       End If
    End Do
  End Procedure Reset_Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure User_Bins_Exist
    Integer(KIND=ikind) :: i
    ierr = 0
    Exist = .true.
    Do i = 1, num
       If ( ital(i) .ne. 0 ) Then
          If ( .not. OFD%usertal(ital(i)) ) Then
             ierr = i
             Exist = .false.
             Exit
          End If
       End If
    End Do
  End Procedure User_Bins_Exist
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Map MCNP isotopes to OLTARIS isotopes
!***********************************************************************
!
  Module Procedure Map_MCNP_2_OLTARIS
!
!***********************************************************************
! Set the number of columns allowed in EXCEL 2007, ONLY FOR INTEL COMPILER
!    for non-intel compiler, replace this value in the format statements
!***********************************************************************
!
    Integer(KIND=ikind), Parameter                 :: EXCEL_CL = 16384_ikind
!
    Integer(KIND=ikind)                            :: LU, i, j, k, l, m, tiz, tia, jj, Uend
    Integer(KIND=ikind), Allocatable, Dimension(:) :: iamin, iamax
    Integer(KIND=ikind), Allocatable, Dimension(:) :: aa, zz, iaz
    Character(Len=100)                             :: FILE
    Logical                                        :: debug = .false.
!
!***********************************************************************
! Read the isotopes file if necessary
!***********************************************************************
!
    If ( .not. Allocated(ia) ) Then
       Write (OU,*) 'Reading isotopes.dat'
       FILE = 'isotopes.dat'
       Open ( newunit=LU, file=FILE, status='old' )
       nnp = 1
       Read ( LU, * ) np
       Allocate ( ia(nnp:np), iz(nnp:np) )
       Do i = nnp, np
          Read ( LU, * ) ia(i), iz(i)
       End Do
       Close ( unit=LU )
    End If
    If ( debug ) Then
       Write (123,'(a5,1x,a5)') '  iz ', '  ia '
       Do i = nnp, np
          Write (123,'(i5, 1x, i5)') iz(i), ia(i)
       End Do
    End If
!
!***********************************************************************
! Sort ia/iz to iz order
!***********************************************************************
!
    Write (OU,*) 'Sorting ia/iz to iz order'
    Do j = nnp+1, np
        tiz = iz(j)
        tia = ia(j)
        Do i = j-1, nnp, -1
            If ( iz(i) .le. tiz ) Then
                iz(i+1) = tiz
                ia(i+1) = tia
                Exit
            Else
                iz(i+1) = iz(i)
                ia(i+1) = ia(i)
            End If
        End Do
    End Do
    If ( debug ) Then
       Write (123,'(a)' ) 'Sorted'
       Write (123,'(a5,1x,a5)' ) '  iz ', '  ia '
       Do i = nnp, np
          Write (123,'(i5, 1x, i5)') iz(i), ia(i)
       End Do
    End If
!
!***********************************************************************
! Find the minimums and maximums
!***********************************************************************
!
    Write (OU,*) 'Finding A maxs/mins'
!
    If ( Allocated(iamin) ) Then
       Deallocate ( iamin, iamax )
    End If
    Allocate ( iamin(nnp:np), iamax(nnp:np) )
!
    iamin(nnp) = ia(nnp)
    Do i = nnp+1, np
        iamin(i) = iamin(i-1)
        If ( iz(i) .ne. iz(i-1) ) Then
            iamin(i) = ia(i)
        End If
    End Do
    If ( debug ) Then
       Write (123,*) 'iamin'
       Do i = nnp, np
          Write (123,*) i, iamin(i)
       End Do
    End If
!
    iamax(np) = ia(np)
    Do i = np-1, nnp, -1
        iamax(i) = iamax(i+1)
        If ( iz(i) .ne. iz(i+1) ) Then
            iamax(i) = ia(i)
        End If
    End Do
    If ( debug ) Then
       Write (123,*) 'iamax'
       Do i = nnp, np
          Write (123,*) i, iamax(i)
       End Do
    End If
!
!***********************************************************************
! Deconstruct the MCNP AZID to get A and Z
!***********************************************************************
!
    Write (OU,*) 'Deconstruct MCNP AZID to A and Z'
    If ( Allocated(aa) ) Then
       Deallocate ( aa, zz )
    End If
    Allocate ( aa(MC%mUbnum), zz(MC%mUbnum) )
    aa = 0_ikind
    zz = 0_ikind
    Do i = 1, MC%ntal
        If ( ( MC%Ubnum(i) .gt. 1 )  .and.  ( mtal(1) .eq. MC%tallynum(i) ) ) Then
            If ( MC%tuser(i) ) Then
                Uend = MC%Ubnum(i) - 1_ikind
            Else
                Uend = MC%Ubnum(i)
            End If
            Do j = 1, Uend
                zz(j) = MC%user(i,j) / 1000.0_rkind
                aa(j) = MC%user(i,j) - ( zz(j) * 1000.0_rkind )
            End Do
        End If
    End Do
    If ( debug ) Then
       Write (123,*) 'Deconstruct MCNP'
       Write (123,'(a5,1x,a5,1x,a5)') 'index', '  zz ', '  aa '
       Do i = 1, Uend
          Write (123,'(i5,1x,i5,1x,i5)') i, zz(i), aa(i)
       End Do
    End If
!
!***********************************************************************
! Set up array that will fold the MCNP isotopes to the OLTARIS isotopes
!   This is the index for the ia/iz array values
!***********************************************************************
!
    Write (OU,*) 'Determining the folding of OLTARIS to MCNP isotopes'
!
    If ( Allocated(iaz) ) Then
       Deallocate ( iaz )
    End If
    Allocate ( iaz(1:Uend) )
!
    Do i = 1, MC%ntal
!
       If ( mtal(1) .eq. MC%tallynum(i) ) Then
!
          Do j = 1, Uend
!
             iaz(j) = 0_ikind
!
             Do jj = nnp, np
                If ( iz(jj) .eq. zz(j)  .and.  ia(jj) .eq. aa(j) ) Then
                   iaz(j) = jj
                   Exit
                End If
             End Do
!
             If ( iaz(j) .eq. 0_ikind ) Then
                Do jj = np, nnp, -1
                   If ( iz(jj) .eq. zz(j)  .and.  aa(j) .gt. iamax(jj) ) Then
                      iaz(j) = jj
                      Exit
                   End If
                End Do
             End If
!
             If ( iaz(j) .eq. 0_ikind ) Then
                Do jj = nnp, np
                   If ( iz(jj) .eq. zz(j)  .and.  aa(j) .lt. iamin(jj) ) Then
                      iaz(j) = jj
                      Exit
                   End If
                End Do
             End If
!
             If ( iaz(j) .eq. 0_ikind ) Then
                Do jj = nnp, np
                   If ( iz(jj) .eq. zz(j)  .and.  ( aa(j) .ge. iamin(jj)  .and.  aa(j) .le. iamax(jj) ) ) Then
                      iaz(j) = iaz(j-1)
                      Exit
                   End If
                End Do
             End If
!
             If ( iaz(j) .eq. 0_ikind ) Then
                If ( zz(j) .gt. iz(np) ) Then
                   iaz(j) = np
                End If
             End If
!
          End Do
!
          If ( debug ) Then
             Write (123,'(a5,1x,a5,1x,a5)') 'Tally', 'index', ' iaz '
             Do j = 1, Uend
                Write (123,'(i5, 1x, i5, 1x, i5)') i, j, iaz(j)
             End Do
          End If
!
          Do j = 1, Uend
             If ( iaz(j) .le. 0_ikind ) Then
                Write (OU,*) 'iaz has a zero index at index ', j
                Error Stop 'Abort at Map_MCNP_2_OLTARIS'
             End If
          End Do
!
          Exit
!
       End If
!
    End Do
!
!***********************************************************************
! Fold the tally values from MCNP output to tally and error with ia/iz isotopes
!***********************************************************************
!
    Write (OU,*) 'Create tallies and errors'
!
    If ( Allocated(mytal) ) Then
       Deallocate ( mytal, myerr )
    End If
    Allocate ( mytal(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np), myerr(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np) )
    mytal = 0.0_rkind
    myerr = 0.0_rkind
!
    Do i = 1, MC%ntal
       Do j = 1, MC%Ebnum(i)
          Do k = 1, MC%Cbnum(i)
             Do l = 1, MC%Fbnum(i)
                Do m = 1, Uend
                   mytal(i,j,k,l,iaz(m)) = mytal(i,j,k,l,iaz(m)) + MC%tal(i,j,k,1,1,m,l)
                   myerr(i,j,k,l,iaz(m)) = sqrt ( myerr(i,j,k,l,iaz(m)) * myerr(i,j,k,l,iaz(m)) + MC%err(i,j,k,1,1,m,l) * MC%err(i,j,k,1,1,m,l) )
                End Do
             End Do
          End Do
       End Do
    End Do
!
  End Procedure Map_MCNP_2_OLTARIS
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Map MCNP isotopes to Z's
!***********************************************************************
!
  Module Procedure Map_MCNP_2_Z
!
!***********************************************************************
! Set the number of columns allowed in EXCEL 2007, ONLY FOR INTEL COMPILER
!    for non-intel compiler, replace this value in the format statements
!***********************************************************************
!
    Integer(KIND=ikind), Parameter                 :: EXCEL_CL = 16384_ikind
!
    Integer(KIND=ikind)                            :: LU, i, j, k, l, m, Uend
    Integer(KIND=ikind), Allocatable, Dimension(:) :: aa, zz, iaz
    Character(Len=100)                             :: FILE
!
!***********************************************************************
! Deconstruct the MCNP AZID to get A and Z
!***********************************************************************
!
    Write (OU,*) 'Deconstruct MCNP AZID to A and Z'
    If ( Allocated(aa) ) Then
       Deallocate ( aa, zz )
    End If
    Allocate ( aa(MC%mUbnum), zz(MC%mUbnum) )
    aa = 0_ikind
    zz = 0_ikind
    Do i = 1, MC%ntal
        If ( ( MC%Ubnum(i) .gt. 1 )  .and.  ( mtal(1) .eq. MC%tallynum(i) ) ) Then
            If ( MC%tuser(i) ) Then
                Uend = MC%Ubnum(i) - 1_ikind
            Else
                Uend = MC%Ubnum(i)
            End If
            Do j = 1, Uend
                zz(j) = MC%user(i,j) / 1000.0_rkind
                aa(j) = MC%user(i,j) - ( zz(j) * 1000.0_rkind )
            End Do
            Exit
        End If
    End Do
!
!***********************************************************************
! Set up array that will fold the MCNP isotopes to Z
!***********************************************************************
!
    Write (OU,*) 'Determining the folding of MCNP isotopes to Zs'
!
    If ( Allocated(iaz) ) Then
       Deallocate ( iaz )
    End If
    Allocate ( iaz(1:Uend) )
!
    Do j = 1, Uend
       iaz(j) = zz(j)
    End Do
!
!***********************************************************************
! Set ia and iz
!***********************************************************************
!
    nnp = 1_ikind
    np  = maxval ( zz )
!
    If ( Allocated(ia) ) Then
       Deallocate ( iz, ia )
    End If
    Allocate ( ia(nnp:np), iz(nnp:np) )
!
    ia = 0_ikind
!
    Do j = nnp, np
       iz(j) = j
    End Do
!
!***********************************************************************
! Fold the tally values from MCNP output to tally and error with ia/iz isotopes
!***********************************************************************
!
    Write (OU,*) 'Create tallies and errors'
!
    If ( Allocated(mytal) ) Then
       Deallocate ( mytal, myerr )
    End If
    Allocate ( mytal(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np), myerr(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np) )
    mytal = 0.0_rkind
    myerr = 0.0_rkind
!
    Do i = 1, MC%ntal
       If ( mtal(1) .eq. MC%tallynum(i) ) Then
          Do j = 1, MC%Ebnum(i)
             Do k = 1, MC%Cbnum(i)
                Do l = 1, MC%Fbnum(i)
                   Do m = 1, Uend
                      mytal(i,j,k,l,iaz(m)) =        mytal(i,j,k,l,iaz(m))                         + MC%tal(i,j,k,1,1,m,l)
                      myerr(i,j,k,l,iaz(m)) = sqrt ( myerr(i,j,k,l,iaz(m)) * myerr(i,j,k,l,iaz(m)) + MC%err(i,j,k,1,1,m,l) * MC%err(i,j,k,1,1,m,l) )
                   End Do
                End Do
             End Do
          End Do
       End If
    End Do
!
  End Procedure Map_MCNP_2_Z
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Map MCNP isotopes to grouped Z's
!***********************************************************************
!
  Module Procedure Map_MCNP_2_GZ
!
!***********************************************************************
! Set the number of columns allowed in EXCEL 2007, ONLY FOR INTEL COMPILER
!    for non-intel compiler, replace this value in the format statements
!***********************************************************************
!
    Integer(KIND=ikind), Parameter                 :: EXCEL_CL = 16384_ikind
!
    Integer(KIND=ikind)                            :: LU, i, j, k, l, m, Uend
    Integer(KIND=ikind), Allocatable, Dimension(:) :: aa, zz, iaz
    Character(Len=100)                             :: FILE
!
!***********************************************************************
! Deconstruct the MCNPX AZID to get A and Z
!***********************************************************************
!
    Write (OU,*) 'Deconstruct MCNP AZID to A and Z'
    If ( Allocated(aa) ) Then
       Deallocate ( aa, zz )
    End If
    Allocate ( aa(MC%mUbnum), zz(MC%mUbnum) )
    aa = 0_ikind
    zz = 0_ikind
    Do i = 1, MC%ntal
        If ( ( MC%Ubnum(i) .gt. 1 )  .and.  ( mtal(1) .eq. MC%tallynum(i) ) ) Then
            If ( MC%tuser(i) ) Then
                Uend = MC%Ubnum(i) - 1_ikind
            Else
                Uend = MC%Ubnum(i)
            End If
            Do j = 1, Uend
                zz(j) = MC%user(i,j) / 1000.0_rkind
                aa(j) = MC%user(i,j) - ( zz(j) * 1000.0_rkind )
            End Do
        End If
    End Do
!
!***********************************************************************
! Set up array that will fold the MCNPX isotopes to the grouped Z's
!***********************************************************************
!
    Write (OU,*) 'Determining the folding of MCNP isotopes to Zs'
!
    If ( Allocated(iaz) ) Then
       Deallocate ( iaz )
    End If
    Allocate ( iaz(1:Uend) )
    iaz = 0_ikind
!
    Do j = 1, Uend
       If ( j .le. 10_ikind ) Then
          iaz(j) = 1_ikind
       Else If ( j .le. 20_ikind ) Then
          iaz(j) = 2_ikind
       Else If ( j .le. 30_ikind ) Then
          iaz(j) = 3_ikind
       Else
          iaz(j) = 4_ikind
       End If
    End Do
!
!***********************************************************************
! Set ia and iz
!***********************************************************************
!
    nnp = 1_ikind
    np = 4_ikind
    If ( Allocated(ia) ) Then
       Deallocate ( iz, ia )
    End If
    Allocate ( ia(nnp:np), iz(nnp:np) )
    ia = 0_ikind
    Do j = nnp, np
       iz(j) = iaz(j)*10_ikind
    End Do
!
!***********************************************************************
! Fold the tally values from MCNPX output to tally and error with ia/iz isotopes
!***********************************************************************
!
    Write (OU,*) 'Create tallies and errors'
!
    If ( Allocated(mytal) ) Then
       Deallocate ( mytal, myerr )
    End If
    Allocate ( mytal(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np), myerr(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np) )
    mytal = 0.0_rkind
    myerr = 0.0_rkind
!
    Do i = 1, MC%ntal
       If ( mtal(1) .eq. MC%tallynum(i) ) Then
          Do j = 1, MC%Ebnum(i)
             Do k = 1, MC%Cbnum(i)
                Do l = 1, MC%Fbnum(i)
                   Do m = 1, Uend
                      mytal(i,j,k,l,iaz(m)) =        mytal(i,j,k,l,iaz(m))                         + MC%tal(i,j,k,1,1,m,l)
                      myerr(i,j,k,l,iaz(m)) = sqrt ( myerr(i,j,k,l,iaz(m)) * myerr(i,j,k,l,iaz(m)) + MC%err(i,j,k,1,1,m,l) * MC%err(i,j,k,1,1,m,l) )
                   End Do
                End Do
             End Do
          End Do
       End If
    End Do
!
  End Procedure Map_MCNP_2_GZ
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!***********************************************************************
! Map MCNP isotopes total sum
!***********************************************************************
!
  Module Procedure Map_MCNP_2_sum
!
!***********************************************************************
! Set the number of columns allowed in EXCEL 2007, ONLY FOR INTEL COMPILER
!    for non-intel compiler, replace this value in the format statements
!***********************************************************************
!
    Integer(KIND=ikind), Parameter                 :: EXCEL_CL = 16384_ikind
!
    Integer(KIND=ikind)                            :: LU, i, j, k, l, m, Uend
    Integer(KIND=ikind), Allocatable, Dimension(:) :: aa, zz, iaz
    Character(Len=100)                             :: FILE
!
!***********************************************************************
! Deconstruct the MCNPX AZID to get A and Z
!***********************************************************************
!
    Write (OU,*) 'Deconstruct MCNP AZID to A and Z'
    If ( Allocated(aa) ) Then
       Deallocate ( aa, zz )
    End If
    Allocate ( aa(MC%mUbnum), zz(MC%mUbnum) )
    aa = 0_ikind
    zz = 0_ikind
    Do i = 1, MC%ntal
        If ( ( MC%Ubnum(i) .gt. 1_ikind )  .and.  ( mtal(1) .eq. MC%tallynum(i) ) ) Then
            If ( MC%tuser(i) ) Then
                Uend = MC%Ubnum(i) - 1_ikind
            Else
                Uend = MC%Ubnum(i)
            End If
            Do j = 1, Uend
                zz(j) = MC%user(i,j) / 1000.0_rkind
                aa(j) = MC%user(i,j) - ( zz(j) * 1000.0_rkind )
            End Do
        End If
    End Do
!
!***********************************************************************
! Set up array that will fold the MCNPX isotopes to the sum
!***********************************************************************
!
    Write (OU,*) 'Determining the folding of MCNP isotopes to Zs'
!
    If ( Allocated(iaz) ) Then
       Deallocate ( iaz )
    End If
    Allocate ( iaz(1:Uend) )
    iaz = 0_ikind
!
    Do j = 1, Uend
       iaz(j) = 1_ikind
    End Do
!
!***********************************************************************
! Set ia and iz
!***********************************************************************
!
    nnp = 1_ikind
    np = 1_ikind
    If ( Allocated(ia) ) Then
       Deallocate ( iz, ia )
    End If
    Allocate ( ia(nnp:np), iz(nnp:np) )
    ia = 0_ikind
    Do j = nnp, np
       iz(j) = iaz(j)*10_ikind
    End Do
!
!***********************************************************************
! Fold the tally values from MCNPX output to tally and error with ia/iz isotopes
!***********************************************************************
!
    Write (OU,*) 'Create tallies and errors'
!
    If ( Allocated(mytal) ) Then
       Deallocate ( mytal, myerr )
    End If
    Allocate ( mytal(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np), myerr(MC%ntal,MC%mEbnum,MC%mCbnum,MC%mFbnum,nnp:np) )
    mytal = 0.0_rkind
    myerr = 0.0_rkind
!
    Do i = 1, MC%ntal
       If ( mtal(1) .eq. MC%tallynum(i) ) Then
          Do j = 1, MC%Ebnum(i)
             Do k = 1, MC%Cbnum(i)
                Do l = 1, MC%Fbnum(i)
                   Do m = 1, Uend
                      mytal(i,j,k,l,iaz(m)) =        mytal(i,j,k,l,iaz(m))                         + MC%tal(i,j,k,1,1,m,l)
                      myerr(i,j,k,l,iaz(m)) = sqrt ( myerr(i,j,k,l,iaz(m)) * myerr(i,j,k,l,iaz(m)) + MC%err(i,j,k,1,1,m,l) * MC%err(i,j,k,1,1,m,l) )
                   End Do
                End Do
             End Do
          End Do
       End If
    End Do
!
  End Procedure Map_MCNP_2_sum
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule output_file_data_smod
