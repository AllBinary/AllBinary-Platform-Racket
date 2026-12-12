#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation.vector

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./RectangleFilledAnimation.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RectangleFilledAnimation.rkt"))

(define ARectangleFilledAnimation%
  (class RectangleFilledAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.vector.ARectangleFilledAnimation")
    (field [f_x 0])
    (field [f_y 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _unusedX _unusedY)
    (let ()
      (let/ec jreturn
        (super jm_paintXY_3 _graphics (JR.get-field f_x this) (JR.get-field f_y this)))))))
(define (ARectangleFilledAnimation.jclassValue) ARectangleFilledAnimation%)
(JR.registerType "ARectangleFilledAnimation" ARectangleFilledAnimation%)

(JR.registerClass! ARectangleFilledAnimation% RectangleFilledAnimation% #f)

(define (ARectangleFilledAnimation.jinit_0 this)
  (RectangleFilledAnimation.jinit_3 this 0 0 (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)))
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (ARectangleFilledAnimation.jnew_0)
  (JR.clinitChain RectangleFilledAnimation%)
  (define this (new ARectangleFilledAnimation% [jclass "ARectangleFilledAnimation"]))
  (ARectangleFilledAnimation.jinit_0 this)
  this)



