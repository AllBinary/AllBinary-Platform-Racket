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
;; package org.allbinary.game.part.weapon

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicWeaponPartFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.part.weapon.BasicWeaponPartFactoryInterface")
    (define/public (jm_getInstance_0)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (BasicWeaponPartFactoryInterface.jclassValue) BasicWeaponPartFactoryInterface%)
(JR.registerType "BasicWeaponPartFactoryInterface" BasicWeaponPartFactoryInterface%)

(define (BasicWeaponPartFactoryInterface.jinit_0 this)
  (void))
(define (BasicWeaponPartFactoryInterface.jnew_0)
  (define this (new BasicWeaponPartFactoryInterface% [jclass "BasicWeaponPartFactoryInterface"]))
  (BasicWeaponPartFactoryInterface.jinit_0 this)
  this)



