#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/android/AndroidInfoFactory.rkt" (AndroidInfoFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/android/input/motion/api1/GameInputMotionInfoAPI1.rkt" (GameInputMotionInfoAPI1.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/android/input/motion/api5/GameInputMotionInfoAPI5.rkt" (GameInputMotionInfoAPI5.jm_getInstance_0)])
(provide (all-defined-out))

(define GameInputMotionInfoFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.GameInputMotionInfoFactory")))
(define (GameInputMotionInfoFactory.jclassValue) GameInputMotionInfoFactory%)
(JR.registerType "GameInputMotionInfoFactory" GameInputMotionInfoFactory%)

(define (GameInputMotionInfoFactory.jinit_0 this)
  (void))
(define (GameInputMotionInfoFactory.jnew_0)
  (define this (new GameInputMotionInfoFactory% [jclass "GameInputMotionInfoFactory"]))
  (GameInputMotionInfoFactory.jinit_0 this)
  this)

(define (GameInputMotionInfoFactory.jm_getInstance_0)
    (let ([_SDK_VERSION JR.null])
      (let/ec jreturn
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (if (<= _SDK_VERSION 4)
            (begin
            (jreturn (GameInputMotionInfoAPI1.jm_getInstance_0)))
            (begin
            (jreturn (GameInputMotionInfoAPI5.jm_getInstance_0)))))))



