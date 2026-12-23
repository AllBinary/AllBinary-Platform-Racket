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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../java/lang/Cloneable.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define MotionRectangle%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectangle")
    (field [f_rectangle JR.null])
    (field [f_pixelDeltaVector JR.null])
    (define/public (jm_getRectangle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rectangle this)))))
    (define/public (jm_setRectangle_1 _rectangle)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rectangle this _rectangle))))
    (define/public (jm_getPixelDeltaVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pixelDeltaVector this)))))
    (define/public (jm_setPixelDeltaVector_1 _pixelDeltaVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pixelDeltaVector this _pixelDeltaVector))))
    (define/public (jm_clone_0)
    (let ([_motionRectangle JR.null])
      (let/ec jreturn
        (set! _motionRectangle (MotionRectangle.jnew_1 (JR.send (JR.send this jm_getRectangle_0) jm_clone_0)))
        (JR.send _motionRectangle jm_setPixelDeltaVector_1 (JR.send (JR.send this jm_getPixelDeltaVector_0) jm_clone_0))
        (jreturn _motionRectangle))))))
(define (MotionRectangle.jclassValue) MotionRectangle%)
(JR.registerType "MotionRectangle" MotionRectangle%)

(define (MotionRectangle.jinit_1 this _rectangle)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRectangle_1 _rectangle)
        (JR.send this jm_setPixelDeltaVector_1 (BasicArrayListD.jnew_0)))))
(define (MotionRectangle.jnew_1 _rectangle)
  (define this (new MotionRectangle% [jclass "MotionRectangle"]))
  (MotionRectangle.jinit_1 this _rectangle)
  this)



