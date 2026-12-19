
#lang racket

(define hyperbolic-maxwell-3d
  (hash
   'name "hyperbolic-maxwell-3d"
   'coordinates (list `x `y `z)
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
                  `(* (* c c) (* gamma By)))
            (list `(* (* c c) By)
                  `(- (* (* c c) Bx))
                  `(* (* c c) (* chi phi))
                  `(- Ey)
                  `Ex
                  `(* gamma psi)
                  `(* chi Ez)
                  `(* (* c c) (* gamma Bz))))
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
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-3d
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
           (let ([flux_Ex_L `(* (* c c) By_L)]
                 [flux_Ex_R `(* (* c c) By_R)]
                 [flux_Ey_L `(- (* (* c c) Bx_L))]
                 [flux_Ey_R `(- (* (* c c) Bx_R))]
                 [flux_Ez_L `(* (* c c) (* chi phi_L))]
                 [flux_Ez_R `(* (* c c) (* chi phi_R))]
                 [flux_Bx_L `(- Ey_L)]
                 [flux_Bx_R `(- Ey_R)]
                 [flux_By_L `Ex_L]
                 [flux_By_R `Ex_R]
                 [flux_Bz_L `(* gamma psi_L)]
                 [flux_Bz_R `(* gamma psi_R)]
                 [flux_phi_L `(* chi Ez_L)]
                 [flux_phi_R `(* chi Ez_R)]
                 [flux_psi_L `(* (* c c) (* gamma Bz_L))]
                 [flux_psi_R `(* (* c c) (* gamma Bz_R))]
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
              (list sl sr))
            (let ([sl `(- (abs c))]
                  [sr `(abs c)])
              (list sl sr)))
   )
  )

(define minmod-3d
  (hash
   'name "minmod"
   'order 2
   'left-reconstruction (list
                         (let ([minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                           (list `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- phi (* 0.5 ,minmod_phi))
                                 `(- psi (* 0.5 ,minmod_psi))))
                         (let ([minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                           (list `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- phi (* 0.5 ,minmod_phi))
                                 `(- psi (* 0.5 ,minmod_psi))))
                         (let ([minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                               [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                               [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                           (list `(- Ex (* 0.5 ,minmod_Ex))
                                 `(- Ey (* 0.5 ,minmod_Ey))
                                 `(- Ez (* 0.5 ,minmod_Ez))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- phi (* 0.5 ,minmod_phi))
                                 `(- psi (* 0.5 ,minmod_psi)))))
   'right-reconstruction (list
                          (let ([minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                            (list `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ phi (* 0.5 ,minmod_phi))
                                  `(+ psi (* 0.5 ,minmod_psi))))
                          (let ([minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                            (list `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ phi (* 0.5 ,minmod_phi))
                                  `(+ psi (* 0.5 ,minmod_psi))))
                          (let ([minmod_Ex `(+ (max 0.0 (min (- Ex Ex_L) (- Ex_R Ex))) (min 0.0 (max (- Ex Ex_L) (- Ex_R Ex))))]
                                [minmod_Ey `(+ (max 0.0 (min (- Ey Ey_L) (- Ey_R Ey))) (min 0.0 (max (- Ey Ey_L) (- Ey_R Ey))))]
                                [minmod_Ez `(+ (max 0.0 (min (- Ez Ez_L) (- Ez_R Ez))) (min 0.0 (max (- Ez Ez_L) (- Ez_R Ez))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                            (list `(+ Ex (* 0.5 ,minmod_Ex))
                                  `(+ Ey (* 0.5 ,minmod_Ey))
                                  `(+ Ez (* 0.5 ,minmod_Ez))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ phi (* 0.5 ,minmod_phi))
                                  `(+ psi (* 0.5 ,minmod_psi)))))
   )
  )

(define ssp-rk3-3d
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
                            