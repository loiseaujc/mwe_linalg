module mwe_linalg
   use, intrinsic :: iso_fortran_env, only: wp => real64
   use stdlib_linalg, only: solve_lu
   implicit none(type, external)
   private
   public :: linsolve
contains
   subroutine linsolve(A, b, x)
      real(wp), intent(inout) :: A(:, :), b(:)
      real(wp), intent(out) :: x(:)
      call solve_lu(A, b, x)
   end subroutine linsolve
end module mwe_linalg
