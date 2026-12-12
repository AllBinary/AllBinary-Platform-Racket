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
;; package org.allbinary.animation.transition

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AnimationListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.transition.AnimationListenerInterface")
    (define/public (jm_onPlatformAnimationStart_0)
      (raise (JR.newException "AbstractMethodError" "onPlatformAnimationStart")))
    (define/public (jm_onPlatformAnimationEnd_0)
      (raise (JR.newException "AbstractMethodError" "onPlatformAnimationEnd")))
    (define/public (jm_onPlatformAnimationRepeat_0)
      (raise (JR.newException "AbstractMethodError" "onPlatformAnimationRepeat")))))
(define (AnimationListenerInterface.jclassValue) AnimationListenerInterface%)
(JR.registerType "AnimationListenerInterface" AnimationListenerInterface%)

(define (AnimationListenerInterface.jinit_0 this)
  (void))
(define (AnimationListenerInterface.jnew_0)
  (define this (new AnimationListenerInterface% [jclass "AnimationListenerInterface"]))
  (AnimationListenerInterface.jinit_0 this)
  this)



