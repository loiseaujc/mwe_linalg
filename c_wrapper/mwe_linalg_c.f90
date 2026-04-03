module mwe_linalg_c
   use iso_fortran_env, only: wp => real64
   use iso_c_binding, only: c_double, c_int
   use mwe_linalg, only: linsolve
   implicit none(type, external)

contains
   subroutine linsolve_c(n, A, b, x)
      integer(c_int), intent(in) :: n
      real(c_double), intent(inout) :: A(n, n), b(n)
      real(c_double), intent(out) :: x(n)
      real(wp), allocatable :: sol(:)
      call linsolve(A, b, sol)
      x = sol
   end subroutine linsolve_c
end module mwe_linalg_c
