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
(lazy-require ["../../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["./HtmlInputData.rkt" (HtmlInputData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./HtmlValueInput.rkt"))

(define HtmlRadioInput%
  (class HtmlValueInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlRadioInput")
    (inherit/super jm_addAttribute_2)
    (field [f_CHECKED JR.null])
    (define/public (jm_setSelected_0)
    (let ()
      (let/ec jreturn
        (super jm_addAttribute_2 (JR.get-field f_CHECKED this) (JR.get-field f_TRUE_STRING (BooleanFactory.jm_getInstance_0))))))))
(define (HtmlRadioInput.jclassValue) HtmlRadioInput%)
(JR.registerType "HtmlRadioInput" HtmlRadioInput%)

(JR.registerClass! HtmlRadioInput% HtmlValueInput% #f)

(define (HtmlRadioInput.jinit_4 this _before _name _value _after)
  (HtmlValueInput.jinit_5 this _before (JR.get-field f_RADIO (HtmlInputData.jm_getInstance_0)) _name _value _after)
    (set-field! f_CHECKED this "checked")
    (let ()
      (let/ec jreturn
        (void))))
(define (HtmlRadioInput.jnew_4 _before _name _value _after)
  (JR.clinitChain HtmlValueInput%)
  (define this (new HtmlRadioInput% [jclass "HtmlRadioInput"]))
  (HtmlRadioInput.jinit_4 this _before _name _value _after)
  this)



