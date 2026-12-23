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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DriverCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.DriverCompositeInterface")
    (define/public (jm_getDriver_0)
      (raise (JR.newException "AbstractMethodError" "getDriver")))))
(define (DriverCompositeInterface.jclassValue) DriverCompositeInterface%)
(JR.registerType "DriverCompositeInterface" DriverCompositeInterface%)

(define (DriverCompositeInterface.jinit_0 this)
  (void))
(define (DriverCompositeInterface.jnew_0)
  (define this (new DriverCompositeInterface% [jclass "DriverCompositeInterface"]))
  (DriverCompositeInterface.jinit_0 this)
  this)



