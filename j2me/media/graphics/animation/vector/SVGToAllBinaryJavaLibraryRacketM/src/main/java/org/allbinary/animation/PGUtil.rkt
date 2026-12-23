#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["./FixedPoint.rkt" (FixedPoint.jm_getInstance_0)])
(provide (all-defined-out))

(define PGUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.PGUtil")
    (define/public (jm_flattenCubicBezier_12 _x0 _y0 _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints)
    (let ([_fixedPoint JR.null][_steps JR.null][_t JR.null][_mt JR.null][_mt3 JR.null][_mt2t3 JR.null][_mtt23 JR.null][_t3 JR.null][_x JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
        (set! _fixedPoint (FixedPoint.jm_getInstance_0))
        (set! _steps 10)
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (<= _i _steps)
                (let/ec jcontinue
            (set! _t (JR.send _fixedPoint jm_div_2 (JR.send _fixedPoint jm_toFixed_1 (JR.toDouble _i)) (JR.send _fixedPoint jm_toFixed_1 _steps)))
            (set! _mt (JR.i32 (- (JR.get-field f_ONE _fixedPoint) _t)))
            (set! _mt3 (JR.send _fixedPoint jm_mul_2 (JR.send _fixedPoint jm_mul_2 _mt _mt) _mt))
            (set! _mt2t3 (JR.i32 (* 3 (JR.send _fixedPoint jm_mul_2 (JR.send _fixedPoint jm_mul_2 _mt _mt) _t))))
            (set! _mtt23 (JR.i32 (* 3 (JR.send _fixedPoint jm_mul_2 (JR.send _fixedPoint jm_mul_2 _mt _t) _t))))
            (set! _t3 (JR.send _fixedPoint jm_mul_2 (JR.send _fixedPoint jm_mul_2 _t _t) _t))
            (set! _x (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (JR.send _fixedPoint jm_mul_2 _mt3 _x0) (JR.send _fixedPoint jm_mul_2 _mt2t3 _x1))) (JR.send _fixedPoint jm_mul_2 _mtt23 _x2))) (JR.send _fixedPoint jm_mul_2 _t3 _x3))))
            (set! _y (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (JR.send _fixedPoint jm_mul_2 _mt3 _y0) (JR.send _fixedPoint jm_mul_2 _mt2t3 _y1))) (JR.send _fixedPoint jm_mul_2 _mtt23 _y2))) (JR.send _fixedPoint jm_mul_2 _t3 _y3))))
            (when (< (vector-ref _count 0) _maxPoints)
                (begin
                (vector-set! _outX (vector-ref _count 0) _x)
                (vector-set! _outY (vector-ref _count 0) _y)
                (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))
(define (PGUtil.jclassValue) PGUtil%)
(JR.registerType "PGUtil" PGUtil%)

(define PGUtil.jcell_instance 'jnone)
(define (PGUtil.jstatic_instance)
  (when (eq? PGUtil.jcell_instance 'jnone) (set! PGUtil.jcell_instance (PGUtil.jnew_0)))
  PGUtil.jcell_instance)
(define (PGUtil.jsetstatic_instance value) (set! PGUtil.jcell_instance value))

(define (PGUtil.jinit_0 this)
  (void))
(define (PGUtil.jnew_0)
  (define this (new PGUtil% [jclass "PGUtil"]))
  (PGUtil.jinit_0 this)
  this)

(define (PGUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PGUtil.jstatic_instance)))))



