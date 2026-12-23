#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AllBinaryAndroidImageRotationAnimationFactory.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryAndroidImageRotationAnimationFactory.rkt"))

(define AllBinaryPlatformImageRotationAnimationFactory%
  (class AllBinaryAndroidImageRotationAnimationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryPlatformImageRotationAnimationFactory")))
(define (AllBinaryPlatformImageRotationAnimationFactory.jclassValue) AllBinaryPlatformImageRotationAnimationFactory%)
(JR.registerType "AllBinaryPlatformImageRotationAnimationFactory" AllBinaryPlatformImageRotationAnimationFactory%)

(JR.registerClass! AllBinaryPlatformImageRotationAnimationFactory% AllBinaryAndroidImageRotationAnimationFactory% #f)

(define (AllBinaryPlatformImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (AllBinaryAndroidImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
    (let ()
      (let/ec jreturn
        (void))))
(define (AllBinaryPlatformImageRotationAnimationFactory.jnew_6 _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  (JR.clinitChain AllBinaryAndroidImageRotationAnimationFactory%)
  (define this (new AllBinaryPlatformImageRotationAnimationFactory% [jclass "AllBinaryPlatformImageRotationAnimationFactory"]))
  (AllBinaryPlatformImageRotationAnimationFactory.jinit_6 this _image _width _height _angleIncrement _animationBehaviorFactory _resizeCanvasForRotation)
  this)



