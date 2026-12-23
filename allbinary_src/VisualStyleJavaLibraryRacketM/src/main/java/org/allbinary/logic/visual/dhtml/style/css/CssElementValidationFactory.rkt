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
;; package org.allbinary.logic.visual.dhtml.style.css

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["./CssElementValidation.rkt" (CssElementValidation.jnew_1)])
(provide (all-defined-out))

(define CssElementValidationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.CssElementValidationFactory")))
(define (CssElementValidationFactory.jclassValue) CssElementValidationFactory%)
(JR.registerType "CssElementValidationFactory" CssElementValidationFactory%)

(define (CssElementValidationFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CssElementValidationFactory.jnew_0)
  (define this (new CssElementValidationFactory% [jclass "CssElementValidationFactory"]))
  (CssElementValidationFactory.jinit_0 this)
  this)

(define (CssElementValidationFactory.jm_getInstance_1 _node)
    (let ()
      (let/ec jreturn
        (jreturn (CssElementValidation.jnew_1 _node)))))



