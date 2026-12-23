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
(provide (all-defined-out))

(define CssElementData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.CssElementData")
    (field [f_NAME JR.null])))
(define (CssElementData.jclassValue) CssElementData%)
(JR.registerType "CssElementData" CssElementData%)

(define CssElementData.jcell_instance 'jnone)
(define (CssElementData.jstatic_instance)
  (when (eq? CssElementData.jcell_instance 'jnone) (set! CssElementData.jcell_instance (CssElementData.jnew_0)))
  CssElementData.jcell_instance)
(define (CssElementData.jsetstatic_instance value) (set! CssElementData.jcell_instance value))

(define (CssElementData.jinit_0 this)
    (set-field! f_NAME this "CSS_ELEMENT_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (CssElementData.jnew_0)
  (define this (new CssElementData% [jclass "CssElementData"]))
  (CssElementData.jinit_0 this)
  this)

(define (CssElementData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CssElementData.jstatic_instance)))))



