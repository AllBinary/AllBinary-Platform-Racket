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
(lazy-require ["../../../../../org/allbinary/android/api1/ActivityFractureUtilAPI1.rkt" (ActivityFractureUtilAPI1.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/android/api16/ActivityFractureUtilAPI16.rkt" (ActivityFractureUtilAPI16.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/android/api19/ActivityFractureUtilAPI19.rkt" (ActivityFractureUtilAPI19.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt" (ActivityFractureUtilAPI5.jm_getInstance_0)])
(provide (all-defined-out))

(define ActivityFractureInputUtilFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.ActivityFractureInputUtilFactory")))
(define (ActivityFractureInputUtilFactory.jclassValue) ActivityFractureInputUtilFactory%)
(JR.registerType "ActivityFractureInputUtilFactory" ActivityFractureInputUtilFactory%)

(define (ActivityFractureInputUtilFactory.jinit_0 this)
  (void))
(define (ActivityFractureInputUtilFactory.jnew_0)
  (define this (new ActivityFractureInputUtilFactory% [jclass "ActivityFractureInputUtilFactory"]))
  (ActivityFractureInputUtilFactory.jinit_0 this)
  this)

(define (ActivityFractureInputUtilFactory.jm_getInstance_0)
    (let ([_SDK_VERSION JR.null])
      (let/ec jreturn
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (if (<= _SDK_VERSION 4)
            (begin
            (jreturn (ActivityFractureUtilAPI1.jm_getInstance_0)))
            (if (<= _SDK_VERSION 15)
            (begin
            (jreturn (ActivityFractureUtilAPI5.jm_getInstance_0)))
            (if (<= _SDK_VERSION 16)
            (begin
            (jreturn (ActivityFractureUtilAPI16.jm_getInstance_0)))
            (begin
            (jreturn (ActivityFractureUtilAPI19.jm_getInstance_0)))))))))



