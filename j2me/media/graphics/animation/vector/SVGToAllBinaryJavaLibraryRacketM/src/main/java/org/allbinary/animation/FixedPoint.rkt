#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define FixedPoint%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.FixedPoint")
    (field [f_ONE 0])
    (define/public (jm_toFixed_1 jp1)
      (cond
        [(and (real? jp1))
         ((lambda (_val)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (* _val 65536.0)))))) jp1)]
        [else
         ((lambda (_val)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.f32 (* _val (JR.f32 65536.0)))))))) jp1)]))
    (define/public (jm_mul_2 _a _b)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (arithmetic-shift (JR.i64 (* (JR.castIntegral 'LONG _a) _b)) (- (bitwise-and 16 63))))))))
    (define/public (jm_div_2 _a _b)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.ldiv (JR.i64 (arithmetic-shift (JR.castIntegral 'LONG _a) (bitwise-and 16 63))) _b))))))
    (define/public (jm_toInt_1 _fixed)
    (let ()
      (let/ec jreturn
        (jreturn (arithmetic-shift _fixed (- (bitwise-and 16 31)))))))))
(define (FixedPoint.jclassValue) FixedPoint%)
(JR.registerType "FixedPoint" FixedPoint%)

(define FixedPoint.jcell_instance 'jnone)
(define (FixedPoint.jstatic_instance)
  (when (eq? FixedPoint.jcell_instance 'jnone) (set! FixedPoint.jcell_instance (FixedPoint.jnew_0)))
  FixedPoint.jcell_instance)
(define (FixedPoint.jsetstatic_instance value) (set! FixedPoint.jcell_instance value))

(define (FixedPoint.jinit_0 this)
    (set-field! f_ONE this (JR.i32 (arithmetic-shift 1 (bitwise-and 16 31))))
  (void))
(define (FixedPoint.jnew_0)
  (define this (new FixedPoint% [jclass "FixedPoint"]))
  (FixedPoint.jinit_0 this)
  this)

(define (FixedPoint.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FixedPoint.jstatic_instance)))))



