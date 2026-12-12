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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BasicColorCompositeSetterInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BasicColorCompositeSetterInterface.rkt"))

(define ColorCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorCompositeInterface")
    (define/public (jm_getBasicColorP_0)
      (raise (JR.newException "AbstractMethodError" "getBasicColorP")))))
(define (ColorCompositeInterface.jclassValue) ColorCompositeInterface%)
(JR.registerType "ColorCompositeInterface" ColorCompositeInterface%)

(define (ColorCompositeInterface.jinit_0 this)
  (void))
(define (ColorCompositeInterface.jnew_0)
  (define this (new ColorCompositeInterface% [jclass "ColorCompositeInterface"]))
  (ColorCompositeInterface.jinit_0 this)
  this)



