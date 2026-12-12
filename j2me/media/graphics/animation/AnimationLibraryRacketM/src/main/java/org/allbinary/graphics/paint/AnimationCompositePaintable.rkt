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
;; package org.allbinary.graphics.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./InitUpdatePaintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./InitUpdatePaintable.rkt"))

(define AnimationCompositePaintable%
  (class InitUpdatePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.AnimationCompositePaintable")
    (field [f_animationInterface JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics 0 0))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animationInterface this) jm_paintThreedXYZ_4 _graphics 0 0 0))))))
(define (AnimationCompositePaintable.jclassValue) AnimationCompositePaintable%)
(JR.registerType "AnimationCompositePaintable" AnimationCompositePaintable%)

(JR.registerClass! AnimationCompositePaintable% InitUpdatePaintable% #f)

(define (AnimationCompositePaintable.jinit_1 this _animationInterface)
  (InitUpdatePaintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterface this _animationInterface))))
(define (AnimationCompositePaintable.jnew_1 _animationInterface)
  (JR.clinitChain InitUpdatePaintable%)
  (define this (new AnimationCompositePaintable% [jclass "AnimationCompositePaintable"]))
  (AnimationCompositePaintable.jinit_1 this _animationInterface)
  this)



