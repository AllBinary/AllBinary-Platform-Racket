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
  "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt"))

(define HtmlInput%
  (class HtmlTag%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.input.HtmlInput")
    (field [f_END JR.null])
    (field [f_STARTINPUT JR.null])
    (field [f_ENDINPUT JR.null])
    (field [f_TYPE JR.null])
    (field [f_NAME JR.null])
    (field [f_before JR.null])
    (field [f_type JR.null])
    (field [f_name JR.null])
    (field [f_after JR.null])
    (define/override (jm_toString_0)
    (let ([_stringUtil JR.null][_result JR.null][_attributeKeys JR.null][_attributeSize JR.null][_key JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _attributeKeys (JR.send (JR.send (JR.get-field f_otherAttributes this) jm_keySet_0) jm_toArray_0))
        (set! _attributeSize (JR.length _attributeKeys))
        (set! _result (JR.get-field f_before this))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_STARTINPUT this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_TYPE this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_type this))))
        (set! _result (JR.concat _result (JR.str "\" ")))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_NAME this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_name this))))
        (set! _result (JR.concat _result (JR.str "\" ")))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _attributeSize)
                (let/ec jcontinue
            (set! _key (vector-ref _attributeKeys _i))
            (set! _value (JR.send (JR.get-field f_otherAttributes this) jm_get_1 _key))
            (when (and (not (JR.null? _value)) (not (eq? (JR.compareTo _value (JR.get-field f_EMPTY_STRING _stringUtil)) 0)))
                (begin
                (set! _result (JR.concat _result (JR.str _key)))
                (set! _result (JR.concat _result (JR.str "=\"")))
                (set! _result (JR.concat _result (JR.str _value)))
                (set! _result (JR.concat _result (JR.str "\" "))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_END this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_ENDINPUT this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_after this))))
        (jreturn _result))))))
(define (HtmlInput.jclassValue) HtmlInput%)
(JR.registerType "HtmlInput" HtmlInput%)

(JR.registerClass! HtmlInput% HtmlTag% #f)

(define (HtmlInput.jinit_4 this _before _type _name _after)
  (HtmlTag.jinit_0 this)
    (set-field! f_END this ">")
    (set-field! f_STARTINPUT this "<INPUT ")
    (set-field! f_ENDINPUT this "</INPUT>")
    (set-field! f_TYPE this "TYPE=\"")
    (set-field! f_NAME this "NAME=\"")
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_before this _before)
        (JR.set-field! f_type this _type)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_after this _after))))
(define (HtmlInput.jnew_4 _before _type _name _after)
  (JR.clinitChain HtmlTag%)
  (define this (new HtmlInput% [jclass "HtmlInput"]))
  (HtmlInput.jinit_4 this _before _type _name _after)
  this)



