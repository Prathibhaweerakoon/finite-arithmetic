module rec1
  use types
  implicit none

contains

  subroutine compute(nmax, rk)
    integer, intent(in) :: nmax, rk
    integer :: n
    real(kind=rk) :: In, prev, expm1

    expm1 = exp(-1.0_rk)
    In = 1.0_rk - expm1

    print *, "n = 0", In

    do n = 1, nmax
      prev = In
      In = n * In - expm1

      print *, "n =", n, " I =", In

      if (In <= 0.0_rk) then
        print *, "CRASH at n =", n
        exit
      end if

      if (In >= prev) then
        print *, "CRASH at n =", n
        exit
      end if

    end do

  end subroutine

end module rec1