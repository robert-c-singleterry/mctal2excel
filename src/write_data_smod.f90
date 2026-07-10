Submodule ( write_data_mod ) write_data_smod
!
  Implicit None
!
!********************************************************************************
! Spaced file output
!    Z                      -> 3
!    A                      -> 3
!    tally number           -> 4
!    surface or cell number -> 5
!    index                  -> 4
!    user bin               -> 6
!    average of cosine      -> 6
!********************************************************************************
!
  Integer(KIND=ikind), Parameter :: MAX_COL = 100000000
!                                                                                                                                                                          ! Spacing after the :
  Character(LEN=*), Parameter :: F100 = "( 2 ( 1pe15.7e3, 1x  ),              :, 100000000 ( 2 ( 1pe15.7e3, 1x  ) ) )"                                                     ! 15                + 1 (16) + 15 +  1 (16) = 32
  Character(LEN=*), Parameter :: F300 = "( 'Energy',  9x,  'Mid-Energy', 5x,  :, 100000000 ( i3.3, '-', i3.3, ':', i4.4, '/', i5.5, '/', i4.4, 2x, 'error',  2x  ) )"      ! 3+1+3+1+4+1+5+1+4 + 1 (24) +  5 +  3 ( 8) = 32   Z-A:tally number/surface or cell number/index       - EEE
  Character(LEN=*), Parameter :: F310 = "( 'Energy',  9x,  'Mid_Energy', 5x,  :, 100000000 ( i6.6, ':', i4.4, '/', i5.5, '/', i4.4,            1x, 'error',  3x  ) )"      ! 6+1+4+1+5+1+4     + 1 (23) +  5 +  4 ( 9) = 32   user bin:tally number/surface or cell number/index  - CCC
  Character(LEN=*), Parameter :: F320 = "( 'Energy',  9x,  'Mid_Energy', 5x,  :, 100000000 ( i4.4, '/', i5.5, '/', i4.4,                       1x, 'error', 11x  ) )"      ! 4+1+5+1+4         + 1 (16) +  5 + 11 (16) = 32   tally number/surface or cell number/index           - BBB, OOO
  Character(LEN=*), Parameter :: F321 = "( 'Energy',  9x,  'Mid_Energy', 5x,  :, 100000000 ( i4.4, '/', f0.2, '/', i4.4,                       1x, 'error', 10x  ) )"      ! 4+1+6+1+4         + 1 (17) +  5 + 10 (15) = 32   tally number/average of cosine/index                - BBB
  Character(LEN=*), Parameter :: F330 = "( 'Cosine',  9x,  'Mid_Cosine', 5x,  :, 100000000 ( i4.4, '/', i5.5, '/', i4.4,                       1x, 'error', 11x  ) )"      ! 4+1+5+1+4         + 1 (16) +  5 + 11 (16) = 32   tally number/surface or cell number/index           - AAA
!
  Character(LEN=*), Parameter :: F120 = "( i7.7,                         1x,  :, 100000000 ( 2 ( 1pe15.7e3, 1x  ) ) )"                                                     ! 15                + 1 (16) + 15 +  1 (16) = 32
  Character(LEN=*), Parameter :: F340 = "( 'cel/sur',                    1x,  :, 100000000 ( i6.6, '/', i6.6,                                  3x, 'error', 11x ) )"       ! 6+1+6             + 3 (16) +  5 + 11 (16) = 32   tally number/index                                  - FFF, GGG, HHH, JJJ
  Character(LEN=*), Parameter :: F350 = "( 'cel/sur',                    1x,  :, 100000000 ( i6.6, '/', i4.4, '/', i4.4,                       1x, 'error',  8x ) )"       ! 6+1+4+1+4         + 1 (17) +  5 + 10 (15) = 32   user bin/tally number/index                         - III, KKK
  Character(LEN=*), Parameter :: F360 = "( 'cel/sur',                    1x,  :, 100000000 ( i3.3, '/', i3.3, ':', i4.4, '/', i4.4,            1x, 'error', 10x ) )"       ! 3+1+3+1+4+1+4     + 1 (17) +  5 + 10 (15) = 32   Z/A:tally number/index                              - LLL, MMM
  Character(LEN=*), Parameter :: F370 = "( 'cel/sur',                    1x,  :, 100000000 ( i3.3, '/', i3.3, ':', i4.4,                       4x, 'error', 11x ) )"       ! 3+1+3+1+4         + 4 (16) +  5 + 11 (16) = 32   Z/A:tally number                                    - NNN
  Character(LEN=*), Parameter :: F390 = "( 'cel/sur',                    1x,  :, 100000000 ( i4.4, ':', 'Total'                                6x, 'error', 11x ) )"       ! 4+1+5             + 6 (16) +  5 + 11 (16) = 32   tally number                                        - PPP
!
  Character(LEN=*), Parameter :: F130 = "( i3.3, 1x, a15 )"
  Character(LEN=*), Parameter :: F131 = "(                                    :, 100000000 ( i3.3, 1x, 2 ( 1pe15.7e3, 1x ) ) )"                                            ! 3+1 + 15+1 + 15+1 = 36
  Character(LEN=*), Parameter :: F380 = "( 'Z', 3x, 'Element Name',      3x,  :, 100000000 ( a1,   3x, 'Cross_Sec_Barns', 1x,  'error', 11x  ) )"                          ! 1+3 + 15+1 + 5+11 = 36                                                                               - DDD
!
!********************************************************************************
! CSV file output
!********************************************************************************
!
  Character(LEN=*), Parameter :: F200 = "( 2 ( 1pe15.7e3, ',' ),              :, 100000000 ( 2 ( 1pe15.7e3, ',' ) ) )"
  Character(LEN=*), Parameter :: F400 = "( 'Energy',  ',', 'Mid-Energy', ',', :, 100000000 ( i3.3, '-', i3.3, ':', i4.4, '/', i5.5, '/', i4.4, ',', 'error', ',' ) )"      ! EEE
  Character(LEN=*), Parameter :: F410 = "( 'Energy',  ',', 'Mid_Energy', ',', :, 100000000 ( i6.6, ':', i4.4, '/', i5.5, '/', i4.4,            ',', 'error', ',' ) )"      ! CCC
  Character(LEN=*), Parameter :: F420 = "( 'Energy',  ',', 'Mid_Energy', ',', :, 100000000 ( i4.4, '/', i5.5, '/', i4.4,                       ',', 'error', ',' ) )"      ! BBB, OOO
  Character(LEN=*), Parameter :: F421 = "( 'Energy',  ',', 'Mid_Energy', ',', :, 100000000 ( i4.4, '/', f6.2, '/', i4.4,                       ',', 'error', ',' ) )"      ! BBB
  Character(LEN=*), Parameter :: F430 = "( 'Cosine',  ',', 'Mid_Cosine', ',', :, 100000000 ( i4.4, '/', i5.5, '/', i4.4,                       ',', 'error', ',' ) )"      ! AAA
!
  Character(LEN=*), Parameter :: F220 = "( 1 ( i7.7,      ',' ),              :, 100000000 ( 2 ( 1pe15.7e3, ',' ) ) )"
  Character(LEN=*), Parameter :: F440 = "( 'cel/sur', ',',                    :, 100000000 ( i6.6, '/', i6.6,                                  ',', 'error', ',' ) )"      ! FFF, GGG, HHH, JJJ
  Character(LEN=*), Parameter :: F450 = "( 'cel/sur', ',',                    :, 100000000 ( i6.6, '/', i4.4, '/', i4.4,                       ',', 'error', ',' ) )"      ! III, KKK
  Character(LEN=*), Parameter :: F460 = "( 'cel/sur', ',',                    :, 100000000 ( i3.3, '/', i3.3, ':', i4.4, '/', i4.4,            ',', 'error', ',' ) )"      ! LLL, MMM
  Character(LEN=*), Parameter :: F470 = "( 'cel/sur', ',',                    :, 100000000 ( i3.3, '/', i3.3, ':', i4.4,                       ',', 'error', ',' ) )"      ! NNN
  Character(LEN=*), Parameter :: F490 = "( 'cel/sur', ',',                    :, 100000000 ( i4.4, ':', 'Total'                                ',', 'error', ',' ) )"      ! PPP
!
  Character(LEN=*), Parameter :: F230 = "( i3.3, ',', a15, ',' )"
  Character(LEN=*), Parameter :: F231 = "(                                    :, 100000000 ( i3.3, ',', 2 ( 1pe15.7e3, ',' ) ) )"
  Character(LEN=*), Parameter :: F480 = "( 'Z  ', ',', 'Element', ',',        :, 100000000 ( a,    ',', 'Cross Sec (Barns)',                   ',', 'error', ',' ) )"      ! DDD
!
Contains
!
!====================================================================================================
!
  Module Procedure AAA ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows   vs Columns
! Cosine vs tally/error (tally number/surface|cell/energy bin)
!
     Integer(KIND=ikind)  :: i, j, k
     Character(LEN=1024)  :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F430
        bod = F200
     Else
        hed = F330
        bod = F100
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'AAA'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxE * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Write (LU,hed) (                        &
                      (                      &
                        IFD%mtal(i),         &
                        IFD%surfcell(i),     &
                        k,                   &
                        k=1,OFD%maxE         &
                      ),                     &
                      i=1,IFD%number_tallies &
                    )
!
     If ( IFD%permev ) Then
!
        j = 1
        Write (LU,bod) MC%cosine(IFD%ital(1),j),                                                                                                                        &
                       MC%cosine(IFD%ital(1),j),                                                                                                                        &
                       ( MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))                                             /  MC%energy(IFD%ital(i),1),                             &
                         MC%err(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))   /  MC%energy(IFD%ital(i),1),                             &
                         ( MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i))                                           / (MC%energy(IFD%ital(i),k)-MC%energy(IFD%ital(i),k-1)), &
                           MC%err(IFD%ital(i),k,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i)) / (MC%energy(IFD%ital(i),k)-MC%energy(IFD%ital(i),k-1)), &
                           k=2,OFD%maxE                                                                                                                                 &
                         ),                                                                                                                                             &
                         i=1,IFD%number_tallies                                                                                                                         &
                       )
        Do j = 2, OFD%maxC
           Write (LU,bod) MC%cosine(IFD%ital(1),j),                                                                                                                      &
                        ( MC%cosine(IFD%ital(1),j)+MC%cosine(IFD%ital(1),j-1) )                                 /  2,                                                    &
                        ( MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))                                             /  MC%energy(IFD%ital(i),1),                             &
                          MC%err(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))   /  MC%energy(IFD%ital(i),1),                             &
                          ( MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i))                                           / (MC%energy(IFD%ital(i),k)-MC%energy(IFD%ital(i),k-1)), &
                            MC%err(IFD%ital(i),k,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i)) / (MC%energy(IFD%ital(i),k)-MC%energy(IFD%ital(i),k-1)), &
                            k=2,OFD%maxE                                                                                                                                 &
                          ),                                                                                                                                             &
                          i=1,IFD%number_tallies                                                                                                                         &
                        )
        End Do
!
     Else
!
        j = 1
        Write (LU,bod) MC%cosine(IFD%ital(1),j),                                                                &
                       MC%cosine(IFD%ital(1),j),                                                                &
                       ( MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i)),                                             &
                         MC%err(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i)),   &
                         ( MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i)),                                           &
                           MC%err(IFD%ital(i),k,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i)), &
                           k=2,OFD%maxE                                                                         &
                         ),                                                                                     &
                         i=1,IFD%number_tallies                                                                 &
                       )
        Do j = 2, OFD%maxC
           Write (LU,bod) MC%cosine(IFD%ital(1),j),                                                              &
                        ( MC%cosine(IFD%ital(1),j)+MC%cosine(IFD%ital(1),j-1) ) / 2,                             &
                        ( MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i)),                                             &
                          MC%err(IFD%ital(i),1,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),1,j,1,1,1,IFD%isuf(i)),   &
                          ( MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i)),                                           &
                            MC%err(IFD%ital(i),k,j,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),k,j,1,1,1,IFD%isuf(i)), &
                            k=2,OFD%maxE                                                                         &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
        End Do
!
     End if
!
  End Procedure AAA
!
!====================================================================================================
!
  Module Procedure BBB ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows   vs Columns
! Energy vs tally/error (tally number/surface|cell/cosine bin)
! 
     Integer(KIND=ikind) :: i, j, k
     Character(LEN=1024) :: hed, hxs, bod
!
     If ( IFD%CSV ) Then
        hed = F420
        hxs = F421
        bod = F200
     Else
        hed = F320
        hxs = F321
        bod = F100
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'BBB'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxC * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Do i = 1, IFD%number_tallies
        If ( mod(IFD%mtal(1),10) .eq. 0 ) Then
           Write (LU,hxs,advance='no')  ( IFD%mtal(i),                                                   &
                                          (MC%cosine(IFD%ital(i),k)+MC%cosine(IFD%ital(i),k+1)) / 2.0,   &
                                          k,                                                             &
                                          k=1,OFD%maxC-1                                                 &
                                          )
        Else
           Write (LU,hed,advance='no')  ( IFD%mtal(i),         &
                                          IFD%surfcell(i),     &
                                          k,                   &
                                          k=1,OFD%maxC         &
                                          )
        End If
     End Do
     Write (LU,*)
!
     If ( IFD%permev ) Then
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                           &
                       MC%energy(IFD%ital(1),j),                                                                                           &
                       (                                                                                                                   &
                         ( MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))                                           / MC%energy(IFD%ital(i),j), &
                           MC%err(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)) / MC%energy(IFD%ital(i),j), &
                           k=1,OFD%maxC                                                                                                    &
                         ),                                                                                                                &
                         i=1,IFD%number_tallies                                                                                            &
                       )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                                                      &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) )                                 / 2,                                                     &
                        (                                                                                                                                                &
                          ( MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))                                           / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                            MC%err(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)) / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                            k=1,OFD%maxC                                                                                                                                 &
                          ),                                                                                                                                             &
                          i=1,IFD%number_tallies                                                                                                                         &
                        )
        End Do
!
     Else
!
        If ( mod(IFD%mtal(1),10) .eq. 0 ) Then
           j = 1
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                          MC%energy(IFD%ital(1),j),                                                              &
                        (                                                                                        &
                          ( MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)),                                           &
                            MC%err(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)), &
                            k=2,OFD%maxC                                                                         &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
           Do j = 2, OFD%maxE
              Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                           ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) ) / 2,                             &
                           (                                                                                        &
                             ( MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)),                                           &
                               MC%err(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)), &
                               k=2,OFD%maxC                                                                         &
                             ),                                                                                     &
                             i=1,IFD%number_tallies                                                                 &
                           )
           End Do
        Else
           j = 1
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                          MC%energy(IFD%ital(1),j),                                                              &
                        (                                                                                        &
                          ( MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)),                                           &
                            MC%err(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)), &
                            k=1,OFD%maxC                                                                         &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
           Do j = 2, OFD%maxE
              Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                           ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) ) / 2,                             &
                           (                                                                                        &
                             ( MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)),                                           &
                               MC%err(IFD%ital(i),j,k,1,1,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,1,IFD%isuf(i)), &
                               k=1,OFD%maxC                                                                         &
                             ),                                                                                     &
                             i=1,IFD%number_tallies                                                                 &
                           )
           End Do
        End If
!
     End if
!
  End Procedure BBB
!
!====================================================================================================
!
  Module Procedure CCC ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows   vs Columns
! Energy vs tally/error (user bin/tally number/surface|cell/cosine bin)
!
     Integer(KIND=ikind) :: i, j, k, l
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F410
        bod = F200
     Else
        hed = F310
        bod = F100
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'CCC'
       Integer(KIND=sikind) :: cols
       Integer(KIND=ikind)  :: h
       Character(LEN=1024)  :: cmax, ccols
       cols = 0
       Do h = 1, IFD%number_tallies
          cols = cols + OFD%maxC * OFD%maxU(IFD%ital(h))
       End Do
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Write (LU,hed) (                                  &
                      (                                &
                        (                              &
                          int(MC%user(IFD%ital(i),j)), &
                          IFD%mtal(i),                 &
                          IFD%surfcell(i),             &
                          k,                           &
                          k=1,OFD%maxC                 &
                        ),                             &
                        j=1,OFD%maxU(IFD%ital(i))      &
                      ),                               &
                      i=1,IFD%number_tallies           &
                    )
!
     If ( IFD%permev ) Then
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                           &
                       MC%energy(IFD%ital(1),j),                                                                                           &
                     (                                                                                                                     &
                       (                                                                                                                   &
                         (                                                                                                                 &
                           MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i))                                           / MC%energy(IFD%ital(i),j), &
                           MC%err(IFD%ital(i),j,k,1,1,l,IFD%isuf(i))*MC%tal(IFD%ital(i),1,k,1,1,l,IFD%isuf(i)) / MC%energy(IFD%ital(i),j), &
                           k=1,OFD%maxC                                                                                                    &
                         ),                                                                                                                &
                         l=1,OFD%maxU(IFD%ital(i))                                                                                         &
                       ),                                                                                                                  &
                       i=1,IFD%number_tallies                                                                                              &
                     )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                                                        &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) )                                   / 2,                                                     &
                        (                                                                                                                                                  &
                          (                                                                                                                                                &
                            (                                                                                                                                              &
                              MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i))                                           / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                              MC%err(IFD%ital(i),j,k,1,1,l,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i)) / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                              k=1,OFD%maxC                                                                                                                                 &
                            ),                                                                                                                                             &
                            l=1,OFD%maxU(IFD%ital(i))                                                                                                                      &
                          ),                                                                                                                                               &
                          i=1,IFD%number_tallies                                                                                                                           &
                        )
        End Do
!
     Else
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                &
                       MC%energy(IFD%ital(1),j),                                                                &
                     (                                                                                          &
                       (                                                                                        &
                         (                                                                                      &
                           MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i)),                                           &
                           MC%err(IFD%ital(i),j,k,1,1,l,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i)), &
                           k=1,OFD%maxC                                                                         &
                         ),                                                                                     &
                         l=1,OFD%maxU(IFD%ital(i))                                                              &
                       ),                                                                                       &
                       i=1,IFD%number_tallies                                                                   &
                     )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) ) / 2,                               &
                        (                                                                                          &
                          (                                                                                        &
                            (                                                                                      &
                              MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i)),                                           &
                              MC%err(IFD%ital(i),j,k,1,1,l,IFD%isuf(i))*MC%tal(IFD%ital(i),j,k,1,1,l,IFD%isuf(i)), &
                              k=1,OFD%maxC                                                                         &
                            ),                                                                                     &
                            l=1,OFD%maxU(IFD%ital(i))                                                              &
                          ),                                                                                       &
                          i=1,IFD%number_tallies                                                                   &
                        )
        End Do
!
     End If
!
  End Procedure CCC
!
!====================================================================================================
!
  Module Procedure DDD ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows vs Columns
! Z    vs A for cross section values in barns (Tally 50)
!
     Integer(KIND=ikind)                            :: i, j, k, max_Z, max_A
     Integer(KIND=ikind), Allocatable, Dimension(:) :: AA, A_4_Z
     Real(KIND=ikind),    Allocatable, Dimension(:) :: VV
     Character(LEN=1024)                            :: hed, bod1, bod2
     Logical                                        :: Check_all
!
     If ( IFD%CSV ) Then
        hed  = F480
        bod1 = F230
        bod2 = F231
     Else
        hed  = F380
        bod1 = F130
        bod2 = F131
     End If
!
     max_Z = 0
     Do j = 1, 100
        Allocate ( AA ( MC%TID(j)%number_isotopes ) )
        AA = MC%Convert_Z_2_A ( j )
        Do k = 1, MC%TID(j)%number_isotopes
           If ( MC%Check_ZA_4_Val ( IFD%ital(1), j, AA(k) ) ) Then
              max_Z = max_Z + 1
              Exit
           End If
        End Do
        Deallocate ( AA )
     End Do
!
     Allocate ( A_4_Z(max_Z), source = 0 )
     Do j = 1, 100
        Allocate ( AA ( MC%TID(j)%number_isotopes ) )
        AA = MC%Convert_Z_2_A ( j )
        Do k = 1, MC%TID(j)%number_isotopes
           If ( MC%Check_ZA_4_Val ( IFD%ital(1), j, AA(k) ) ) Then
              A_4_Z(j) = A_4_Z(j) + 1
           End If
        End Do
        Deallocate ( AA )
     End Do
     max_A = maxval ( A_4_Z(:) )
!
     Write (LU,hed) ( 'A', j = 1, max_A )
!
     Do j = 1, max_Z
        Write (LU,bod1,advance='no') j, MC%Convert_Z_2_Name(j)
        Allocate ( AA ( MC%TID(j)%number_isotopes ) )
        AA = MC%Convert_Z_2_A ( j )
        Do k = 1, A_4_Z(j)
           If ( MC%Check_ZA_4_Val ( IFD%ital(1), j, AA(k) ) ) Then
              Allocate ( VV(2) )
              VV = MC%Convert_ZA_2_Val ( IFD%ital(1), j, AA(k) )
              Write (LU,bod2,advance='no') AA(k), VV(1), VV(2)
              Deallocate ( VV )
           End If
        End Do
        Write (LU,*)
        Deallocate ( AA )
     End Do
!
     Deallocate ( A_4_Z )
!
  End Procedure DDD
!
!====================================================================================================
!
  Module Procedure EEE ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows   vs Columns
! Energy vs tally/error (Z/A/tally number/surface|cell/cosine bin)
!
     Integer(KIND=ikind) :: i, j, k, l
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F400
        bod = F200
     Else
        hed = F300
        bod = F100
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'EEE'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxC * ( OFD%np - OFD%nnp + 1 ) * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Write (LU,hed) (                        &
                      (                      &
                        (                    &
                          OFD%iz(j),         &
                          OFD%ia(j),         &
                          IFD%mtal(i),       &
                          IFD%surfcell(i),   &
                          k,                 &
                          k=1,OFD%maxC       &
                        ),                   &
                        j=OFD%nnp,OFD%np     &
                      ),                     &
                      i=1,IFD%number_tallies &
                    )
!
     If ( IFD%permev ) Then
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                         &
                       MC%energy(IFD%ital(1),j),                                                                                         &
                     (                                                                                                                   &
                       (                                                                                                                 &
                         (                                                                                                               &
                           OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l)                                          / MC%energy(IFD%ital(i),j), &
                           OFD%myerr(IFD%ital(i),j,k,IFD%isuf(i),l)*OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l) / MC%energy(IFD%ital(i),j), &
                           k=1,OFD%maxC                                                                                                  &
                         ),                                                                                                              &
                         l=OFD%nnp,OFD%np                                                                                                &
                       ),                                                                                                                &
                       i=1,IFD%number_tallies                                                                                            &
                     )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                                                      &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1))                                  / 2,                                                     &
                        (                                                                                                                                                &
                          (                                                                                                                                              &
                            (                                                                                                                                            &
                              OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l)                                          / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                              OFD%myerr(IFD%ital(i),j,k,IFD%isuf(i),l)*OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l) / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                              k=1,OFD%maxC                                                                                                                               &
                            ),                                                                                                                                           &
                            l=OFD%nnp,OFD%np                                                                                                                             &
                          ),                                                                                                                                             &
                          i=1,IFD%number_tallies                                                                                                                         &
                        )
        End Do
!
     Else
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                       MC%energy(IFD%ital(1),j),                                                              &
                     (                                                                                        &
                       (                                                                                      &
                         (                                                                                    &
                           OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l),                                          &
                           OFD%myerr(IFD%ital(i),j,k,IFD%isuf(i),l)*OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l), &
                           k=1,OFD%maxC                                                                       &
                         ),                                                                                   &
                         l=OFD%nnp,OFD%np                                                                     &
                       ),                                                                                     &
                       i=1,IFD%number_tallies                                                                 &
                     )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) ) / 2,                             &
                        (                                                                                        &
                          (                                                                                      &
                            (                                                                                    &
                              OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l),                                          &
                              OFD%myerr(IFD%ital(i),j,k,IFD%isuf(i),l)*OFD%mytal(IFD%ital(i),j,k,IFD%isuf(i),l), &
                              k=1,OFD%maxC                                                                       &
                            ),                                                                                   &
                            l=OFD%nnp,OFD%np                                                                     &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
        End Do
     End If
!
  End Procedure EEE
!
!====================================================================================================
!
  Module Procedure FFF ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs total energy tally/error (tally number/cosine bin)
!
     Integer(KIND=ikind) :: i, k, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F440
        bod = F220
     Else
        hed = F340
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'FFF'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxC * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     If ( MC%tenergy(IFD%ital(1)) ) Then
!
        Write (LU,hed) (                        &
                         (                      &
                           IFD%mtal(i),         &
                           k,                   &
                           k=1,OFD%maxC         &
                         ),                     &
                         i=1,IFD%number_tallies &
                       )
        Do m = 1, MC%mFbnum
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                           &
                        (                                                                                      &
                          (                                                                                    &
                            MC%tal(IFD%ital(i),OFD%maxE+1,k,1,1,1,m),                                          &
                            MC%err(IFD%ital(i),OFD%maxE+1,k,1,1,1,m)*MC%tal(IFD%ital(i),OFD%maxE+1,k,1,1,1,m), &
                            k=1,OFD%maxC                                                                       &
                          ),                                                                                   &
                          i=1,IFD%number_tallies                                                               &
                        )
        End Do
!
     Else
!
        Write (* ,10) 'The total over cosine you have chossen does not have an energy total bin'
        Write (LU,10) 'The total over cosine you have chossen does not have an energy total bin'
!
     End If
!
10   Format ( a )
!
  End Procedure FFF
!
!====================================================================================================
!
!
  Module Procedure GGG ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs total energy tally/error (tally/energy bin)
!
     Integer(KIND=ikind) :: i, k, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F440
        bod = F220
     Else
        hed = F340
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'GGG'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxE * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     If ( MC%tcos(IFD%ital(1)) ) Then
!
        Write (LU,hed) (                        &
                         (                      &
                           IFD%mtal(i),         &
                           k,                   &
                           k=1,OFD%maxE         &
                         ),                     &
                         i=1,IFD%number_tallies &
                       )
        Do m = 1, MC%mFbnum
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                           &
                        (                                                                                      &
                          (                                                                                    &
                            MC%tal(IFD%ital(i),k,OFD%maxC+1,1,1,1,m),                                          &
                            MC%err(IFD%ital(i),k,OFD%maxC+1,1,1,1,m)*MC%tal(IFD%ital(i),k,OFD%maxC+1,1,1,1,m), &
                            k=1,OFD%maxE                                                                       &
                          ),                                                                                   &
                          i=1,IFD%number_tallies                                                               &
                        )
        End Do
!
     Else
!
        Write (*, 10) 'The total over energy you have chossen does not have a cosine total bin'
        Write (LU,10) 'The total over energy you have chossen does not have a cosine total bin'
!
     End If
!
10   Format ( a )
!
  End Procedure GGG
!
!====================================================================================================
!
  Module Procedure HHH ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs tally/err (tally number/total over Energy and Cosine)
!
     Integer(KIND=ikind) :: i, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F440
        bod = F220
     Else
        hed = F340
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'HHH'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     If ( ( OFD%maxE .gt. 1 )  .and.  ( OFD%maxE .eq. MC%Ebnum(IFD%ital(1)) )  .and.  ( OFD%maxC .gt. 1 )  .and.  ( OFD%maxC .eq. MC%Cbnum(IFD%ital(1)) ) ) Then
!
        Write (*, 10) 'There is no total Energy and Cosine bin in the tally(ies) but only first tally checked'
        Write (LU,10) 'There is no total Energy and Cosine bin in the tally(ies) but only first tally checked'
!
     Else
!
        Write (LU,hed) (                        &
                         IFD%mtal(i),           &
                         0,                     &
                         i=1,IFD%number_tallies &
                       )
        Do m = 1, MC%Fbnum(IFD%ital(1))
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                                                                                       &
                        ( MC%tal(IFD%ital(i),MC%Ebnum(IFD%ital(i)),MC%Cbnum(IFD%ital(i)),1,1,1,m),                                                                         &
                          MC%err(IFD%ital(i),MC%Ebnum(IFD%ital(i)),MC%Cbnum(IFD%ital(i)),1,1,1,m)*MC%tal(IFD%ital(i),MC%Ebnum(IFD%ital(i)),MC%Cbnum(IFD%ital(i)),1,1,1,m), &
                          i=1,IFD%number_tallies                                                                                                                           &
                        )
        End Do
!
     End If
!
10   Format ( a )
!
  End Procedure HHH
!
!====================================================================================================
!
  Module Procedure III ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs Cosine total tally/error (user tag/tally number/cosine bin)
!
     Integer(KIND=ikind) :: i, j, k, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F450
        bod = F220
     Else
        hed = F350
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'III'
       Integer(KIND=sikind) :: cols
       Integer(KIND=ikind)  :: h
       Character(LEN=1024)  :: cmax, ccols
       cols = 0
       Do h = 1, IFD%number_tallies
          cols = cols + OFD%maxU(IFD%ital(h)) * OFD%maxC
       End Do
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     If ( MC%tenergy(IFD%ital(1)) ) Then
!
        Write (LU,hed) (                                  &
                         (                                &
                           (                              &
                             int(MC%user(IFD%ital(i),j)), &
                             IFD%mtal(i),                 &
                             k,                           &
                             j=1,OFD%maxU(IFD%ital(i))    &
                           ),                             &
                           k=1,OFD%maxC                   &
                         ),                               &
                         i=1,IFD%number_tallies           &
                       )
        Do m = 1, MC%mFbnum
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                             &
                        (                                                                                        &
                          (                                                                                      &
                            (                                                                                    &
                              MC%tal(IFD%ital(i),OFD%maxE+1,k,1,1,j,m),                                          &
                              MC%err(IFD%ital(i),OFD%maxE+1,k,1,1,j,m)*MC%tal(IFD%ital(i),OFD%maxE+1,k,1,1,j,m), &
                              j=1,OFD%maxU(IFD%ital(i))                                                          &
                            ),                                                                                   &
                            k=1,OFD%maxC                                                                         &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
        End Do
!
     Else
!
        Write (*, 10) 'The total over cosine you have chossen does not have an energy total bin'
        Write (LU,10) 'The total over cosine you have chossen does not have an energy total bin'
!
     End If
!
10   Format ( a )
!
  End Procedure III
!
!====================================================================================================
!
  Module Procedure JJJ ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs Energy total tally/error (user tag/tally number/user bin)
!
     Integer(KIND=ikind) :: i, j, k, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F440
        bod = F220
     Else
        hed = F340
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'JJJ'
       Integer(KIND=sikind) :: cols
       Integer(KIND=ikind)  :: h
       Character(LEN=1024)  :: cmax, ccols
       cols = 0
       Do h = 1, IFD%number_tallies
          cols = cols + OFD%maxU(IFD%ital(h)) * OFD%maxE
       End Do
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     If ( MC%tcos(IFD%ital(1)) ) Then
!
        Write (LU,hed) (                                  &
                         (                                &
                           (                              &
                             int(MC%user(IFD%ital(i),j)), &
                             IFD%mtal(i),                 &
                             k,                           &
                             j=1,OFD%maxU(IFD%ital(i))    &
                           ),                             &
                           k=1,OFD%maxE                   &
                         ),                               &
                         i=1,IFD%number_tallies           &
                       )
        Do m = 1, MC%mFbnum
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                             &
                        (                                                                                        &
                          (                                                                                      &
                            (                                                                                    &
                              MC%tal(IFD%ital(i),k,OFD%maxC+1,1,1,j,m),                                          &
                              MC%err(IFD%ital(i),k,OFD%maxC+1,1,1,j,m)*MC%tal(IFD%ital(i),k,OFD%maxC+1,1,1,j,m), &
                              j=1,OFD%maxU(IFD%ital(i))                                                          &
                            ),                                                                                   &
                            k=1,OFD%maxE                                                                         &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
        End Do
!
     Else
!
        Write (*, 10) 'The total over energy you have chossen does not have a cosine total bin'
        Write (LU,10) 'The total over energy you have chossen does not have a cosine total bin'
!
     End If
!
10   Format ( a )
!
  End Procedure JJJ
!
!====================================================================================================
!
  Module Procedure KKK ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs user tally/error (user tag/tally number/user bin)
!
     Integer(KIND=ikind) :: i, j, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F450
        bod = F220
     Else
        hed = F350
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'KKK'
       Integer(KIND=sikind) :: cols
       Integer(KIND=ikind)  :: h
       Character(LEN=1024)  :: cmax, ccols
       cols = 0
       Do h = 1, IFD%number_tallies
          cols = cols + OFD%maxU(IFD%ital(h))
       End Do
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Write (LU,hed) (                                &
                      (                              &
                        int(MC%user(IFD%ital(i),j)), &
                        IFD%mtal(i),                 &
                        j,                           &
                        j=1,OFD%maxU(IFD%ital(i))    &
                      ),                             &
                      i=1,IFD%number_tallies         &
                    )
     Do m = 1, MC%mFbnum
        Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                         &
                     (                                                                    &
                       (                                                                  &
                         MC%tal(IFD%ital(i),1,1,1,1,j,m),                                 &
                         MC%err(IFD%ital(i),1,1,1,1,j,m)*MC%tal(IFD%ital(i),1,1,1,1,j,m), &
                         j=1,OFD%maxU(IFD%ital(i))                                        &
                       ),                                                                 &
                       i=1,IFD%number_tallies                                             &
                     )
     End Do
!
  End Procedure KKK
!
!====================================================================================================
!
  Module Procedure LLL ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs Cosine total tally/error (Z/A/tally number/cosine bin)
!
     Integer(KIND=ikind) :: i, j, k, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F460
        bod = F220
     Else
        hed = F360
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'LLL'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = ( OFD%np - OFD%nnp + 1 ) * OFD%maxC * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // " at a current number of " // trim(ccols)
       End If
     End Block
!
     If ( MC%tenergy(IFD%ital(1)) ) Then
!
        Write (LU,hed) (                        &
                         (                      &
                           (                    &
                             OFD%iz(j),         &
                             OFD%ia(j),         &
                             IFD%mtal(i),       &
                             k,                 &
                             j=OFD%nnp,OFD%np   &
                           ),                   &
                           k=1,OFD%maxC         &
                         ),                     &
                         i=1,IFD%number_tallies &
                       )
        Do m = 1, MC%mFbnum
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                           &
                        (                                                                                      &
                          (                                                                                    &
                            (                                                                                  &
                              OFD%mytal(IFD%ital(i),OFD%maxE+1,k,m,j),                                         &
                              OFD%myerr(IFD%ital(i),OFD%maxE+1,k,m,j)*OFD%mytal(IFD%ital(i),OFD%maxE+1,k,m,j), &
                              j=OFD%nnp,OFD%np                                                                 &
                            ),                                                                                 &
                            k=1,OFD%maxC                                                                       &
                          ),                                                                                   &
                          i=1,IFD%number_tallies                                                               &
                        )
        End Do
!
     Else
!
        Write (*, 10) 'The total over cosine you have chossen does not have an energy total bin'
        Write (LU,10) 'The total over cosine you have chossen does not have an energy total bin'
!
     End If
!
10   Format ( a )
!
  End Procedure LLL
!
!====================================================================================================
!
  Module Procedure MMM ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs Cosine total tally/error (Z/A/tally number/energy bin)
!
     Integer             :: i, j, k, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F460
        bod = F220
     Else
        hed = F360
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'MMM'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = ( OFD%np - OFD%nnp + 1 ) * OFD%maxE * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     If ( MC%tcos(IFD%ital(1)) ) Then
!
        Write (LU,hed) (                        &
                         (                      &
                           (                    &
                             OFD%iz(j),         &
                             OFD%ia(j),         &
                             IFD%mtal(i),       &
                             k,                 &
                             j=OFD%nnp,OFD%np   &
                           ),                   &
                           k=1,OFD%maxE         &
                         ),                     &
                         i=1,IFD%number_tallies &
                       )
        Do m = 1, MC%mFbnum
           Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                                           &
                        (                                                                                      &
                          (                                                                                    &
                            (                                                                                  &
                              OFD%mytal(IFD%ital(i),k,OFD%maxC+1,m,j),                                         &
                              OFD%myerr(IFD%ital(i),k,OFD%maxC+1,m,j)*OFD%mytal(IFD%ital(i),k,OFD%maxC+1,m,j), &
                              j=OFD%nnp,OFD%np                                                                 &
                            ),                                                                                 &
                            k=1,OFD%maxE                                                                       &
                          ),                                                                                   &
                          i=1,IFD%number_tallies                                                               &
                        )
        End Do
!
     Else
!
        Write (*, 10) 'The total over energy you have chossen does not have a cosine total bin'
        Write (LU,10) 'The total over energy you have chossen does not have a cosine total bin'
!
     End If
!
10   Format ( a )
!
  End Procedure MMM
!
!====================================================================================================
!
  Module Procedure NNN ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs Cosine and Energy total tally/error (Z/A/tally number)
!
     Integer             :: i, j, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F470
        bod = F220
     Else
        hed = F370
        bod = F120
     End If
!
     Write (LU,hed) (                        &
                      (                      &
                        OFD%iz(j),           &
                        OFD%ia(j),           &
                        IFD%mtal(i),         &
                        j=OFD%nnp,OFD%np     &
                      ),                     &
                      i=1,IFD%number_tallies &
                    )
     Do m = 1, MC%mFbnum
        Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                       &
                     (                                                                  &
                       (                                                                &
                         OFD%mytal(IFD%ital(i),1,1,m,j),                                &
                         OFD%myerr(IFD%ital(i),1,1,m,j)*OFD%mytal(IFD%ital(i),1,1,m,j), &
                         j=OFD%nnp,OFD%np                                               &
                       ),                                                               &
                       i=1,IFD%number_tallies                                           &
                     )
     End Do
!
  End Procedure NNN
!
!====================================================================================================
!
  Module Procedure OOO ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows   vs Columns
! Energy vs tally/error (tally number/surface|cell/segment divisor bin)
! 
     Integer(KIND=ikind) :: i, j, k
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F420
        bod = F200
     Else
        hed = F320
        bod = F100
     End If
!
     Block
       Character(LEN=3)     :: subp = 'OOO'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxS * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Write (LU,hed) (                        &
                      (                      &
                        IFD%mtal(i),         &
                        IFD%surfcell(i),     &
                        k,                   &
                        k=1,OFD%maxS         &
                      ),                     &
                      i=1,IFD%number_tallies &
                    )
!
     If ( IFD%permev ) Then
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                           &
                       MC%energy(IFD%ital(1),j),                                                                                           &
                       (                                                                                                                   &
                         ( MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i))                                           / MC%energy(IFD%ital(i),j), &
                           MC%err(IFD%ital(i),j,1,1,k,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i)) / MC%energy(IFD%ital(i),j), &
                           k=1,OFD%maxS                                                                                                    &
                         ),                                                                                                                &
                         i=1,IFD%number_tallies                                                                                            &
                       )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                                                                      &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) )                                 / 2,                                                     &
                        (                                                                                                                                                &
                          ( MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i))                                           / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                            MC%err(IFD%ital(i),j,1,1,k,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i)) / (MC%energy(IFD%ital(i),j)-MC%energy(IFD%ital(i),j-1)), &
                            k=1,OFD%maxS                                                                                                                                 &
                          ),                                                                                                                                             &
                          i=1,IFD%number_tallies                                                                                                                         &
                        )
        End Do
!
     Else
!
        j = 1
        Write (LU,bod) MC%energy(IFD%ital(1),j),                                                                &
                       MC%energy(IFD%ital(1),j),                                                                &
                       (                                                                                        &
                         ( MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i)),                                           &
                           MC%err(IFD%ital(i),j,1,1,k,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i)), &
                           k=1,OFD%maxS                                                                         &
                         ),                                                                                     &
                         i=1,IFD%number_tallies                                                                 &
                       )
        Do j = 2, OFD%maxE
           Write (LU,bod) MC%energy(IFD%ital(1),j),                                                              &
                        ( MC%energy(IFD%ital(1),j)+MC%energy(IFD%ital(1),j-1) ) / 2,                             &
                        (                                                                                        &
                          ( MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i)),                                           &
                            MC%err(IFD%ital(i),j,1,1,k,1,IFD%isuf(i))*MC%tal(IFD%ital(i),j,1,1,k,1,IFD%isuf(i)), &
                            k=1,OFD%maxS                                                                         &
                          ),                                                                                     &
                          i=1,IFD%number_tallies                                                                 &
                        )
        End Do
!
     End if
!
  End Procedure OOO
!
!====================================================================================================
!
  Module Procedure PPP ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows         vs Columns
! Surface|cell vs user tally/error (tally number)
!
     Integer(KIND=ikind) :: i, j, m
     Character(LEN=1024) :: hed, bod
!
     If ( IFD%CSV ) Then
        hed = F490
        bod = F220
     Else
        hed = F390
        bod = F120
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'PPP'
       Integer(KIND=sikind) :: cols
       Integer(KIND=ikind)  :: h
       Character(LEN=1024)  :: cmax, ccols
       cols = 0
       Do h = 1, IFD%number_tallies
          cols = cols + 1
       End Do
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Write (LU,hed) (                              &
                      IFD%mtal(i),                 &
                      i=1,IFD%number_tallies       &
                    )
     Do m = 1, MC%mFbnum
        Write (LU,bod) MC%celsurf(IFD%ital(1),m),                                         &
                     (                                                                    &
                       (                                                                  &
                         MC%tal(IFD%ital(i),1,1,1,1,j,m),                                 &
                         MC%err(IFD%ital(i),1,1,1,1,j,m)*MC%tal(IFD%ital(i),1,1,1,1,j,m), &
                         j=OFD%maxU(IFD%ital(i))+1,OFD%maxU(IFD%ital(i))+1                &
                       ),                                                                 &
                       i=1,IFD%number_tallies                                             &
                     )
     End Do
!
  End Procedure PPP
!
!====================================================================================================
!
  Module Procedure QQQ ! ( WD, LU, IFD, OFD, MC )
!       Class ( Write_Data ),      Intent(in) :: WD
!       Integer,                   Intent(in) :: LU
!       Type ( Input_File_Data ),  Intent(in) :: IFD
!       Type ( Output_File_Data ), Intent(in) :: OFD
!       Type ( MCTAL_Data ),       Intent(in) :: MC
!
! Rows   vs Columns
! tally number vs tally comment
!
     Integer(KIND=ikind)  :: i, j
     Character(LEN=1024)  :: bod
!
     If ( IFD%CSV ) Then
        bod = "(i7,',',a)"
     Else
        bod = "(i7,1x, a)"
     End If
! 
     Block
       Character(LEN=3)     :: subp = 'QQQ'
       Integer(KIND=sikind) :: cols
       Character(LEN=1024)  :: cmax, ccols
       cols = OFD%maxE * IFD%number_tallies
       If ( cols .gt. MAX_COL ) Then
          Write ( cmax,  '(i0)' ) MAX_COL
          Write ( ccols, '(i0)' ) cols
          Error Stop subp // " - maximum number of columns greater than " // trim(cmax) // ' at a current number of ' // trim(ccols)
       End If
     End Block
!
     Do i = 1, MC%ntal
        Write ( LU, bod ) MC%tnum(i), trim(MC%talcom(i,1))
     End Do
!
  End Procedure QQQ
!
!===================================================================================================
!
End Submodule write_data_smod
