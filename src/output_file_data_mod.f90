Module output_file_data_mod
!
  Use kind_parameters_mod
  Use parameters_mod
  Use mctal_data_mod
!
  Implicit None
!
  Private
  Public :: Output_File_Data
!
  Type Output_File_Data
!
     Integer(KIND=ikind)                                    :: maxE, maxC, maxS, nnp, np
     Integer(KIND=ikind), Allocatable, Dimension(:)         :: maxU, ia, iz
!
     Real(KIND=rkind),    Allocatable, Dimension(:,:,:,:,:) :: mytal, myerr
!
     Logical, Private,    Allocatable, Dimension(:)         :: usertal
!
  Contains
!
     Procedure, Public  :: Max_Bins
     Procedure, Public  :: Max_User_Bins
     Procedure, Public  :: Set_and_Check_User_Bins
!
     Procedure, Private :: User_Bins_Exist, Set_Max_Bins, Check_Max_Bins, Reset_Max_Bins
     Procedure, Private :: Map_MCNP_2_OLTARIS, Map_MCNP_2_Z, Map_MCNP_2_GZ, Map_MCNP_2_sum
!
  End Type Output_File_Data
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Interface
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Max_Bins ( OFD, num, ital, Xbnum, tX, Error ) Result ( maxX )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: num
       Integer(KIND=ikind), Dimension(num), Intent(in)    :: ital
       Integer(KIND=ikind), Dimension(:),   Intent(in)    :: Xbnum
       Logical,             Dimension(:),   Intent(in)    :: tX
       Logical,                             Intent(out)   :: Error
       Integer(KIND=ikind)                                :: maxX
     End Function Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Subroutine Max_User_Bins ( OFD, ntal, Ubnum, tuser )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: ntal
       Integer(KIND=ikind), Dimension(:),   Intent(in)    :: Ubnum
       Logical,             Dimension(:),   Intent(in)    :: tuser
     End Subroutine Max_User_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Set_and_Check_User_Bins ( OFD, OU, utal, num, mtal, ital, MC ) Result ( Error )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: OU, utal, num
       Integer(KIND=ikind), Dimension(num), Intent(in)    :: mtal, ital
       Type ( MCTAL_Data ),                 Intent(in)    :: MC
       Logical                                            :: Error
     End Function Set_and_Check_User_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function User_Bins_Exist ( OFD, num, ital, ierr ) Result ( Exist )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: num
       Integer(KIND=ikind), Dimension(num), Intent(in)    :: ital
       Integer(KIND=ikind),                 Intent(out)   :: ierr
       Logical                                            :: Exist
     End Function User_Bins_Exist
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Set_MAX_Bins ( OFD, num, ital, Xbnum ) Result ( maxX )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: num
       Integer(KIND=ikind), Dimension(num), Intent(in)    :: ital
       Integer(KIND=ikind), Dimension(:),   Intent(in)    :: Xbnum
       Integer(KIND=ikind)                                :: maxX
     End Function Set_Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Check_MAX_Bins ( OFD, num, ital, Xbnum, maxX ) Result ( Error )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: num
       Integer(KIND=ikind), Dimension(num), Intent(in)    :: ital
       Integer(KIND=ikind), Dimension(:),   Intent(in)    :: Xbnum
       Integer(KIND=ikind),                 Intent(in)    :: maxX
       Logical                                            :: Error
     End Function Check_Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Reset_Max_Bins ( OFD, maxX, num, ital, tX ) Result ( maxX_out )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                 Intent(in)    :: maxX, num
       Integer(KIND=ikind), Dimension(num), Intent(in)    :: ital
       Logical,             Dimension(:),   Intent(in)    :: tX
       Integer(KIND=ikind)                                :: maxX_out
     End Function Reset_Max_Bins
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Subroutine Map_MCNP_2_OLTARIS ( OFD, OU, mtal, nnp, np, ia, iz, mytal, myerr, MC )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                                    Intent(in)    :: OU
       Integer(KIND=ikind),              Dimension(:),         Intent(in)    :: mtal
       Integer(KIND=ikind),                                    Intent(out)   :: nnp, np
       Integer(KIND=ikind), Allocatable, Dimension(:),         Intent(out)   :: ia, iz
       Real(KIND=rkind),    Allocatable, Dimension(:,:,:,:,:), Intent(out)   :: mytal, myerr
       Type ( MCTAL_Data ),                                    Intent(in)    :: MC
     End Subroutine Map_MCNP_2_OLTARIS
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Subroutine Map_MCNP_2_Z ( OFD, OU, mtal, nnp, np, ia, iz, mytal, myerr, MC )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                                    Intent(in)    :: OU
       Integer(KIND=ikind),              Dimension(:),         Intent(in)    :: mtal
       Integer(KIND=ikind),                                    Intent(out)   :: nnp, np
       Integer(KIND=ikind), Allocatable, Dimension(:),         Intent(out)   :: ia, iz
       Real(KIND=rkind),    Allocatable, Dimension(:,:,:,:,:), Intent(out)   :: mytal, myerr
       Type ( MCTAL_Data ),                                    Intent(in)    :: MC
     End Subroutine Map_MCNP_2_Z
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Subroutine Map_MCNP_2_GZ ( OFD, OU, mtal, nnp, np, ia, iz, mytal, myerr, MC )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                                    Intent(in)    :: OU
       Integer(KIND=ikind),              Dimension(:),         Intent(in)    :: mtal
       Integer(KIND=ikind),                                    Intent(out)   :: nnp, np
       Integer(KIND=ikind), Allocatable, Dimension(:),         Intent(out)   :: ia, iz
       Real(KIND=rkind),    Allocatable, Dimension(:,:,:,:,:), Intent(out)   :: mytal, myerr
       Type ( MCTAL_Data ),                                    Intent(in)    :: MC
     End Subroutine Map_MCNP_2_GZ
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Subroutine Map_MCNP_2_sum ( OFD, OU, mtal, nnp, np, ia, iz, mytal, myerr, MC )
       Implicit None
       Class ( Output_File_Data ),          Intent(inout) :: OFD
       Integer(KIND=ikind),                                    Intent(in)    :: OU
       Integer(KIND=ikind),              Dimension(:),         Intent(in)    :: mtal
       Integer(KIND=ikind),                                    Intent(out)   :: nnp, np
       Integer(KIND=ikind), Allocatable, Dimension(:),         Intent(out)   :: ia, iz
       Real(KIND=rkind),    Allocatable, Dimension(:,:,:,:,:), Intent(out)   :: mytal, myerr
       Type ( MCTAL_Data ),                                    Intent(in)    :: MC
     End Subroutine Map_MCNP_2_sum
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  End Interface
!
End Module output_file_data_mod
