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
(provide (all-defined-out))

(define CssPropertyValueData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData")
    (field [f_NAME JR.null])))
(define (CssPropertyValueData.jclassValue) CssPropertyValueData%)
(JR.registerType "CssPropertyValueData" CssPropertyValueData%)

(define CssPropertyValueData.jcell_instance 'jnone)
(define (CssPropertyValueData.jstatic_instance)
  (when (eq? CssPropertyValueData.jcell_instance 'jnone) (set! CssPropertyValueData.jcell_instance (CssPropertyValueData.jnew_0)))
  CssPropertyValueData.jcell_instance)
(define (CssPropertyValueData.jsetstatic_instance value) (set! CssPropertyValueData.jcell_instance value))

(define (CssPropertyValueData.jinit_0 this)
    (set-field! f_NAME this "CSS_PROPERTY_VALUE")
    (let ()
      (let/ec jreturn (void))))
(define (CssPropertyValueData.jnew_0)
  (define this (new CssPropertyValueData% [jclass "CssPropertyValueData"]))
  (CssPropertyValueData.jinit_0 this)
  this)

(define (CssPropertyValueData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CssPropertyValueData.jstatic_instance)))))



