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
;; package org.allbinary.input.automation.module.game

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./MeteredGameObjectInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./MeteredGameObjectInterface.rkt"))

(define HitPointGameObjectInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.HitPointGameObjectInterface")
    (define/public (jm_isMoreThan_1 _aFloat)
      (raise (JR.newException "AbstractMethodError" "isMoreThan")))
    (define/public (jm_isCloseDeath_0)
      (raise (JR.newException "AbstractMethodError" "isCloseDeath")))
    (define/public (jm_isDamaged_0)
      (raise (JR.newException "AbstractMethodError" "isDamaged")))))
(define (HitPointGameObjectInterface.jclassValue) HitPointGameObjectInterface%)
(JR.registerType "HitPointGameObjectInterface" HitPointGameObjectInterface%)

(define (HitPointGameObjectInterface.jinit_0 this)
  (void))
(define (HitPointGameObjectInterface.jnew_0)
  (define this (new HitPointGameObjectInterface% [jclass "HitPointGameObjectInterface"]))
  (HitPointGameObjectInterface.jinit_0 this)
  this)



