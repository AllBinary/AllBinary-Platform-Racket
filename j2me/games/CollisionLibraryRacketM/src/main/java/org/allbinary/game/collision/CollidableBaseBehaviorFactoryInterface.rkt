#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.game.collision

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CollidableBaseBehaviorFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.CollidableBaseBehaviorFactoryInterface")
    (define/public (jm_createBehavior_0)
      (raise (JR.newException "AbstractMethodError" "createBehavior")))))
(define (CollidableBaseBehaviorFactoryInterface.jclassValue) CollidableBaseBehaviorFactoryInterface%)
(JR.registerType "CollidableBaseBehaviorFactoryInterface" CollidableBaseBehaviorFactoryInterface%)

(define (CollidableBaseBehaviorFactoryInterface.jinit_0 this)
  (void))
(define (CollidableBaseBehaviorFactoryInterface.jnew_0)
  (define this (new CollidableBaseBehaviorFactoryInterface% [jclass "CollidableBaseBehaviorFactoryInterface"]))
  (CollidableBaseBehaviorFactoryInterface.jinit_0 this)
  this)



