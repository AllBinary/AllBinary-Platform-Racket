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

(define HtmlHiddenInput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlHiddenInput")))
(define (HtmlHiddenInput.jclassValue) HtmlHiddenInput%)
(JR.registerType "HtmlHiddenInput" HtmlHiddenInput%)

(define (HtmlHiddenInput.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (HtmlHiddenInput.jnew_0)
  (define this (new HtmlHiddenInput% [jclass "HtmlHiddenInput"]))
  (HtmlHiddenInput.jinit_0 this)
  this)



