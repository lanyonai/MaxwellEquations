
#lang racket

(define hyperbolic-maxwell-2d
  (hash
   'name "hyperbolic-maxwell-2d"
   'coordinates (list `x `y)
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
                  `(* (* c c) (* gamma Bx)))
            (list `(- (* (* c c) Bz))
                  `(* (* c c) (* chi phi))
                  `(* (* c c) Bx)
                  `Ez
                  `(* gamma psi)
                  `(- Ex)
                  `(* chi Ey)
                  `(* (* c c) (* gamma By))))
   'wavespeeds (list
                (list `(- (* c gamma))
                      `(* c gamma)
                      `(- (* c chi))
                      `(* c chi)
                      `(- c)
                      `(- c)
                      `c
                      `c)
                (list `(- (* c gamma))
                      `(* c gamma)
                      `(- (* c chi))
                      `(* c chi)
                      `(- c)
                      `(- c)
                      `c
                      `c))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-2d-p2-modal-dg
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
           (let ([flux_Ex_L `(- (* (* c c) Bz_L))]
                 [flux_Ex_R `(- (* (* c c) Bz_R))]
                 [flux_Ey_L `(* (* c c) (* chi phi_L))]
                 [flux_Ey_R `(* (* c c) (* chi phi_R))]
                 [flux_Ez_L `(* (* c c) Bx_L)]
                 [flux_Ez_R `(* (* c c) Bx_R)]
                 [flux_Bx_L `Ez_L]
                 [flux_Bx_R `Ez_R]
                 [flux_By_L `(* gamma psi_L)]
                 [flux_By_R `(* gamma psi_R)]
                 [flux_Bz_L `(- Ex_L)]
                 [flux_Bz_R `(- Ex_R)]
                 [flux_phi_L `(* chi Ey_L)]
                 [flux_phi_R `(* chi Ey_R)]
                 [flux_psi_L `(* (* c c) (* gamma By_L))]
                 [flux_psi_R `(* (* c c) (* gamma By_R))]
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
              (list sl sr))
            (let ([sl `(- (abs c))]
                  [sr `(abs c)])
              (list sl sr)))
   )
  )

(define p2-modal-dg-2d
  (hash
   'name "p2-modal-dg"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0)))
           (list
            1.0
            `eta
            `(* 0.5 (- (* 3.0 eta eta) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (+ (- Ex_0 Ex_1) Ex_2) (* eta (+ (- Ex_3 Ex_4) Ex_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Ex_6 Ex_7) Ex_8)))
                          `(+ (+ (- Ey_0 Ey_1) Ey_2) (* eta (+ (- Ey_3 Ey_4) Ey_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Ey_6 Ey_7) Ey_8)))
                          `(+ (+ (- Ez_0 Ez_1) Ez_2) (* eta (+ (- Ez_3 Ez_4) Ez_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Ez_6 Ez_7) Ez_8)))
                          `(+ (+ (- Bx_0 Bx_1) Bx_2) (* eta (+ (- Bx_3 Bx_4) Bx_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Bx_6 Bx_7) Bx_8)))
                          `(+ (+ (- By_0 By_1) By_2) (* eta (+ (- By_3 By_4) By_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- By_6 By_7) By_8)))
                          `(+ (+ (- Bz_0 Bz_1) Bz_2) (* eta (+ (- Bz_3 Bz_4) Bz_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Bz_6 Bz_7) Bz_8)))
                          `(+ (+ (- phi_0 phi_1) phi_2) (* eta (+ (- phi_3 phi_4) phi_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- phi_6 phi_7) phi_8)))
                          `(+ (+ (- psi_0 psi_1) psi_2) (* eta (+ (- psi_3 psi_4) psi_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- psi_6 psi_7) psi_8))))
                         (list
                          `(+ (+ (- Ex_0 Ex_3) Ex_6) (* xi (+ (- Ex_1 Ex_4) Ex_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ex_2 Ex_5) Ex_8)))
                          `(+ (+ (- Ey_0 Ey_3) Ey_6) (* xi (+ (- Ey_1 Ey_4) Ey_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ey_2 Ey_5) Ey_8)))
                          `(+ (+ (- Ez_0 Ez_3) Ez_6) (* xi (+ (- Ez_1 Ez_4) Ez_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ez_2 Ez_5) Ez_8)))
                          `(+ (+ (- Bx_0 Bx_3) Bx_6) (* xi (+ (- Bx_1 Bx_4) Bx_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Bx_2 Bx_5) Bx_8)))
                          `(+ (+ (- By_0 By_3) By_6) (* xi (+ (- By_1 By_4) By_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- By_2 By_5) By_8)))
                          `(+ (+ (- Bz_0 Bz_3) Bz_6) (* xi (+ (- Bz_1 Bz_4) Bz_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Bz_2 Bz_5) Bz_8)))
                          `(+ (+ (- phi_0 phi_3) phi_6) (* xi (+ (- phi_1 phi_4) phi_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- phi_2 phi_5) phi_8)))
                          `(+ (+ (- psi_0 psi_3) psi_6) (* xi (+ (- psi_1 psi_4) psi_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- psi_2 psi_5) psi_8)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ (+ Ex_0 Ex_1) Ex_2) (* eta (+ (+ Ex_3 Ex_4) Ex_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ex_6 Ex_7) Ex_8)))
                           `(+ (+ (+ Ey_0 Ey_1) Ey_2) (* eta (+ (+ Ey_3 Ey_4) Ey_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ey_6 Ey_7) Ey_8)))
                           `(+ (+ (+ Ez_0 Ez_1) Ez_2) (* eta (+ (+ Ez_3 Ez_4) Ez_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ez_6 Ez_7) Ez_8)))
                           `(+ (+ (+ Bx_0 Bx_1) Bx_2) (* eta (+ (+ Bx_3 Bx_4) Bx_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Bx_6 Bx_7) Bx_8)))
                           `(+ (+ (+ By_0 By_1) By_2) (* eta (+ (+ By_3 By_4) By_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ By_6 By_7) By_8)))
                           `(+ (+ (+ Bz_0 Bz_1) Bz_2) (* eta (+ (+ Bz_3 Bz_4) Bz_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Bz_6 Bz_7) Bz_8)))
                           `(+ (+ (+ phi_0 phi_1) phi_2) (* eta (+ (+ phi_3 phi_4) phi_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ phi_6 phi_7) phi_8)))
                           `(+ (+ (+ psi_0 psi_1) psi_2) (* eta (+ (+ psi_3 psi_4) psi_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ psi_6 psi_7) psi_8))))
                          (list
                           `(+ (+ (+ Ex_0 Ex_3) Ex_6) (* xi (+ (+ Ex_1 Ex_4) Ex_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ex_2 Ex_5) Ex_8)))
                           `(+ (+ (+ Ey_0 Ey_3) Ey_6) (* xi (+ (+ Ey_1 Ey_4) Ey_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ey_2 Ey_5) Ey_8)))
                           `(+ (+ (+ Ez_0 Ez_3) Ez_6) (* xi (+ (+ Ez_1 Ez_4) Ez_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ez_2 Ez_5) Ez_8)))
                           `(+ (+ (+ Bx_0 Bx_3) Bx_6) (* xi (+ (+ Bx_1 Bx_4) Bx_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Bx_2 Bx_5) Bx_8)))
                           `(+ (+ (+ By_0 By_3) By_6) (* xi (+ (+ By_1 By_4) By_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ By_2 By_5) By_8)))
                           `(+ (+ (+ Bz_0 Bz_3) Bz_6) (* xi (+ (+ Bz_1 Bz_4) Bz_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Bz_2 Bz_5) Bz_8)))
                           `(+ (+ (+ phi_0 phi_3) phi_6) (* xi (+ (+ phi_1 phi_4) phi_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ phi_2 phi_5) phi_8)))
                           `(+ (+ (+ psi_0 psi_3) psi_6) (* xi (+ (+ psi_1 psi_4) psi_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ psi_2 psi_5) psi_8)))))
   'volume-integrals
   (list
    (list
     (list `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
     (list
      `(* 4.0 (* (* c c) (* chi phi_0)))
      `(* 4.0 (* (* c c) Bz_0))
      `(* 4.0 (- (* (* c c) By_0)))
      `(* 4.0 (* gamma psi_0))
      `(* 4.0 (- Ez_0))
      `(* 4.0 Ey_0)
      `(* 4.0 (* chi Ex_0))
      `(* 4.0 (* (* c c) (* gamma Bx_0))))
     (list
      `(* 4.0 (* (* c c) (* chi phi_1)))
      `(* 4.0 (* (* c c) Bz_1))
      `(* 4.0 (- (* (* c c) By_1)))
      `(* 4.0 (* gamma psi_1))
      `(* 4.0 (- Ez_1))
      `(* 4.0 Ey_1)
      `(* 4.0 (* chi Ex_1))
      `(* 4.0 (* (* c c) (* gamma Bx_1))))
     (list `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
     (list
      `(* (/ 4.0 3.0) (* (* c c) (* chi phi_3)))
      `(* (/ 4.0 3.0) (* (* c c) Bz_3))
      `(* (/ 4.0 3.0) (- (* (* c c) By_3)))
      `(* (/ 4.0 3.0) (* gamma psi_3))
      `(* (/ 4.0 3.0) (- Ez_3))
      `(* (/ 4.0 3.0) Ey_3)
      `(* (/ 4.0 3.0) (* chi Ex_3))
      `(* (/ 4.0 3.0) (* (* c c) (* gamma Bx_3))))
     (list
      `(* (/ 4.0 3.0) (* (* c c) (* chi phi_4)))
      `(* (/ 4.0 3.0) (* (* c c) Bz_4))
      `(* (/ 4.0 3.0) (- (* (* c c) By_4)))
      `(* (/ 4.0 3.0) (* gamma psi_4))
      `(* (/ 4.0 3.0) (- Ez_4))
      `(* (/ 4.0 3.0) Ey_4)
      `(* (/ 4.0 3.0) (* chi Ex_4))
      `(* (/ 4.0 3.0) (* (* c c) (* gamma Bx_4))))
     (list `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
     (list
      `(* (/ 4.0 5.0) (* (* c c) (* chi phi_6)))
      `(* (/ 4.0 5.0) (* (* c c) Bz_6))
      `(* (/ 4.0 5.0) (- (* (* c c) By_6)))
      `(* (/ 4.0 5.0) (* gamma psi_6))
      `(* (/ 4.0 5.0) (- Ez_6))
      `(* (/ 4.0 5.0) Ey_6)
      `(* (/ 4.0 5.0) (* chi Ex_6))
      `(* (/ 4.0 5.0) (* (* c c) (* gamma Bx_6))))
     (list
      `(* (/ 4.0 5.0) (* (* c c) (* chi phi_7)))
      `(* (/ 4.0 5.0) (* (* c c) Bz_7))
      `(* (/ 4.0 5.0) (- (* (* c c) By_7)))
      `(* (/ 4.0 5.0) (* gamma psi_7))
      `(* (/ 4.0 5.0) (- Ez_7))
      `(* (/ 4.0 5.0) Ey_7)
      `(* (/ 4.0 5.0) (* chi Ex_7))
      `(* (/ 4.0 5.0) (* (* c c) (* gamma Bx_7)))))
    (list
     (list `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
     (list `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
     (list `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
     (list
      `(* 4.0 (- (* (* c c) Bz_0)))
      `(* 4.0 (* (* c c) (* chi phi_0)))
      `(* 4.0 (* (* c c) Bx_0))
      `(* 4.0 Ez_0)
      `(* 4.0 (* gamma psi_0))
      `(* 4.0 (- Ex_0))
      `(* 4.0 (* chi Ey_0))
      `(* 4.0 (* (* c c) (* gamma By_0))))
     (list
      `(* (/ 4.0 3.0) (- (* (* c c) Bz_1)))
      `(* (/ 4.0 3.0) (* (* c c) (* chi phi_1)))
      `(* (/ 4.0 3.0) (* (* c c) Bx_1))
      `(* (/ 4.0 3.0) Ez_1)
      `(* (/ 4.0 3.0) (* gamma psi_1))
      `(* (/ 4.0 3.0) (- Ex_1))
      `(* (/ 4.0 3.0) (* chi Ey_1))
      `(* (/ 4.0 3.0) (* (* c c) (* gamma By_1))))
     (list
      `(* (/ 4.0 5.0) (- (* (* c c) Bz_2)))
      `(* (/ 4.0 5.0) (* (* c c) (* chi phi_2)))
      `(* (/ 4.0 5.0) (* (* c c) Bx_2))
      `(* (/ 4.0 5.0) Ez_2)
      `(* (/ 4.0 5.0) (* gamma psi_2))
      `(* (/ 4.0 5.0) (- Ex_2))
      `(* (/ 4.0 5.0) (* chi Ey_2))
      `(* (/ 4.0 5.0) (* (* c c) (* gamma By_2))))
     (list
      `(* 4.0 (- (* (* c c) Bz_3)))
      `(* 4.0 (* (* c c) (* chi phi_3)))
      `(* 4.0 (* (* c c) Bx_3))
      `(* 4.0 Ez_3)
      `(* 4.0 (* gamma psi_3))
      `(* 4.0 (- Ex_3))
      `(* 4.0 (* chi Ey_3))
      `(* 4.0 (* (* c c) (* gamma By_3))))
     (list
      `(* (/ 4.0 3.0) (- (* (* c c) Bz_4)))
      `(* (/ 4.0 3.0) (* (* c c) (* chi phi_4)))
      `(* (/ 4.0 3.0) (* (* c c) Bx_4))
      `(* (/ 4.0 3.0) Ez_4)
      `(* (/ 4.0 3.0) (* gamma psi_4))
      `(* (/ 4.0 3.0) (- Ex_4))
      `(* (/ 4.0 3.0) (* chi Ey_4))
      `(* (/ 4.0 3.0) (* (* c c) (* gamma By_4))))
     (list
      `(* (/ 4.0 5.0) (- (* (* c c) Bz_5)))
      `(* (/ 4.0 5.0) (* (* c c) (* chi phi_5)))
      `(* (/ 4.0 5.0) (* (* c c) Bx_5))
      `(* (/ 4.0 5.0) Ez_5)
      `(* (/ 4.0 5.0) (* gamma psi_5))
      `(* (/ 4.0 5.0) (- Ex_5))
      `(* (/ 4.0 5.0) (* chi Ey_5))
      `(* (/ 4.0 5.0) (* (* c c) (* gamma By_5))))))
   )
  )

(define ssp-rk3-2d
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
                            