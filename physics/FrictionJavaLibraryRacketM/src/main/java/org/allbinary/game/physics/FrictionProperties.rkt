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
;; package org.allbinary.game.physics

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/physics/friction/FrictionData.rkt" (FrictionData.jm_getFrictionDenominator_0)])
(lazy-require ["../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior.rkt" (DragVelocityBehavior.jstatic_instance)])
(provide (all-defined-out))

(define FrictionProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.physics.FrictionProperties")
    (define/public (jm_friction_2 _velocityProperties _nominator)
    (let ()
      (let/ec jreturn
        (JR.send (DragVelocityBehavior.jstatic_instance) jm_reduce_3 _velocityProperties _nominator (FrictionData.jm_getFrictionDenominator_0)))))))
(define (FrictionProperties.jclassValue) FrictionProperties%)
(JR.registerType "FrictionProperties" FrictionProperties%)

(define (FrictionProperties.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (FrictionProperties.jnew_0)
  (define this (new FrictionProperties% [jclass "FrictionProperties"]))
  (FrictionProperties.jinit_0 this)
  this)



