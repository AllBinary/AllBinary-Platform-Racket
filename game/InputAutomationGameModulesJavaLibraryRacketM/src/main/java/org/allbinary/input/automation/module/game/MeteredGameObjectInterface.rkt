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
  "../../../../../../java/lang/Double.rkt")
(provide (all-defined-out))

(define MeteredGameObjectInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.MeteredGameObjectInterface")
    (define/public (jm_getRatios_0)
      (raise (JR.newException "AbstractMethodError" "getRatios")))
    (define/public (jm_isGood_0)
      (raise (JR.newException "AbstractMethodError" "isGood")))
    (define/public (jm_isDropping_0)
      (raise (JR.newException "AbstractMethodError" "isDropping")))))
(define (MeteredGameObjectInterface.jclassValue) MeteredGameObjectInterface%)
(JR.registerType "MeteredGameObjectInterface" MeteredGameObjectInterface%)

(define (MeteredGameObjectInterface.jinit_0 this)
  (void))
(define (MeteredGameObjectInterface.jnew_0)
  (define this (new MeteredGameObjectInterface% [jclass "MeteredGameObjectInterface"]))
  (MeteredGameObjectInterface.jinit_0 this)
  this)



