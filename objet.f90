module objet 
    use parametres
    implicit none

TYPE constantes_techniques 
    REAL(PR)::E_x
    REAL(PR)::E_y
    REAL(PR)::G_xy
    REAL(PR)::nu 
    REAL(PR)::eta_x_yx
    REAL(PR)::eta_xy_y
end TYPE

TYPE verchery 
    REAL(PR)::T0
    REAL(PR)::T1
    REAL(PR)::R0
    REAL(PR)::R1
    REAL(PR)::phi0
    REAL(PR)::phi1
end TYPE

contains 

end module