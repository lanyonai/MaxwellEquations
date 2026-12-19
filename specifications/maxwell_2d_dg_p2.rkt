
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
                          `(+ (+ (- Bz_0 Bz_1) Bz_2) (* eta (+ (- Bz_3 Bz_4) Bz_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- Bz_6 Bz_7) Bz_8))))
                         (list
                          `(+ (+ (- Ex_0 Ex_3) Ex_6) (* xi (+ (- Ex_1 Ex_4) Ex_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ex_2 Ex_5) Ex_8)))
                          `(+ (+ (- Ey_0 Ey_3) Ey_6) (* xi (+ (- Ey_1 Ey_4) Ey_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ey_2 Ey_5) Ey_8)))
                          `(+ (+ (- Ez_0 Ez_3) Ez_6) (* xi (+ (- Ez_1 Ez_4) Ez_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Ez_2 Ez_5) Ez_8)))
                          `(+ (+ (- Bx_0 Bx_3) Bx_6) (* xi (+ (- Bx_1 Bx_4) Bx_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Bx_2 Bx_5) Bx_8)))
                          `(+ (+ (- By_0 By_3) By_6) (* xi (+ (- By_1 By_4) By_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- By_2 By_5) By_8)))
                          `(+ (+ (- Bz_0 Bz_3) Bz_6) (* xi (+ (- Bz_1 Bz_4) Bz_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- Bz_2 Bz_5) Bz_8)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ (+ Ex_0 Ex_1) Ex_2) (* eta (+ (+ Ex_3 Ex_4) Ex_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ex_6 Ex_7) Ex_8)))
                           `(+ (+ (+ Ey_0 Ey_1) Ey_2) (* eta (+ (+ Ey_3 Ey_4) Ey_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ey_6 Ey_7) Ey_8)))
                           `(+ (+ (+ Ez_0 Ez_1) Ez_2) (* eta (+ (+ Ez_3 Ez_4) Ez_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Ez_6 Ez_7) Ez_8)))
                           `(+ (+ (+ Bx_0 Bx_1) Bx_2) (* eta (+ (+ Bx_3 Bx_4) Bx_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Bx_6 Bx_7) Bx_8)))
                           `(+ (+ (+ By_0 By_1) By_2) (* eta (+ (+ By_3 By_4) By_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ By_6 By_7) By_8)))
                           `(+ (+ (+ Bz_0 Bz_1) Bz_2) (* eta (+ (+ Bz_3 Bz_4) Bz_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ Bz_6 Bz_7) Bz_8))))
                          (list
                           `(+ (+ (+ Ex_0 Ex_3) Ex_6) (* xi (+ (+ Ex_1 Ex_4) Ex_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ex_2 Ex_5) Ex_8)))
                           `(+ (+ (+ Ey_0 Ey_3) Ey_6) (* xi (+ (+ Ey_1 Ey_4) Ey_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ey_2 Ey_5) Ey_8)))
                           `(+ (+ (+ Ez_0 Ez_3) Ez_6) (* xi (+ (+ Ez_1 Ez_4) Ez_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Ez_2 Ez_5) Ez_8)))
                           `(+ (+ (+ Bx_0 Bx_3) Bx_6) (* xi (+ (+ Bx_1 Bx_4) Bx_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Bx_2 Bx_5) Bx_8)))
                           `(+ (+ (+ By_0 By_3) By_6) (* xi (+ (+ By_1 By_4) By_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ By_2 By_5) By_8)))
                           `(+ (+ (+ Bz_0 Bz_3) Bz_6) (* xi (+ (+ Bz_1 Bz_4) Bz_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ Bz_2 Bz_5) Bz_8)))))
   'volume-integrals
   (let* ([a `(sqrt (/ 3.0 5.0))]
          [quadrature-weights
           (list
            `(/ 5.0 9.0)
            `(/ 8.0 9.0)
            `(/ 5.0 9.0))]
          [basis-values
           (list
            (list 1.0 `(- ,a) 0.4)
            (list 1.0 0.0 -0.5)
            (list 1.0 `,a 0.4))]
          [basis-derivatives
           (list
            (list 0.0 1.0 `(- (* 3.0 ,a)))
            (list 0.0 1.0 0.0)
            (list 0.0 1.0 `(* 3.0 ,a)))]
          [state-names (list 'Ex 'Ey 'Ez 'Bx 'By 'Bz)]
          [zero-expression?
           (lambda (expression)
             (and (number? expression)
                  (zero? expression)))]
          [one-expression?
           (lambda (expression)
             (and (number? expression)
                  (= expression 1.0)))]
          [make-sum
           (lambda (terms)
             (let ([nonzero-terms
                    (filter
                     (lambda (term)
                       (not (zero-expression? term)))
                     terms)])
               (cond
                [(null? nonzero-terms) 0.0]
                [(null? (cdr nonzero-terms)) (car nonzero-terms)]
                [else (cons '+ nonzero-terms)])))]
          [make-product
           (lambda (factors)
             (if (ormap zero-expression? factors)
                 0.0
                 (let ([nonunit-factors
                        (filter
                         (lambda (factor)
                           (not (one-expression? factor)))
                         factors)])
                   (cond
                    [(null? nonunit-factors) 1.0]
                    [(null? (cdr nonunit-factors))
                     (car nonunit-factors)]
                    [else
                     (cons '* nonunit-factors)]))))]
          [make-negative
           (lambda (expression)
             (if (zero-expression? expression)
                 0.0
                 (list '- expression)))]
          [coefficient-symbol
           (lambda (state-name xi-mode eta-mode)
             (string->symbol
              (format "~a_~a"
                      state-name
                      (+ xi-mode (* 3 eta-mode)))))]
          [state-at-quadrature-point
           (lambda (state-name xi-point eta-point)
             (make-sum
              (for*/list ([eta-mode (in-range 3)]
                          [xi-mode (in-range 3)])
                (make-product
                 (list
                  (coefficient-symbol
                   state-name
                   xi-mode
                   eta-mode)
                  (list-ref
                   (list-ref basis-values xi-point)
                   xi-mode)
                  (list-ref
                   (list-ref basis-values eta-point)
                   eta-mode))))))]
          [state-vector-at-quadrature-point
           (lambda (xi-point eta-point)
             (map
              (lambda (state-name)
                (state-at-quadrature-point
                 state-name
                 xi-point
                 eta-point))
              state-names))]
          [flux-vector
           (lambda (direction state-vector)
             (let ([Ex-value (list-ref state-vector 0)]
                   [Ey-value (list-ref state-vector 1)]
                   [Ez-value (list-ref state-vector 2)]
                   [Bx-value (list-ref state-vector 3)]
                   [By-value (list-ref state-vector 4)]
                   [Bz-value (list-ref state-vector 5)]
                   [c-squared `(* c c)])
               (if (eq? direction 'x)
                   (list
                    0.0
                    (make-product
                     (list c-squared Bz-value))
                    (make-negative
                     (make-product
                      (list c-squared By-value)))
                    0.0
                    (make-negative Ez-value)
                    Ey-value)
                   (list
                    (make-negative
                     (make-product
                      (list c-squared Bz-value)))
                    0.0
                    (make-product
                     (list c-squared Bx-value))
                    Ez-value
                    0.0
                    (make-negative Ex-value)))))]
          [flux-at-quadrature-point
           (lambda (direction xi-point eta-point)
             (flux-vector
              direction
              (state-vector-at-quadrature-point
               xi-point
               eta-point)))]
          [test-function-derivative
           (lambda (direction
                    xi-mode
                    eta-mode
                    xi-point
                    eta-point)
             (if (eq? direction 'x)
                 (make-product
                  (list
                   (list-ref
                    (list-ref basis-derivatives xi-point)
                    xi-mode)
                   (list-ref
                    (list-ref basis-values eta-point)
                    eta-mode)))
                 (make-product
                  (list
                   (list-ref
                    (list-ref basis-values xi-point)
                    xi-mode)
                   (list-ref
                    (list-ref basis-derivatives eta-point)
                    eta-mode)))))]
          [volume-integral-component
           (lambda (direction xi-mode eta-mode component)
             (make-sum
              (for*/list ([eta-point (in-range 3)]
                          [xi-point (in-range 3)])
                (make-product
                 (list
                  (list-ref quadrature-weights xi-point)
                  (list-ref quadrature-weights eta-point)
                  (test-function-derivative
                   direction
                   xi-mode
                   eta-mode
                   xi-point
                   eta-point)
                  (list-ref
                   (flux-at-quadrature-point
                    direction
                    xi-point
                    eta-point)
                   component))))))]
          [volume-integral-mode
           (lambda (direction xi-mode eta-mode)
             (for/list ([component (in-range 6)])
               (volume-integral-component
                direction
                xi-mode
                eta-mode
                component)))]
          [volume-integral-direction
           (lambda (direction)
             (for*/list ([eta-mode (in-range 3)]
                         [xi-mode (in-range 3)])
               (volume-integral-mode
                direction
                xi-mode
                eta-mode)))])
     (list
      (volume-integral-direction 'x)
      (volume-integral-direction 'y)))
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
                            