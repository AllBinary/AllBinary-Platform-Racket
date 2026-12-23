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
;; package org.allbinary.logic.visual.dhtml.style.css.property

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/dhtml/style/css/property/font/FontFamilyValidation.rkt" (FontFamilyValidation.jnew_1)])
(provide (all-defined-out))

(define CssPropertyValidationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValidationFactory")))
(define (CssPropertyValidationFactory.jclassValue) CssPropertyValidationFactory%)
(JR.registerType "CssPropertyValidationFactory" CssPropertyValidationFactory%)

(define (CssPropertyValidationFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CssPropertyValidationFactory.jnew_0)
  (define this (new CssPropertyValidationFactory% [jclass "CssPropertyValidationFactory"]))
  (CssPropertyValidationFactory.jinit_0 this)
  this)

(define (CssPropertyValidationFactory.jm_getInstance_1 _node)
    (let ()
      (let/ec jreturn
        (jreturn (FontFamilyValidation.jnew_1 _node)))))



