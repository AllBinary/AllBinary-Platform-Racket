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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MovementCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.MovementCompositeInterface")
    (define/public (jm_getMovement_0)
      (raise (JR.newException "AbstractMethodError" "getMovement")))))
(define (MovementCompositeInterface.jclassValue) MovementCompositeInterface%)
(JR.registerType "MovementCompositeInterface" MovementCompositeInterface%)

(define (MovementCompositeInterface.jinit_0 this)
  (void))
(define (MovementCompositeInterface.jnew_0)
  (define this (new MovementCompositeInterface% [jclass "MovementCompositeInterface"]))
  (MovementCompositeInterface.jinit_0 this)
  this)



