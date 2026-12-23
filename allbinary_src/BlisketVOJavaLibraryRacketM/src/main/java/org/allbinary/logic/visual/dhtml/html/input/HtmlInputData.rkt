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
;; package org.allbinary.logic.visual.dhtml.html.input

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HtmlInputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData")
    (field [f_TEXT JR.null])
    (field [f_RADIO JR.null])
    (field [f_CHECKBOX JR.null])
    (field [f_HIDDEN JR.null])
    (field [f_IMAGE JR.null])
    (field [f_PASSWORD JR.null])
    (field [f_RESET JR.null])
    (field [f_SUBMIT JR.null])
    (field [f_TYPES JR.null])))
(define (HtmlInputData.jclassValue) HtmlInputData%)
(JR.registerType "HtmlInputData" HtmlInputData%)

(define HtmlInputData.jcell_instance 'jnone)
(define (HtmlInputData.jstatic_instance)
  (when (eq? HtmlInputData.jcell_instance 'jnone) (set! HtmlInputData.jcell_instance (HtmlInputData.jnew_0)))
  HtmlInputData.jcell_instance)
(define (HtmlInputData.jsetstatic_instance value) (set! HtmlInputData.jcell_instance value))

(define (HtmlInputData.jinit_0 this)
    (set-field! f_TEXT this "text")
    (set-field! f_RADIO this "radio")
    (set-field! f_CHECKBOX this "checkbox")
    (set-field! f_HIDDEN this "hidden")
    (set-field! f_IMAGE this "image")
    (set-field! f_PASSWORD this "password")
    (set-field! f_RESET this "reset")
    (set-field! f_SUBMIT this "submit")
    (set-field! f_TYPES this (vector (JR.get-field f_TEXT this) (JR.get-field f_RADIO this) (JR.get-field f_CHECKBOX this) (JR.get-field f_HIDDEN this) (JR.get-field f_IMAGE this) (JR.get-field f_PASSWORD this) (JR.get-field f_RADIO this) (JR.get-field f_RESET this) (JR.get-field f_SUBMIT this)))
  (void))
(define (HtmlInputData.jnew_0)
  (define this (new HtmlInputData% [jclass "HtmlInputData"]))
  (HtmlInputData.jinit_0 this)
  this)

(define (HtmlInputData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlInputData.jstatic_instance)))))



