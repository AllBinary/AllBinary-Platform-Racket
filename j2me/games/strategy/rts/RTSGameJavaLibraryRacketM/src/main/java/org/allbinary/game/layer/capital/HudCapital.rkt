#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.game.layer.capital

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./Capital.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Capital.rkt"))

(define HudCapital%
  (class Capital%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.capital.HudCapital")
    (field [f_capitalGraphic JR.null])
    (define/override (jm_removeMoney_1 _points)
    (let ()
      (let/ec jreturn
        (super jm_removeMoney_1 _points)
        (JR.send (JR.get-field f_capitalGraphic this) jm_reduce_1 _points))))
    (define/override (jm_getTotalMoney_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_capitalGraphic this) jm_get_0)))))
    (define/override (jm_addMoney_1 _points)
    (let ()
      (let/ec jreturn
        (super jm_addMoney_1 _points)
        (JR.send (JR.get-field f_capitalGraphic this) jm_add_1 _points))))))
(define (HudCapital.jclassValue) HudCapital%)
(JR.registerType "HudCapital" HudCapital%)

(JR.registerClass! HudCapital% Capital% #f)

(define (HudCapital.jinit_1 this _moneyGraphic)
  (Capital.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_capitalGraphic this _moneyGraphic))))
(define (HudCapital.jnew_1 _moneyGraphic)
  (JR.clinitChain Capital%)
  (define this (new HudCapital% [jclass "HudCapital"]))
  (HudCapital.jinit_1 this _moneyGraphic)
  this)



