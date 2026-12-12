#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.animation.vector

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/Animation.rkt"
  "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"
  "../../../../org/allbinary/layer/PositionInterface.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/layer/PositionInterface.rkt"))

(define LineAnimation%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.vector.LineAnimation")
    (field [f_newLine JR.null])
    (field [f_tempLine JR.null])
    (field [f_line JR.null])
    (define/public (jm_init_2 _x _y)
    (let ()
      (let/ec jreturn
        (vector-set! (vector-ref (JR.get-field f_newLine this) 0) 0 _x)
        (vector-set! (vector-ref (JR.get-field f_newLine this) 0) 1 _y)
        (vector-set! (vector-ref (JR.get-field f_newLine this) 1) 0 _x)
        (vector-set! (vector-ref (JR.get-field f_newLine this) 1) 1 _y)
        (JR.set-field! f_tempLine this (JR.get-field f_line this))
        (JR.set-field! f_line this (JR.get-field f_newLine this))
        (JR.set-field! f_newLine this (JR.get-field f_tempLine this)))))
    (define/public (jm_setPosition_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (vector-set! (vector-ref (JR.get-field f_newLine this) 0) 0 (vector-ref (vector-ref (JR.get-field f_line this) 1) 0))
        (vector-set! (vector-ref (JR.get-field f_newLine this) 0) 1 (vector-ref (vector-ref (JR.get-field f_line this) 1) 1))
        (vector-set! (vector-ref (JR.get-field f_newLine this) 1) 0 _x)
        (vector-set! (vector-ref (JR.get-field f_newLine this) 1) 1 _y)
        (JR.set-field! f_tempLine this (JR.get-field f_line this))
        (JR.set-field! f_line this (JR.get-field f_newLine this))
        (JR.set-field! f_newLine this (JR.get-field f_tempLine this)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_currentLine JR.null])
      (let/ec jreturn
        (set! _currentLine (JR.get-field f_line this))
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0))
        (JR.send _graphics jm_drawLine_4 (vector-ref (vector-ref _currentLine 0) 0) (vector-ref (vector-ref _currentLine 0) 1) (vector-ref (vector-ref _currentLine 1) 0) (vector-ref (vector-ref _currentLine 1) 1)))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBasicColorP_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (super jm_setBasicColorP_1 _basicColor))))))
(define (LineAnimation.jclassValue) LineAnimation%)
(JR.registerType "LineAnimation" LineAnimation%)

(JR.registerClass! LineAnimation% Animation% #f)

(define (LineAnimation.jinit_1 this _basicColor)
  (Animation.jinit_0 this)
    (JR.set-field! f_newLine this (JR.newTypedArray #\I 0 2 2))
    (JR.set-field! f_tempLine this (JR.get-field f_NULL_INT_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))
    (JR.set-field! f_line this (JR.newTypedArray #\I 0 2 2))
    (let ()
      (let/ec jreturn
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (LineAnimation.jnew_1 _basicColor)
  (JR.clinitChain Animation%)
  (define this (new LineAnimation% [jclass "LineAnimation"]))
  (LineAnimation.jinit_1 this _basicColor)
  this)



