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
;; package org.allbinary.game.layer.unit

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/input/GameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/GameInputProcessor.rkt"))

(define UnitGameInputProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.UnitGameInputProcessor")
    (field [f_unitLayer JR.null])))
(define (UnitGameInputProcessor.jclassValue) UnitGameInputProcessor%)
(JR.registerType "UnitGameInputProcessor" UnitGameInputProcessor%)

(JR.registerClass! UnitGameInputProcessor% GameInputProcessor% #f)

(define (UnitGameInputProcessor.jinit_1 this _unitLayer)
  (GameInputProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_unitLayer this _unitLayer))))
(define (UnitGameInputProcessor.jnew_1 _unitLayer)
  (JR.clinitChain GameInputProcessor%)
  (define this (new UnitGameInputProcessor% [jclass "UnitGameInputProcessor"]))
  (UnitGameInputProcessor.jinit_1 this _unitLayer)
  this)



