#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/android/AndroidInfoFactory.rkt" (AndroidInfoFactory.jm_getInstance_0)])
(lazy-require ["./AndroidAPI12KeyFactory.rkt" (AndroidAPI12KeyFactory.jm_getAPI12Instance_0)])
(lazy-require ["./AndroidAPI9KeyFactory.rkt" (AndroidAPI9KeyFactory.jm_getInstance_0)])
(lazy-require ["./AndroidAPI1KeyFactory.rkt" (AndroidAPI1KeyFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define ActivityFractureControllerUtilFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.ActivityFractureControllerUtilFactory")))
(define (ActivityFractureControllerUtilFactory.jclassValue) ActivityFractureControllerUtilFactory%)
(JR.registerType "ActivityFractureControllerUtilFactory" ActivityFractureControllerUtilFactory%)

(define (ActivityFractureControllerUtilFactory.jinit_0 this)
  (void))
(define (ActivityFractureControllerUtilFactory.jnew_0)
  (define this (new ActivityFractureControllerUtilFactory% [jclass "ActivityFractureControllerUtilFactory"]))
  (ActivityFractureControllerUtilFactory.jinit_0 this)
  this)

(define (ActivityFractureControllerUtilFactory.jm_getInstance_0)
    (let ([_SDK_VERSION JR.null])
      (let/ec jreturn
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (if (<= _SDK_VERSION 8)
            (begin
            (jreturn (AndroidAPI1KeyFactory.jm_getInstance_0)))
            (if (<= _SDK_VERSION 11)
            (begin
            (jreturn (AndroidAPI9KeyFactory.jm_getInstance_0)))
            (begin
            (jreturn (AndroidAPI12KeyFactory.jm_getAPI12Instance_0))))))))



