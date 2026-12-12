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
;; package org.allbinary.game.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RectangleResourceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.resource.RectangleResourceFactoryInterface")
    (define/public (jm_getRectangle_1 _resource)
      (raise (JR.newException "AbstractMethodError" "getRectangle")))
    (define/public (jm_getRectangleArrayOfArrays_1 _resource)
      (raise (JR.newException "AbstractMethodError" "getRectangleArrayOfArrays")))))
(define (RectangleResourceFactoryInterface.jclassValue) RectangleResourceFactoryInterface%)
(JR.registerType "RectangleResourceFactoryInterface" RectangleResourceFactoryInterface%)

(define (RectangleResourceFactoryInterface.jinit_0 this)
  (void))
(define (RectangleResourceFactoryInterface.jnew_0)
  (define this (new RectangleResourceFactoryInterface% [jclass "RectangleResourceFactoryInterface"]))
  (RectangleResourceFactoryInterface.jinit_0 this)
  this)



