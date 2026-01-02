Module write_data_mod
!
  Use kind_parameters_mod
  Use parameters_mod
  Use input_file_data_mod
  Use output_file_data_mod
  Use mctal_data_mod
!
  Implicit None
!
  Private
  Public :: Write_Data
!
  Type Write_Data
  Contains
     Procedure :: AAA, BBB, CCC, DDD, EEE, FFF, GGG, HHH, III, JJJ, KKK, LLL, MMM, NNN, OOO, PPP, QQQ
  End Type Write_Data
!
  Interface
!
     Module Subroutine AAA ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine AAA
!
     Module Subroutine BBB ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine BBB
!
     Module Subroutine CCC ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine CCC
!
     Module Subroutine DDD ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine DDD
!
     Module Subroutine EEE ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine EEE
!
     Module Subroutine FFF ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine FFF
!
     Module Subroutine GGG ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine GGG
!
     Module Subroutine HHH ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine HHH
!
     Module Subroutine III ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine III
!
     Module Subroutine JJJ ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine JJJ
!
     Module Subroutine KKK ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine KKK
!
     Module Subroutine LLL ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine LLL
!
     Module Subroutine MMM ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine MMM
!
     Module Subroutine NNN ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine NNN
!
     Module Subroutine OOO ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine OOO
!
     Module Subroutine PPP ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine PPP
!
     Module Subroutine QQQ ( WD, LU, IFD, OFD, MC )
       Implicit None
       Class ( Write_Data ),      Intent(in) :: WD
       Integer,                   Intent(in) :: LU
       Type ( Input_File_Data ),  Intent(in) :: IFD
       Type ( Output_File_Data ), Intent(in) :: OFD
       Type ( MCTAL_Data ),       Intent(in) :: MC
     End Subroutine QQQ
!
  End Interface
!
End Module write_data_mod
