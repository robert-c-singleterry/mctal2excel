Module input_file_data_mod
!
  Use kind_parameters_mod
  Use parameters_mod
  Use mctal_data_mod
!
  Implicit None
!
  Private
  Public :: Input_File_Data
!
  Type Input_File_Data
     Integer(KIND=ikind)                            :: number_tallies, total, indep, utal
     Integer(KIND=ikind), Allocatable, Dimension(:) :: mtal, surfcell, ital, isuf
     Character(LEN=1024)                            :: outfile
     Logical                                        :: permev, CSV
     Logical,             Allocatable, Dimension(:) :: found1, found2
  Contains
    Procedure :: Read_Input_File
  End Type Input_File_Data
!
  Interface
     Module Subroutine Read_Input_File ( IFD, IU, OU, MC, Error )
       Implicit None
       Class ( Input_File_Data ), Intent(out)   :: IFD
       Integer(KIND=ikind),       Intent(in)    :: IU, OU
       Type ( MCTAL_Data ),       Intent(inout) :: MC
       Logical,                   Intent(out)   :: Error
     End Subroutine Read_Input_File
  End Interface
!
End Module input_file_data_mod
