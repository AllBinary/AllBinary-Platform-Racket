#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.rts.technology

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UnitTechnologySingletonFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory")
    (field [f_damage 0])
    (field [f_health 0])
    (field [f_reload 0])
    (field [f_repair 0])
    (field [f_speed 0])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setDamage_1 0)
        (JR.send this jm_setHealth_1 0)
        (JR.send this jm_setReload_1 0)
        (JR.send this jm_setRepair_1 0)
        (JR.send this jm_setSpeed_1 0))))
    (define/public (jm_getDamage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_damage this)))))
    (define/public (jm_setDamage_1 _damage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_damage this _damage))))
    (define/public (jm_getHealth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_health this)))))
    (define/public (jm_setHealth_1 _health)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_health this _health))))
    (define/public (jm_getReload_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_reload this)))))
    (define/public (jm_setReload_1 _reload)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_reload this _reload))))
    (define/public (jm_getRepair_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_repair this)))))
    (define/public (jm_setRepair_1 _repair)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_repair this _repair))))
    (define/public (jm_getSpeed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_speed this)))))
    (define/public (jm_setSpeed_1 _speed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_speed this _speed))))))
(define (UnitTechnologySingletonFactory.jclassValue) UnitTechnologySingletonFactory%)
(JR.registerType "UnitTechnologySingletonFactory" UnitTechnologySingletonFactory%)

(define UnitTechnologySingletonFactory.jcell_instance 'jnone)
(define (UnitTechnologySingletonFactory.jstatic_instance)
  (when (eq? UnitTechnologySingletonFactory.jcell_instance 'jnone) (set! UnitTechnologySingletonFactory.jcell_instance (UnitTechnologySingletonFactory.jnew_0)))
  UnitTechnologySingletonFactory.jcell_instance)
(define (UnitTechnologySingletonFactory.jsetstatic_instance value) (set! UnitTechnologySingletonFactory.jcell_instance value))

(define (UnitTechnologySingletonFactory.jinit_0 this)
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (UnitTechnologySingletonFactory.jnew_0)
  (define this (new UnitTechnologySingletonFactory% [jclass "UnitTechnologySingletonFactory"]))
  (UnitTechnologySingletonFactory.jinit_0 this)
  this)

(define (UnitTechnologySingletonFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (UnitTechnologySingletonFactory.jstatic_instance)))))



