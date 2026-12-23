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
  "./HtmlValueInput.rkt")
(provide (all-defined-out))
(provide (all-from-out "./HtmlValueInput.rkt"))

(define HtmlLengthInput%
  (class HtmlValueInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlLengthInput")
    (field [f_MAXLENGTH JR.null])
    (field [f_SIZE JR.null])
    (field [f_length JR.null])
    (field [f_size JR.null])
    (define/public (jm_setMaxLength_1 _length)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_length this (JR.copyString (JR.str _length)))
        (JR.send this jm_addAttribute_2 (JR.get-field f_MAXLENGTH this) (JR.get-field f_length this)))))
    (define/public (jm_setSize_1 _size)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_size this (JR.copyString (JR.str _size)))
        (JR.send this jm_addAttribute_2 (JR.get-field f_MAXLENGTH this) (JR.get-field f_size this)))))))
(define (HtmlLengthInput.jclassValue) HtmlLengthInput%)
(JR.registerType "HtmlLengthInput" HtmlLengthInput%)

(JR.registerClass! HtmlLengthInput% HtmlValueInput% #f)

(define (HtmlLengthInput.jinit_5 this _before _type _name _value _after)
  (HtmlValueInput.jinit_5 this _before _type _name _value _after)
    (set-field! f_MAXLENGTH this "MAXLENGTH")
    (set-field! f_SIZE this "SIZE")
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (HtmlLengthInput.jnew_5 _before _type _name _value _after)
  (JR.clinitChain HtmlValueInput%)
  (define this (new HtmlLengthInput% [jclass "HtmlLengthInput"]))
  (HtmlLengthInput.jinit_5 this _before _type _name _value _after)
  this)



