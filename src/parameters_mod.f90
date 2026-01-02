Module parameters_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Integer(KIND=ikind), Parameter :: number_comment = -1, genxs        = 0, total_surf       = 1, total_dist_inp = 2, total_dist_tot = 3
  Integer(KIND=ikind), Parameter :: indep_none     =  0, indep_energy = 1, indep_cosine     = 2
  Integer(KIND=ikind), Parameter :: utal_none      =  0, utal_no_map  = 1, utal_OLTARIS_map = 2, utal_Z_map     = 3, utal_GZ_map    = 4, utal_sum = 5, segment_div = 6
!
End Module parameters_mod
