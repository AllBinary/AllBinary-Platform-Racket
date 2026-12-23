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
  "./HtmlInput.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./HtmlInput.rkt"))

(define HtmlValueInput%
  (class HtmlInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput")
    (field [f_value JR.null])
    (field [f_VALUE JR.null])))
(define (HtmlValueInput.jclassValue) HtmlValueInput%)
(JR.registerType "HtmlValueInput" HtmlValueInput%)

(JR.registerClass! HtmlValueInput% HtmlInput% #f)

(define (HtmlValueInput.jinit_5 this _before _type _name _value _after)
  (HtmlInput.jinit_4 this _before _type _name _after)
    
    (set-field! f_VALUE this "VALUE")
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (void)
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.set-field! f_value this (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send this jm_addAttribute_2 (JR.get-field f_VALUE this) _value))))
(define (HtmlValueInput.jnew_5 _before _type _name _value _after)
  (JR.clinitChain HtmlInput%)
  (define this (new HtmlValueInput% [jclass "HtmlValueInput"]))
  (HtmlValueInput.jinit_5 this _before _type _name _value _after)
  this)



