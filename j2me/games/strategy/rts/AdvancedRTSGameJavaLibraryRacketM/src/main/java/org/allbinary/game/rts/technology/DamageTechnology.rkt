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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/RTSInterface.rkt")
(lazy-require ["./UnitTechnologySingletonFactory.rkt" (UnitTechnologySingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/RTSInterface.rkt"))

(define DamageTechnology%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.rts.technology.DamageTechnology")
    (field [f_level 0])
    (field [f_maxLevel 0])
    (define/public (jm_isCompleted_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getPercentComplete_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_getLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_level this)))))
    (define/public (jm_getMaxLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxLevel this)))))
    (define/public (jm_getCost_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_downgrade_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getDowngradeCost_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_isDowngradeable_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getUpgradeCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (* (JR.i32 (* (JR.send this jm_getLevel_0) (JR.send this jm_getLevel_0))) 1000))))))
    (define/public (jm_isUpgradeable_0)
    (let ()
      (let/ec jreturn
        (if (< (JR.send this jm_getLevel_0) (JR.send this jm_getMaxLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_upgrade_0)
    (let ([_unitTechnologySingletonFactory JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_level this) jold (JR.i32 (+ jold 1)))
        (set! _unitTechnologySingletonFactory (UnitTechnologySingletonFactory.jm_getInstance_0))
        (JR.send _unitTechnologySingletonFactory jm_setDamage_1 (JR.i32 (+ (JR.send _unitTechnologySingletonFactory jm_getDamage_0) (JR.i32 (* (JR.send this jm_getLevel_0) 100))))))))
    (define/public (jm_isSelfUpgradeable_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (DamageTechnology.jclassValue) DamageTechnology%)
(JR.registerType "DamageTechnology" DamageTechnology%)

(define (DamageTechnology.jinit_1 this _maxLevel)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxLevel this _maxLevel))))
(define (DamageTechnology.jnew_1 _maxLevel)
  (define this (new DamageTechnology% [jclass "DamageTechnology"]))
  (DamageTechnology.jinit_1 this _maxLevel)
  this)



