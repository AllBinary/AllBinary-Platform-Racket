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
  "../../../../../../../allbinary_java.rkt"
  "./HtmlValueInput.rkt")
(lazy-require ["./HtmlInputData.rkt" (HtmlInputData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./HtmlValueInput.rkt"))

(define HtmlSubmitInput%
  (class HtmlValueInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlSubmitInput")))
(define (HtmlSubmitInput.jclassValue) HtmlSubmitInput%)
(JR.registerType "HtmlSubmitInput" HtmlSubmitInput%)

(JR.registerClass! HtmlSubmitInput% HtmlValueInput% #f)

(define (HtmlSubmitInput.jinit_4 this _before _name _value _after)
  (HtmlValueInput.jinit_5 this _before (JR.get-field f_SUBMIT (HtmlInputData.jm_getInstance_0)) _name _value _after)
    (let ()
      (let/ec jreturn
        (void))))
(define (HtmlSubmitInput.jnew_4 _before _name _value _after)
  (JR.clinitChain HtmlValueInput%)
  (define this (new HtmlSubmitInput% [jclass "HtmlSubmitInput"]))
  (HtmlSubmitInput.jinit_4 this _before _name _value _after)
  this)



