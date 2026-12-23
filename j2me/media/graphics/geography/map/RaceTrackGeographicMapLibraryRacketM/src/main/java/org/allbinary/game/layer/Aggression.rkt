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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define Aggression%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.Aggression")
    (field [f_ram JR.null])
    (field [f_projectile JR.null])
    (field [f_drops JR.null])
    (define/public (jm_getRam_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ram this)))))
    (define/public (jm_setRam_1 _ram)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ram this _ram))))
    (define/public (jm_getProjectile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_projectile this)))))
    (define/public (jm_setProjectile_1 _projectile)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_projectile this _projectile))))
    (define/public (jm_getDrops_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_drops this)))))
    (define/public (jm_setDrops_1 _drops)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_drops this _drops))))))
(define (Aggression.jclassValue) Aggression%)
(JR.registerType "Aggression" Aggression%)

(define (Aggression.jinit_3 this _ram _projectile _drops)
    (set-field! f_ram this (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0))
    (set-field! f_projectile this (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0))
    (set-field! f_drops this (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0))
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRam_1 _ram)
        (JR.send this jm_setProjectile_1 _projectile)
        (JR.send this jm_setDrops_1 _drops))))
(define (Aggression.jnew_3 _ram _projectile _drops)
  (define this (new Aggression% [jclass "Aggression"]))
  (Aggression.jinit_3 this _ram _projectile _drops)
  this)



