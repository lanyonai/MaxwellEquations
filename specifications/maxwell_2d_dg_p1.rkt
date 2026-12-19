
#lang racket

(define maxwell-2d
  (hash
   'name "maxwell-2d"
   'coordinates (list `x `y)
   'state (list `Ex `Ey `Ez `Bx `By `Bz)
   'state-assumptions (list)
   'parameters (list `c)
   'parameters-assumptions (list `(> c 0.0))
   'fluxes (list
            (list 0.0
                  `(* (* c c) Bz)
                  `(- (* (* c c) By))
                  0.0
                  `(- Ez)
                  `Ey)
            (list `(- (* (* c c) Bz))
                  0.0
                  `(* (* c c) Bx)
                  `Ez
                  0.0
                  `(- Ex)))
   'wavespeeds (list
                (list `(- c)
                      `(- c)
                      `c
                      `c
                      0.0
                      0.0)
                (list `(- c)
                      `(- c)
                      `c
                      `c
                      0.0
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-2d
  (hash
   'name "hll"
   'waves (list
           (let ([flux_Ex_L 0.0]
                 [flux_Ex_R 0.0]
                 [flux_Ey_L `(* (* c c) Bz_L)]
                 [flux_Ey_R `(* (* c c) Bz_R)]
                 [flux_Ez_L `(- (* (* c c) By_L))]
                 [flux_Ez_R `(- (* (* c c) By_R))]
                 [flux_Bx_L 0.0]
                 [flux_Bx_R 0.0]
                 [flux_By_L `(- Ez_L)]
                 [flux_By_R `(- Ez_R)]
                 [flux_Bz_L `Ey_L]
                 [flux_Bz_R `Ey_R]
                 [sl `(- (abs c))]
                 [sr `(abs c)])
             (list
              (list `(+ (* 0.5 (- Ex_R Ex_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ex_R Ex_L))) (- ,flux_Ex_R ,flux_Ex_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Ey_R Ey_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ey_R Ey_L))) (- ,flux_Ey_R ,flux_Ey_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Ez_R Ez_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ez_R Ez_L))) (- ,flux_Ez_R ,flux_Ez_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl))))
              (list `(- (* 0.5 (- Ex_R Ex_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ex_R Ex_L))) (- ,flux_Ex_R ,flux_Ex_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Ey_R Ey_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ey_R Ey_L))) (- ,flux_Ey_R ,flux_Ey_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Ez_R Ez_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ez_R Ez_L))) (- ,flux_Ez_R ,flux_Ez_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl))))
              )
             )
           (let ([flux_Ex_L `(- (* (* c c) Bz_L))]
                 [flux_Ex_R `(- (* (* c c) Bz_R))]
                 [flux_Ey_L 0.0]
                 [flux_Ey_R 0.0]
                 [flux_Ez_L `(* (* c c) Bx_L)]
                 [flux_Ez_R `(* (* c c) Bx_R)]
                 [flux_Bx_L `Ez_L]
                 [flux_Bx_R `Ez_R]
                 [flux_By_L 0.0]
                 [flux_By_R 0.0]
                 [flux_Bz_L `(- Ex_L)]
                 [flux_Bz_R `(- Ex_R)]
                 [sl `(- (abs c))]
                 [sr `(abs c)])
             (list
              (list `(+ (* 0.5 (- Ex_R Ex_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ex_R Ex_L))) (- ,flux_Ex_R ,flux_Ex_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Ey_R Ey_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ey_R Ey_L))) (- ,flux_Ey_R ,flux_Ey_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Ez_R Ez_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ez_R Ez_L))) (- ,flux_Ez_R ,flux_Ez_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                    `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl))))
              (list `(- (* 0.5 (- Ex_R Ex_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ex_R Ex_L))) (- ,flux_Ex_R ,flux_Ex_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Ey_R Ey_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ey_R Ey_L))) (- ,flux_Ey_R ,flux_Ey_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Ez_R Ez_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Ez_R Ez_L))) (- ,flux_Ez_R ,flux_Ez_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                    `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl))))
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

(define p1-modal-dg-2d
  (hash
   'name "p1-modal-dg"
   'order 2
   'basis (list
           (list
            1.0
            `xi)
           (list
            1.0
            `eta))
   'left-reconstruction (list
                         (list
                          `(+ (- Ex_0 Ex_1) (* eta (- Ex_2 Ex_3)))
                          `(+ (- Ey_0 Ey_1) (* eta (- Ey_2 Ey_3)))
                          `(+ (- Ez_0 Ez_1) (* eta (- Ez_2 Ez_3)))
                          `(+ (- Bx_0 Bx_1) (* eta (- Bx_2 Bx_3)))
                          `(+ (- By_0 By_1) (* eta (- By_2 By_3)))
                          `(+ (- Bz_0 Bz_1) (* eta (- Bz_2 Bz_3))))
                         (list
                          `(+ (- Ex_0 Ex_2) (* xi (- Ex_1 Ex_3)))
                          `(+ (- Ey_0 Ey_2) (* xi (- Ey_1 Ey_3)))
                          `(+ (- Ez_0 Ez_2) (* xi (- Ez_1 Ez_3)))
                          `(+ (- Bx_0 Bx_2) (* xi (- Bx_1 Bx_3)))
                          `(+ (- By_0 By_2) (* xi (- By_1 By_3)))
                          `(+ (- Bz_0 Bz_2) (* xi (- Bz_1 Bz_3)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ Ex_0 Ex_1) (* eta (+ Ex_2 Ex_3)))
                           `(+ (+ Ey_0 Ey_1) (* eta (+ Ey_2 Ey_3)))
                           `(+ (+ Ez_0 Ez_1) (* eta (+ Ez_2 Ez_3)))
                           `(+ (+ Bx_0 Bx_1) (* eta (+ Bx_2 Bx_3)))
                           `(+ (+ By_0 By_1) (* eta (+ By_2 By_3)))
                           `(+ (+ Bz_0 Bz_1) (* eta (+ Bz_2 Bz_3))))
                          (list
                           `(+ (+ Ex_0 Ex_2) (* xi (+ Ex_1 Ex_3)))
                           `(+ (+ Ey_0 Ey_2) (* xi (+ Ey_1 Ey_3)))
                           `(+ (+ Ez_0 Ez_2) (* xi (+ Ez_1 Ez_3)))
                           `(+ (+ Bx_0 Bx_2) (* xi (+ Bx_1 Bx_3)))
                           `(+ (+ By_0 By_2) (* xi (+ By_1 By_3)))
                           `(+ (+ Bz_0 Bz_2) (* xi (+ Bz_1 Bz_3)))))
   'volume-integrals (let ([Ex_minus_minus `(+ (- (- Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 3.0) Ex_3))]
                           [Ey_minus_minus `(+ (- (- Ey_0 (* (/ 1.0 (sqrt 3.0)) Ey_1)) (* (/ 1.0 (sqrt 3.0)) Ey_2)) (* (/ 1.0 3.0) Ey_3))]
                           [Ez_minus_minus `(+ (- (- Ez_0 (* (/ 1.0 (sqrt 3.0)) Ez_1)) (* (/ 1.0 (sqrt 3.0)) Ez_2)) (* (/ 1.0 3.0) Ez_3))]
                           [Bx_minus_minus `(+ (- (- Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 3.0) Bx_3))]
                           [By_minus_minus `(+ (- (- By_0 (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 3.0) By_3))]
                           [Bz_minus_minus `(+ (- (- Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 3.0) Bz_3))]
                           [Ex_plus_minus `(- (+ (- Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 3.0) Ex_3))]
                           [Ey_plus_minus `(- (+ (- Ey_0 (* (/ 1.0 (sqrt 3.0)) Ey_2)) (* (/ 1.0 (sqrt 3.0)) Ey_1)) (* (/ 1.0 3.0) Ey_3))]
                           [Ez_plus_minus `(- (+ (- Ez_0 (* (/ 1.0 (sqrt 3.0)) Ez_2)) (* (/ 1.0 (sqrt 3.0)) Ez_1)) (* (/ 1.0 3.0) Ez_3))]
                           [Bx_plus_minus `(- (+ (- Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 3.0) Bx_3))]
                           [By_plus_minus `(- (+ (- By_0 (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 3.0) By_3))]
                           [Bz_plus_minus `(- (+ (- Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 3.0) Bz_3))]
                           [Ex_minus_plus `(- (+ (- Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 3.0) Ex_3))]
                           [Ey_minus_plus `(- (+ (- Ey_0 (* (/ 1.0 (sqrt 3.0)) Ey_1)) (* (/ 1.0 (sqrt 3.0)) Ey_2)) (* (/ 1.0 3.0) Ey_3))]
                           [Ez_minus_plus `(- (+ (- Ez_0 (* (/ 1.0 (sqrt 3.0)) Ez_1)) (* (/ 1.0 (sqrt 3.0)) Ez_2)) (* (/ 1.0 3.0) Ez_3))]
                           [Bx_minus_plus `(- (+ (- Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 3.0) Bx_3))]
                           [By_minus_plus `(- (+ (- By_0 (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 3.0) By_3))]
                           [Bz_minus_plus `(- (+ (- Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 3.0) Bz_3))]
                           [Ex_plus_plus `(+ (+ (+ Ex_0 (* (/ 1.0 (sqrt 3.0)) Ex_1)) (* (/ 1.0 (sqrt 3.0)) Ex_2)) (* (/ 1.0 3.0) Ex_3))]
                           [Ey_plus_plus `(+ (+ (+ Ey_0 (* (/ 1.0 (sqrt 3.0)) Ey_1)) (* (/ 1.0 (sqrt 3.0)) Ey_2)) (* (/ 1.0 3.0) Ey_3))]
                           [Ez_plus_plus `(+ (+ (+ Ez_0 (* (/ 1.0 (sqrt 3.0)) Ez_1)) (* (/ 1.0 (sqrt 3.0)) Ez_2)) (* (/ 1.0 3.0) Ez_3))]
                           [Bx_plus_plus `(+ (+ (+ Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 3.0) Bx_3))]
                           [By_plus_plus `(+ (+ (+ By_0 (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 3.0) By_3))]
                           [Bz_plus_plus `(+ (+ (+ Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 3.0) Bz_3))])
                       (let ([flux_x_Ex_minus_minus `0.0]
                             [flux_x_Ey_minus_minus `(* (* c c) ,Bz_minus_minus)]
                             [flux_x_Ez_minus_minus `(- (* (* c c) ,By_minus_minus))]
                             [flux_x_Bx_minus_minus `0.0]
                             [flux_x_By_minus_minus `(- ,Ez_minus_minus)]
                             [flux_x_Bz_minus_minus `,Ey_minus_minus]
                             [flux_x_Ex_plus_minus `0.0]
                             [flux_x_Ey_plus_minus `(* (* c c) ,Bz_plus_minus)]
                             [flux_x_Ez_plus_minus `(- (* (* c c) ,By_plus_minus))]
                             [flux_x_Bx_plus_minus `0.0]
                             [flux_x_By_plus_minus `(- ,Ez_plus_minus)]
                             [flux_x_Bz_plus_minus `,Ey_plus_minus]
                             [flux_x_Ex_minus_plus `0.0]
                             [flux_x_Ey_minus_plus `(* (* c c) ,Bz_minus_plus)]
                             [flux_x_Ez_minus_plus `(- (* (* c c) ,By_minus_plus))]
                             [flux_x_Bx_minus_plus `0.0]
                             [flux_x_By_minus_plus `(- ,Ez_minus_plus)]
                             [flux_x_Bz_minus_plus `,Ey_minus_plus]
                             [flux_x_Ex_plus_plus `0.0]
                             [flux_x_Ey_plus_plus `(* (* c c) ,Bz_plus_plus)]
                             [flux_x_Ez_plus_plus `(- (* (* c c) ,By_plus_plus))]
                             [flux_x_Bx_plus_plus `0.0]
                             [flux_x_By_plus_plus `(- ,Ez_plus_plus)]
                             [flux_x_Bz_plus_plus `,Ey_plus_plus]
                             [flux_y_Ex_minus_minus `(- (* (* c c) ,Bz_minus_minus))]
                             [flux_y_Ey_minus_minus `0.0]
                             [flux_y_Ez_minus_minus `(* (* c c) ,Bx_minus_minus)]
                             [flux_y_Bx_minus_minus `,Ez_minus_minus]
                             [flux_y_By_minus_minus `0.0]
                             [flux_y_Bz_minus_minus `(- ,Ex_minus_minus)]
                             [flux_y_Ex_plus_minus `(- (* (* c c) ,Bz_plus_minus))]
                             [flux_y_Ey_plus_minus `0.0]
                             [flux_y_Ez_plus_minus `(* (* c c) ,Bx_plus_minus)]
                             [flux_y_Bx_plus_minus `,Ez_plus_minus]
                             [flux_y_By_plus_minus `0.0]
                             [flux_y_Bz_plus_minus `(- ,Ex_plus_minus)]
                             [flux_y_Ex_minus_plus `(- (* (* c c) ,Bz_minus_plus))]
                             [flux_y_Ey_minus_plus `0.0]
                             [flux_y_Ez_minus_plus `(* (* c c) ,Bx_minus_plus)]
                             [flux_y_Bx_minus_plus `,Ez_minus_plus]
                             [flux_y_By_minus_plus `0.0]
                             [flux_y_Bz_minus_plus `(- ,Ex_minus_plus)]
                             [flux_y_Ex_plus_plus `(- (* (* c c) ,Bz_plus_plus))]
                             [flux_y_Ey_plus_plus `0.0]
                             [flux_y_Ez_plus_plus `(* (* c c) ,Bx_plus_plus)]
                             [flux_y_Bx_plus_plus `,Ez_plus_plus]
                             [flux_y_By_plus_plus `0.0]
                             [flux_y_Bz_plus_plus `(- ,Ex_plus_plus)])
                         (list
                          (list
                           (list
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (+ ,flux_x_Ex_minus_minus ,flux_x_Ex_plus_minus) ,flux_x_Ex_minus_plus) ,flux_x_Ex_plus_plus)
                            `(+ (+ (+ ,flux_x_Ey_minus_minus ,flux_x_Ey_plus_minus) ,flux_x_Ey_minus_plus) ,flux_x_Ey_plus_plus)
                            `(+ (+ (+ ,flux_x_Ez_minus_minus ,flux_x_Ez_plus_minus) ,flux_x_Ez_minus_plus) ,flux_x_Ez_plus_plus)
                            `(+ (+ (+ ,flux_x_Bx_minus_minus ,flux_x_Bx_plus_minus) ,flux_x_Bx_minus_plus) ,flux_x_Bx_plus_plus)
                            `(+ (+ (+ ,flux_x_By_minus_minus ,flux_x_By_plus_minus) ,flux_x_By_minus_plus) ,flux_x_By_plus_plus)
                            `(+ (+ (+ ,flux_x_Bz_minus_minus ,flux_x_Bz_plus_minus) ,flux_x_Bz_minus_plus) ,flux_x_Bz_plus_plus))
                           (list
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0)
                           (list
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_Ex_minus_plus ,flux_x_Ex_plus_plus) (+ ,flux_x_Ex_minus_minus ,flux_x_Ex_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_Ey_minus_plus ,flux_x_Ey_plus_plus) (+ ,flux_x_Ey_minus_minus ,flux_x_Ey_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_Ez_minus_plus ,flux_x_Ez_plus_plus) (+ ,flux_x_Ez_minus_minus ,flux_x_Ez_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_Bx_minus_plus ,flux_x_Bx_plus_plus) (+ ,flux_x_Bx_minus_minus ,flux_x_Bx_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_By_minus_plus ,flux_x_By_plus_plus) (+ ,flux_x_By_minus_minus ,flux_x_By_plus_minus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_Bz_minus_plus ,flux_x_Bz_plus_plus) (+ ,flux_x_Bz_minus_minus ,flux_x_Bz_plus_minus)))))
                          (list
                           (list
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0)
                           (list
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0
                            `0.0)
                           (list
                            `(+ (+ (+ ,flux_y_Ex_minus_minus ,flux_y_Ex_plus_minus) ,flux_y_Ex_minus_plus) ,flux_y_Ex_plus_plus)
                            `(+ (+ (+ ,flux_y_Ey_minus_minus ,flux_y_Ey_plus_minus) ,flux_y_Ey_minus_plus) ,flux_y_Ey_plus_plus)
                            `(+ (+ (+ ,flux_y_Ez_minus_minus ,flux_y_Ez_plus_minus) ,flux_y_Ez_minus_plus) ,flux_y_Ez_plus_plus)
                            `(+ (+ (+ ,flux_y_Bx_minus_minus ,flux_y_Bx_plus_minus) ,flux_y_Bx_minus_plus) ,flux_y_Bx_plus_plus)
                            `(+ (+ (+ ,flux_y_By_minus_minus ,flux_y_By_plus_minus) ,flux_y_By_minus_plus) ,flux_y_By_plus_plus)
                            `(+ (+ (+ ,flux_y_Bz_minus_minus ,flux_y_Bz_plus_minus) ,flux_y_Bz_minus_plus) ,flux_y_Bz_plus_plus))
                           (list
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_Ex_plus_minus ,flux_y_Ex_plus_plus) (+ ,flux_y_Ex_minus_minus ,flux_y_Ex_minus_plus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_Ey_plus_minus ,flux_y_Ey_plus_plus) (+ ,flux_y_Ey_minus_minus ,flux_y_Ey_minus_plus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_Ez_plus_minus ,flux_y_Ez_plus_plus) (+ ,flux_y_Ez_minus_minus ,flux_y_Ez_minus_plus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_Bx_plus_minus ,flux_y_Bx_plus_plus) (+ ,flux_y_Bx_minus_minus ,flux_y_Bx_minus_plus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_By_plus_minus ,flux_y_By_plus_plus) (+ ,flux_y_By_minus_minus ,flux_y_By_minus_plus)))
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_Bz_plus_minus ,flux_y_Bz_plus_plus) (+ ,flux_y_Bz_minus_minus ,flux_y_Bz_minus_plus))))))))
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
                   `(+ Bz0 (* dt Bz0_rhs)))
             (list `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs)))))
             )
            (list
             (list `(+ Ex0 (* dt Ex0_rhs))
                   `(+ Ey0 (* dt Ey0_rhs))
                   `(+ Ez0 (* dt Ez0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs)))
             (list `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                   `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                   `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                   `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ Ex0 (* dt Ex0_rhs))
                         `(+ Ey0 (* dt Ey0_rhs))
                         `(+ Ez0 (* dt Ez0_rhs))
                         `(+ Bx0 (* dt Bx0_rhs))
                         `(+ By0 (* dt By0_rhs))
                         `(+ Bz0 (* dt Bz0_rhs)))
                   (list `(+ (* 0.75 Ex0) (* 0.25 (+ Ex1 (* dt Ex1_rhs))))
                         `(+ (* 0.75 Ey0) (* 0.25 (+ Ey1 (* dt Ey1_rhs))))
                         `(+ (* 0.75 Ez0) (* 0.25 (+ Ez1 (* dt Ez1_rhs))))
                         `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                         `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                         `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) Ex0) (* (/ 2.0 3.0) (+ Ex2 (* dt Ex2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ey0) (* (/ 2.0 3.0) (+ Ey2 (* dt Ey2_rhs))))
                         `(+ (* (/ 1.0 3.0) Ez0) (* (/ 2.0 3.0) (+ Ez2 (* dt Ez2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                         `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs)))))
                   )
   )
  )
                            