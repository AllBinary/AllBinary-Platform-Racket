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
  "../../../../../../../java/lang/Integer.rkt"
  "./HtmlLengthInput.rkt")
(lazy-require ["./HtmlInputData.rkt" (HtmlInputData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./HtmlLengthInput.rkt"))

(define HtmlPasswordInput%
  (class HtmlLengthInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlPasswordInput")))
(define (HtmlPasswordInput.jclassValue) HtmlPasswordInput%)
(JR.registerType "HtmlPasswordInput" HtmlPasswordInput%)

(JR.registerClass! HtmlPasswordInput% HtmlLengthInput% #f)

(define (HtmlPasswordInput.jinit_4 this _before _name _value _after)
  (HtmlLengthInput.jinit_5 this _before (JR.get-field f_PASSWORD (HtmlInputData.jm_getInstance_0)) _name _value _after)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setSize_1 32)
        (JR.send this jm_setMaxLength_1 128))))
(define (HtmlPasswordInput.jnew_4 _before _name _value _after)
  (JR.clinitChain HtmlLengthInput%)
  (define this (new HtmlPasswordInput% [jclass "HtmlPasswordInput"]))
  (HtmlPasswordInput.jinit_4 this _before _name _value _after)
  this)



