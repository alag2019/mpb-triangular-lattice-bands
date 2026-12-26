; Triangular lattice of air holes in a dielectric: TE and TM bands (MPB).
; Based on the tri-holes example distributed with MPB (S. G. Johnson, J. D. Joannopoulos).
(define-param eps 12)    ; dielectric constant of the background
(define-param r 0.45)    ; hole radius / a
(define-param kz 0)      ; out-of-plane wavevector
(set-param! resolution 64)
(set-param! num-bands 10)
(set! geometry-lattice (make lattice (size 1 1 no-size)
                         (basis1 (/ (sqrt 3) 2) 0.5)
                         (basis2 (/ (sqrt 3) 2) -0.5)))
(set! k-points (list (vector3 0 0 kz)            ; Gamma
                     (vector3 0 0.5 kz)          ; M
                     (vector3 (/ -3) (/ 3) kz)   ; K
                     (vector3 0 0 kz)))          ; Gamma
(define-param k-interp 4)
(set! k-points (interpolate k-interp k-points))
(set! default-material (make dielectric (epsilon eps)))
(set! geometry (list (make cylinder (center 0) (material air) (radius r) (height infinity))))
(if (= kz 0) (begin (run-te) (run-tm)) (run))    ; no pure TE/TM bands when kz is not 0
