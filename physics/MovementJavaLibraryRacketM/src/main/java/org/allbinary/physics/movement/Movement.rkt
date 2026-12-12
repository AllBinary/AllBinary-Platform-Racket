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
;; package org.allbinary.physics.movement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./MovementInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./MovementInterface.rkt"))

(define Movement%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.Movement")
    (define/public (jm_init_3 _speedBasicDecimal _angle _otherAngle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_process_1 _layer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn (void))))))
(define (Movement.jclassValue) Movement%)
(JR.registerType "Movement" Movement%)

(define (Movement.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (Movement.jnew_0)
  (define this (new Movement% [jclass "Movement"]))
  (Movement.jinit_0 this)
  this)



