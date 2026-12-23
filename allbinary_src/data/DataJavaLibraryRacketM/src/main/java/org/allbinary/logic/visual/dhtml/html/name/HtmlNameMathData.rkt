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
;; package org.allbinary.logic.visual.dhtml.html.name

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HtmlNameMathData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData")
    (field [f_EQUALS JR.null])
    (field [f_PLUS JR.null])
    (field [f_MINUS JR.null])
    (field [f_DIVIDE JR.null])
    (field [f_MULTIPLY JR.null])))
(define (HtmlNameMathData.jclassValue) HtmlNameMathData%)
(JR.registerType "HtmlNameMathData" HtmlNameMathData%)

(define HtmlNameMathData.jcell_instance 'jnone)
(define (HtmlNameMathData.jstatic_instance)
  (when (eq? HtmlNameMathData.jcell_instance 'jnone) (set! HtmlNameMathData.jcell_instance (HtmlNameMathData.jnew_0)))
  HtmlNameMathData.jcell_instance)
(define (HtmlNameMathData.jsetstatic_instance value) (set! HtmlNameMathData.jcell_instance value))

(define (HtmlNameMathData.jinit_0 this)
    (set-field! f_EQUALS this "_EQUALS_")
    (set-field! f_PLUS this "_PLUS_")
    (set-field! f_MINUS this "_MINUS_")
    (set-field! f_DIVIDE this "_DIVIDE_")
    (set-field! f_MULTIPLY this "_MULTIPLY_")
    (let ()
      (let/ec jreturn (void))))
(define (HtmlNameMathData.jnew_0)
  (define this (new HtmlNameMathData% [jclass "HtmlNameMathData"]))
  (HtmlNameMathData.jinit_0 this)
  this)

(define (HtmlNameMathData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlNameMathData.jstatic_instance)))))



