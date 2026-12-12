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
;; package org.allbinary.game

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define IntermissionCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.IntermissionCompositeInterface")
    (define/public (jm_getStartIntermissionInterface_0)
      (raise (JR.newException "AbstractMethodError" "getStartIntermissionInterface")))
    (define/public (jm_getEndLevelIntermissionInterface_0)
      (raise (JR.newException "AbstractMethodError" "getEndLevelIntermissionInterface")))))
(define (IntermissionCompositeInterface.jclassValue) IntermissionCompositeInterface%)
(JR.registerType "IntermissionCompositeInterface" IntermissionCompositeInterface%)

(define (IntermissionCompositeInterface.jinit_0 this)
  (void))
(define (IntermissionCompositeInterface.jnew_0)
  (define this (new IntermissionCompositeInterface% [jclass "IntermissionCompositeInterface"]))
  (IntermissionCompositeInterface.jinit_0 this)
  this)



