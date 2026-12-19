
#lang racket

(define hyperbolic-maxwell-1d
  (hash
   'name "hyperbolic-maxwell-1d"
   'coordinates (list `x)
   'state (list `Ex `Ey `Ez `Bx `By `Bz `phi `psi)
   'state-assumptions (list)
   'parameters (list `c `chi `gamma)
   'parameters-assumptions (list `(> c 0.0) `(>= chi 0.0) `(>= gamma 0.0) `(<= chi c) `(<= gamma c))
   'fluxes (list
            (list `(* (* c c) (* chi phi))
                  `(* (* c c) Bz)
                  `(- (* (* c c) By))
                  `(* gamma psi)
                  `(- Ez)
                  `Ey
                  `(* chi Ex)
                  `(* (* c c) (* gamma Bx))))
   'wavespeeds (list
                (list `(- (* c gamma))
                      `(* c gamma)
                      `(- (* c chi))
                      `(* c chi)
                      `(- c)
                      `(- c)
                      `c
                      `c))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-p2-modal-dg-1d
  (hash
   'name "hll"
   'waves (list
           (let ([flux_Ex_L `(* (* c c) (* chi phi_L))]
                 [flux_Ex_R `(* (* c c) (* chi phi_R))]
                 [flux_Ey_L `(* (* c c) Bz_L)]
                 [flux_Ey_R `(* (* c c) Bz_R)]
                 [flux_Ez_L `(- (* (* c c) By_L))]
                 [flux_Ez_R `(- (* (* c c) By_R))]
                 [flux_Bx_L `(* gamma psi_L)]
                 [flux_Bx_R `(* gamma psi_R)]
                 [flux_By_L `(- Ez_L)]
                 [flux_By_R `(- Ez_R)]
                 [flux_Bz_L `Ey_L]
                 [flux_Bz_R `Ey_R]
                 [flux_phi_L `(* chi Ex_L)]
                 [flux_phi_R `(* chi Ex_R)]
                 [flux_psi_L `(* (* c c) (* gamma Bx_L))]
                 [flux_psi_R `(* (* c c) (* gamma Bx_R))]
                 [sl `(- (abs c))]
                 [sr `(abs c)])
             (list
              (list `(+ (* 0.5 (- Ex_R Ex_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ex_R Ex_L))) (- ,flux_Ex_R ,flux_Ex_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Ey_R Ey_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ey_R Ey_L))) (- ,flux_Ey_R ,flux_Ey_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Ez_R Ez_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ez_R Ez_L))) (- ,flux_Ez_R ,flux_Ez_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))
              (list `(- (* 0.5 (- Ex_R Ex_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ex_R Ex_L))) (- ,flux_Ex_R ,flux_Ex_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Ey_R Ey_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ey_R Ey_L))) (- ,flux_Ey_R ,flux_Ey_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Ez_R Ez_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ez_R Ez_L))) (- ,flux_Ez_R ,flux_Ez_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))
              )
             )
           )
   'speeds (list
            (let ([sl `(- (abs c))]
                  [sr `(abs c)])
              (list sl sr)))
   )
  )

(define p2-modal-dg-1d
  (hash
   'name "p2-modal-dg"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (- Ex_0 Ex_1) Ex_2)
                          `(+ (- Ey_0 Ey_1) Ey_2)
                          `(+ (- Ez_0 Ez_1) Ez_2)
                          `(+ (- Bx_0 Bx_1) Bx_2)
                          `(+ (- By_0 By_1) By_2)
                          `(+ (- Bz_0 Bz_1) Bz_2)
                          `(+ (- phi_0 phi_1) phi_2)
                          `(+ (- psi_0 psi_1) psi_2)))
   'right-reconstruction (list
                          (list
                           `(+ (+ Ex_0 Ex_1) Ex_2)
                           `(+ (+ Ey_0 Ey_1) Ey_2)
                           `(+ (+ Ez_0 Ez_1) Ez_2)
                           `(+ (+ Bx_0 Bx_1) Bx_2)
                           `(+ (+ By_0 By_1) By_2)
                           `(+ (+ Bz_0 Bz_1) Bz_2)
                           `(+ (+ phi_0 phi_1) phi_2)
                           `(+ (+ psi_0 psi_1) psi_2)))
   'volume-integrals (let ([Ex_minus `(+ (- Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2))]
                           [Ey_minus `(+ (- Ey_0 (* (sqrt (/ 3.0 5.0)) Ey_1)) (* 0.4 Ey_2))]
                           [Ez_minus `(+ (- Ez_0 (* (sqrt (/ 3.0 5.0)) Ez_1)) (* 0.4 Ez_2))]
                           [Bx_minus `(+ (- Bx_0 (* (sqrt (/ 3.0 5.0)) Bx_1)) (* 0.4 Bx_2))]
                           [By_minus `(+ (- By_0 (* (sqrt (/ 3.0 5.0)) By_1)) (* 0.4 By_2))]
                           [Bz_minus `(+ (- Bz_0 (* (sqrt (/ 3.0 5.0)) Bz_1)) (* 0.4 Bz_2))]
                           [phi_minus `(+ (- phi_0 (* (sqrt (/ 3.0 5.0)) phi_1)) (* 0.4 phi_2))]
                           [psi_minus `(+ (- psi_0 (* (sqrt (/ 3.0 5.0)) psi_1)) (* 0.4 psi_2))]
                           [Ex_center `(- Ex_0 (* 0.5 Ex_2))]
                           [Ey_center `(- Ey_0 (* 0.5 Ey_2))]
                           [Ez_center `(- Ez_0 (* 0.5 Ez_2))]
                           [Bx_center `(- Bx_0 (* 0.5 Bx_2))]
                           [By_center `(- By_0 (* 0.5 By_2))]
                           [Bz_center `(- Bz_0 (* 0.5 Bz_2))]
                           [phi_center `(- phi_0 (* 0.5 phi_2))]
                           [psi_center `(- psi_0 (* 0.5 psi_2))]
                           [Ex_plus `(+ (+ Ex_0 (* (sqrt (/ 3.0 5.0)) Ex_1)) (* 0.4 Ex_2))]
                           [Ey_plus `(+ (+ Ey_0 (* (sqrt (/ 3.0 5.0)) Ey_1)) (* 0.4 Ey_2))]
                           [Ez_plus `(+ (+ Ez_0 (* (sqrt (/ 3.0 5.0)) Ez_1)) (* 0.4 Ez_2))]
                           [Bx_plus `(+ (+ Bx_0 (* (sqrt (/ 3.0 5.0)) Bx_1)) (* 0.4 Bx_2))]
                           [By_plus `(+ (+ By_0 (* (sqrt (/ 3.0 5.0)) By_1)) (* 0.4 By_2))]
                           [Bz_plus `(+ (+ Bz_0 (* (sqrt (/ 3.0 5.0)) Bz_1)) (* 0.4 Bz_2))]
                           [phi_plus `(+ (+ phi_0 (* (sqrt (/ 3.0 5.0)) phi_1)) (* 0.4 phi_2))]
                           [psi_plus `(+ (+ psi_0 (* (sqrt (/ 3.0 5.0)) psi_1)) (* 0.4 psi_2))])
                       (let ([flux_Ex_minus `(* (* c c) (* chi ,phi_minus))]
                             [flux_Ey_minus `(* (* c c) ,Bz_minus)]
                             [flux_Ez_minus `(- (* (* c c) ,By_minus))]
                             [flux_Bx_minus `(* gamma ,psi_minus)]
                             [flux_By_minus `(- ,Ez_minus)]
                             [flux_Bz_minus `,Ey_minus]
                             [flux_phi_minus `(* chi ,Ex_minus)]
                             [flux_psi_minus `(* (* c c) (* gamma ,Bx_minus))]
                             [flux_Ex_center `(* (* c c) (* chi ,phi_center))]
                             [flux_Ey_center `(* (* c c) ,Bz_center)]
                             [flux_Ez_center `(- (* (* c c) ,By_center))]
                             [flux_Bx_center `(* gamma ,psi_center)]
                             [flux_By_center `(- ,Ez_center)]
                             [flux_Bz_center `,Ey_center]
                             [flux_phi_center `(* chi ,Ex_center)]
                             [flux_psi_center `(* (* c c) (* gamma ,Bx_center))]
                             [flux_Ex_plus `(* (* c c) (* chi ,phi_plus))]
                             [flux_Ey_plus `(* (* c c) ,Bz_plus)]
                             [flux_Ez_plus `(- (* (* c c) ,By_plus))]
                             [flux_Bx_plus `(* gamma ,psi_plus)]
                             [flux_By_plus `(- ,Ez_plus)]
                             [flux_Bz_plus `,Ey_plus]
                             [flux_phi_plus `(* chi ,Ex_plus)]
                             [flux_psi_plus `(* (* c c) (* gamma ,Bx_plus))])
                         (list
                          (list
                           (list
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) ,flux_Ex_minus) (* (/ 8.0 9.0) ,flux_Ex_center)) (* (/ 5.0 9.0) ,flux_Ex_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_Ey_minus) (* (/ 8.0 9.0) ,flux_Ey_center)) (* (/ 5.0 9.0) ,flux_Ey_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_Ez_minus) (* (/ 8.0 9.0) ,flux_Ez_center)) (* (/ 5.0 9.0) ,flux_Ez_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_Bx_minus) (* (/ 8.0 9.0) ,flux_Bx_center)) (* (/ 5.0 9.0) ,flux_Bx_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_By_minus) (* (/ 8.0 9.0) ,flux_By_center)) (* (/ 5.0 9.0) ,flux_By_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_Bz_minus) (* (/ 8.0 9.0) ,flux_Bz_center)) (* (/ 5.0 9.0) ,flux_Bz_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_phi_minus) (* (/ 8.0 9.0) ,flux_phi_center)) (* (/ 5.0 9.0) ,flux_phi_plus))
                            `(+ (+ (* (/ 5.0 9.0) ,flux_psi_minus) (* (/ 8.0 9.0) ,flux_psi_center)) (* (/ 5.0 9.0) ,flux_psi_plus)))
                           (list
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Ex_plus ,flux_Ex_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Ey_plus ,flux_Ey_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Ez_plus ,flux_Ez_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Bx_plus ,flux_Bx_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_By_plus ,flux_By_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Bz_plus ,flux_Bz_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_phi_plus ,flux_phi_minus))
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_psi_plus ,flux_psi_minus)))))))
   )
  )

(define ssp-rk3-1d
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
            (list
             (list `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ phi0 (* dt phi0_rhs))
                   `(+ psi0 (* dt psi0_rhs)))
             (list `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 phi0) (* 0.25 (+ phi1 (* dt phi1_rhs))))
                   `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) phi0) (* (/ 2.0 3.0) (+ phi2 (* dt phi2_rhs))))
                   `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ Ex0 (* dt Ex0_rhs))
                         `(+ Ey0 (* dt Ey0_rhs))
                         `(+ Ez0 (* dt Ez0_rhs))
                         `(+ Bx0 (* dt Bx0_rhs))
                         `(+ By0 (* dt By0_rhs))
                         `(+ Bz0 (* dt Bz0_rhs))
                         `(+ phi0 (* dt phi0_rhs))
                         `(+ psi0 (* dt psi0_rhs)))
                   (list `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                         `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                         `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs))))
                         `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                         `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                         `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                         `(+ (* 0.75 phi0) (* 0.25 (+ phi1 (* dt phi1_rhs))))
                         `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                         `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                         `(+ (* (/ 1.0 3.0) phi0) (* (/ 2.0 3.0) (+ phi2 (* dt phi2_rhs))))
                         `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs)))))
                   )
   )
  )
                            