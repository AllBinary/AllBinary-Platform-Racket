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

(define CssPropertyData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData")
    (field [f_NAME JR.null])
    (field [f_VALUES JR.null])))
(define (CssPropertyData.jclassValue) CssPropertyData%)
(JR.registerType "CssPropertyData" CssPropertyData%)

(define CssPropertyData.jcell_instance 'jnone)
(define (CssPropertyData.jstatic_instance)
  (when (eq? CssPropertyData.jcell_instance 'jnone) (set! CssPropertyData.jcell_instance (CssPropertyData.jnew_0)))
  CssPropertyData.jcell_instance)
(define (CssPropertyData.jsetstatic_instance value) (set! CssPropertyData.jcell_instance value))

(define (CssPropertyData.jinit_0 this)
    (set-field! f_NAME this "CSS_PROPERTY_NAME")
    (set-field! f_VALUES this "CSS_PROPERTY_VALUES")
    (let ()
      (let/ec jreturn (void))))
(define (CssPropertyData.jnew_0)
  (define this (new CssPropertyData% [jclass "CssPropertyData"]))
  (CssPropertyData.jinit_0 this)
  this)

(define (CssPropertyData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CssPropertyData.jstatic_instance)))))



