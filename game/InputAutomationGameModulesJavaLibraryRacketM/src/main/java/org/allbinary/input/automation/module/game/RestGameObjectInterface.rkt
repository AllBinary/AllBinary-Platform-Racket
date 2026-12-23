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
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RestGameObjectInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.RestGameObjectInterface")
    (define/public (jm_isRestNeeded_0)
      (raise (JR.newException "AbstractMethodError" "isRestNeeded")))
    (define/public (jm_isAGoodTimeToRest_0)
      (raise (JR.newException "AbstractMethodError" "isAGoodTimeToRest")))))
(define (RestGameObjectInterface.jclassValue) RestGameObjectInterface%)
(JR.registerType "RestGameObjectInterface" RestGameObjectInterface%)

(define (RestGameObjectInterface.jinit_0 this)
  (void))
(define (RestGameObjectInterface.jnew_0)
  (define this (new RestGameObjectInterface% [jclass "RestGameObjectInterface"]))
  (RestGameObjectInterface.jinit_0 this)
  this)



