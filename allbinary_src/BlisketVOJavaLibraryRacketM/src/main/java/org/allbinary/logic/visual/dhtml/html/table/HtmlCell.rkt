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
;; package org.allbinary.logic.visual.dhtml.html.table

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt"))

(define HtmlCell%
  (class HtmlTag%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.table.HtmlCell")
    (field [f_END JR.null])
    (field [f_START JR.null])
    (field [f_ENDTAG JR.null])
    (field [f_HEIGHT JR.null])
    (field [f_WIDTH JR.null])
    (field [f_height JR.null])
    (field [f_width JR.null])
    (field [f_before JR.null])
    (field [f_body JR.null])
    (field [f_after JR.null])
    (define/public (jm_addText_1 _body)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_body this _body))))
    (define/override (jm_toString_0)
    (let ([_stringUtil JR.null][_result JR.null][_attributeKeys JR.null][_attributeSize JR.null][_key JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _attributeKeys (JR.send (JR.send (JR.get-field f_otherAttributes this) jm_keySet_0) jm_toArray_0))
        (set! _attributeSize (JR.length _attributeKeys))
        (set! _result (JR.get-field f_before this))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_START this))))
        (set! _result (JR.concat _result (JR.str " ")))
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
        (set! _result (JR.concat _result (JR.str (JR.get-field f_body this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_ENDTAG this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_after this))))
        (jreturn _result))))))
(define (HtmlCell.jclassValue) HtmlCell%)
(JR.registerType "HtmlCell" HtmlCell%)

(JR.registerClass! HtmlCell% HtmlTag% #f)

(define (HtmlCell.jinit_4 this _before _width _height _after)
  (HtmlTag.jinit_0 this)
    (set-field! f_END this ">")
    (set-field! f_START this "<td ")
    (set-field! f_ENDTAG this "</td>")
    (set-field! f_HEIGHT this "height")
    (set-field! f_WIDTH this "width")
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_before this (JR.copyString _before))
        (JR.set-field! f_after this (JR.copyString _after))
        (JR.set-field! f_height this (JR.copyString _height))
        (JR.set-field! f_width this (JR.copyString _width))
        (JR.send this jm_addAttribute_2 (JR.get-field f_HEIGHT this) (JR.get-field f_height this))
        (JR.send this jm_addAttribute_2 (JR.get-field f_WIDTH this) (JR.get-field f_width this)))))
(define (HtmlCell.jnew_4 _before _width _height _after)
  (JR.clinitChain HtmlTag%)
  (define this (new HtmlCell% [jclass "HtmlCell"]))
  (HtmlCell.jinit_4 this _before _width _height _after)
  this)



