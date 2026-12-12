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
;; package org.allbinary.logic.math

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PrimitiveFloatUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.math.PrimitiveFloatUtil")))
(define (PrimitiveFloatUtil.jclassValue) PrimitiveFloatUtil%)
(JR.registerType "PrimitiveFloatUtil" PrimitiveFloatUtil%)

(define (PrimitiveFloatUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PrimitiveFloatUtil.jnew_0)
  (define this (new PrimitiveFloatUtil% [jclass "PrimitiveFloatUtil"]))
  (PrimitiveFloatUtil.jinit_0 this)
  this)

(define (PrimitiveFloatUtil.jm_getArrayInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newTypedArray #\F 0.0 0)))))



