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
;; package org.allbinary.game.ag.life

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LifeInterfaceCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.life.LifeInterfaceCompositeInterface")
    (define/public (jm_getLifeInterface_0)
      (raise (JR.newException "AbstractMethodError" "getLifeInterface")))))
(define (LifeInterfaceCompositeInterface.jclassValue) LifeInterfaceCompositeInterface%)
(JR.registerType "LifeInterfaceCompositeInterface" LifeInterfaceCompositeInterface%)

(define (LifeInterfaceCompositeInterface.jinit_0 this)
  (void))
(define (LifeInterfaceCompositeInterface.jnew_0)
  (define this (new LifeInterfaceCompositeInterface% [jclass "LifeInterfaceCompositeInterface"]))
  (LifeInterfaceCompositeInterface.jinit_0 this)
  this)



