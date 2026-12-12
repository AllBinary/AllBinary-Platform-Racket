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
;; package org.allbinary.layer

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define NamedInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.NamedInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))))
(define (NamedInterface.jclassValue) NamedInterface%)
(JR.registerType "NamedInterface" NamedInterface%)

(define (NamedInterface.jinit_0 this)
  (void))
(define (NamedInterface.jnew_0)
  (define this (new NamedInterface% [jclass "NamedInterface"]))
  (NamedInterface.jinit_0 this)
  this)



