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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/physics/FrictionProperties.rkt")
(lazy-require ["../../../../../org/allbinary/game/physics/friction/FrictionData.rkt" (FrictionData.jm_getFrictionDenominator_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/physics/FrictionProperties.rkt"))

(define CharacterFrictionProperties%
  (class FrictionProperties%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.CharacterFrictionProperties")
    (field [f_WATER_FRICTION_NOMINATOR 0])
    (field [f_AIR_FRICTION_NOMINATOR 0])
    (field [f_COLLISION_FRICTION_NOMINATOR 0])
    (define/public (jm_getWATER_FRICTION_NOMINATOR_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_WATER_FRICTION_NOMINATOR this)))))
    (define/public (jm_getAIR_FRICTION_NOMINATOR_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_AIR_FRICTION_NOMINATOR this)))))
    (define/public (jm_getCOLLISION_FRICTION_NOMINATOR_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_COLLISION_FRICTION_NOMINATOR this)))))))
(define (CharacterFrictionProperties.jclassValue) CharacterFrictionProperties%)
(JR.registerType "CharacterFrictionProperties" CharacterFrictionProperties%)

(JR.registerClass! CharacterFrictionProperties% FrictionProperties% #f)

(define (CharacterFrictionProperties.jinit_3 this _airFriction _waterFriction _collisionFriction)
  (FrictionProperties.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_AIR_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _airFriction)))
        (JR.set-field! f_COLLISION_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _collisionFriction)))
        (JR.set-field! f_WATER_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _waterFriction))))))
(define (CharacterFrictionProperties.jnew_3 _airFriction _waterFriction _collisionFriction)
  (JR.clinitChain FrictionProperties%)
  (define this (new CharacterFrictionProperties% [jclass "CharacterFrictionProperties"]))
  (CharacterFrictionProperties.jinit_3 this _airFriction _waterFriction _collisionFriction)
  this)



