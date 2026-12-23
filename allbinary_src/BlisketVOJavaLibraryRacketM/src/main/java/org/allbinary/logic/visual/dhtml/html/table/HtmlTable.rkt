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
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt"))

(define HtmlTable%
  (class HtmlTag%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.table.HtmlTable")
    (field [f_END JR.null])
    (field [f_START JR.null])
    (field [f_ENDTAG JR.null])
    (field [f_CLASS JR.null])
    (field [f_DIRECTION JR.null])
    (field [f_ID JR.null])
    (field [f_LANG JR.null])
    (field [f_UNITS JR.null])
    (field [f_BORDER JR.null])
    (field [f_CELLPADDING JR.null])
    (field [f_CELLSPACING JR.null])
    (field [f_COLS JR.null])
    (field [f_FLOAT JR.null])
    (field [f_FRAME JR.null])
    (field [f_RULES JR.null])
    (field [f_STYLE JR.null])
    (field [f_BORDERCOLLAPSE JR.null])
    (field [f_numberOfColumns 0])
    (field [f_before JR.null])
    (field [f_border JR.null])
    (field [f_cellpadding JR.null])
    (field [f_cellspacing JR.null])
    (field [f_style JR.null])
    (field [f_name JR.null])
    (field [f_after JR.null])
    (field [f_htmlRowsVector JR.null])
    (define/public (jm_addRow_1 _htmlRow)
    (let ()
      (let/ec jreturn
        (when (< (JR.get-field f_numberOfColumns this) (JR.send _htmlRow jm_getNumberOfColumns_0))
            (begin
            (JR.set-field! f_numberOfColumns this (JR.send _htmlRow jm_getNumberOfColumns_0))))
        (JR.send (JR.get-field f_htmlRowsVector this) jm_add_1 _htmlRow))))
    (define/override (jm_toString_0)
    (let ([_stringUtil JR.null][_result JR.null][_attributeKeys JR.null][_key JR.null][_value JR.null][_i JR.null][_size JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _attributeKeys (JR.send (JR.send (JR.get-field f_otherAttributes this) jm_keySet_0) jm_toArray_0))
        (set! _result (JR.get-field f_before this))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_START this))))
        (set! _result (JR.concat _result (JR.str " ")))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _attributeKeys))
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
        (set! _size (JR.send (JR.get-field f_htmlRowsVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _result (JR.concat _result (JR.str (JR.toString (JR.send (JR.get-field f_htmlRowsVector this) jm_get_1 _i)))))
            (set! _result (JR.concat _result (JR.str " "))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_ENDTAG this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_after this))))
        (jreturn _result))))))
(define (HtmlTable.jclassValue) HtmlTable%)
(JR.registerType "HtmlTable" HtmlTable%)

(JR.registerClass! HtmlTable% HtmlTag% #f)

(define (HtmlTable.jinit_4 this _before _cellpadding _cellspacing _after)
  (HtmlTag.jinit_0 this)
    (set-field! f_END this ">")
    (set-field! f_START this "<table ")
    (set-field! f_ENDTAG this "</table>")
    (set-field! f_CLASS this "class")
    (set-field! f_DIRECTION this "dir")
    (set-field! f_ID this "id")
    (set-field! f_LANG this "lang")
    (set-field! f_UNITS this "units")
    (set-field! f_BORDER this "border")
    (set-field! f_CELLPADDING this "cellpadding")
    (set-field! f_CELLSPACING this "cellspacing")
    (set-field! f_COLS this "cols")
    (set-field! f_FLOAT this "float")
    (set-field! f_FRAME this "frame")
    (set-field! f_RULES this "rules")
    (set-field! f_STYLE this "style")
    (set-field! f_BORDERCOLLAPSE this "border-collapse: collapse")
    (set-field! f_numberOfColumns this 0)
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_before this _before)
        (JR.set-field! f_cellpadding this _cellpadding)
        (JR.set-field! f_cellspacing this _cellspacing)
        (JR.set-field! f_after this _after)
        (JR.set-field! f_htmlRowsVector this (BasicArrayListD.jnew_0))
        (JR.send this jm_addAttribute_2 (JR.get-field f_BORDER this) (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send this jm_addAttribute_2 (JR.get-field f_CELLPADDING this) (JR.get-field f_cellpadding this))
        (JR.send this jm_addAttribute_2 (JR.get-field f_CELLSPACING this) (JR.get-field f_cellspacing this))
        (JR.send this jm_addAttribute_2 (JR.get-field f_STYLE this) (JR.get-field f_BORDERCOLLAPSE this)))))
(define (HtmlTable.jnew_4 _before _cellpadding _cellspacing _after)
  (JR.clinitChain HtmlTag%)
  (define this (new HtmlTable% [jclass "HtmlTable"]))
  (HtmlTable.jinit_4 this _before _cellpadding _cellspacing _after)
  this)



