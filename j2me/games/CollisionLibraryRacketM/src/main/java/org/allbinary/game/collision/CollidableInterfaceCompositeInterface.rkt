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
;; package org.allbinary.game.collision

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CollidableInterfaceCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.CollidableInterfaceCompositeInterface")
    (define/public (jm_getCollidableInferface_0)
      (raise (JR.newException "AbstractMethodError" "getCollidableInferface")))))
(define (CollidableInterfaceCompositeInterface.jclassValue) CollidableInterfaceCompositeInterface%)
(JR.registerType "CollidableInterfaceCompositeInterface" CollidableInterfaceCompositeInterface%)

(define (CollidableInterfaceCompositeInterface.jinit_0 this)
  (void))
(define (CollidableInterfaceCompositeInterface.jnew_0)
  (define this (new CollidableInterfaceCompositeInterface% [jclass "CollidableInterfaceCompositeInterface"]))
  (CollidableInterfaceCompositeInterface.jinit_0 this)
  this)



