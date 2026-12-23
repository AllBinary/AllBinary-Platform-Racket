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
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt"))

(define HtmlRow%
  (class HtmlTag%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.table.HtmlRow")
    (field [f_END JR.null])
    (field [f_START JR.null])
    (field [f_ENDTAG JR.null])
    (field [f_numberOfColumns 0])
    (field [f_before JR.null])
    (field [f_after JR.null])
    (field [f_htmlCellsVector JR.null])
    (define/public (jm_addCell_1 _htmlCell)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_htmlCellsVector this) jm_add_1 _htmlCell)
        (JR.update! (JR.get-field f_numberOfColumns this) jold (JR.i32 (+ jold 1))))))
    (define/public (jm_getNumberOfColumns_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_numberOfColumns this)))))
    (define/override (jm_toString_0)
    (let ([_stringUtil JR.null][_result JR.null][_attributeKeys JR.null][_attributeSize JR.null][_cellSize JR.null][_key JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _attributeKeys (JR.send (JR.send (JR.get-field f_otherAttributes this) jm_keySet_0) jm_toArray_0))
        (set! _attributeSize (JR.length _attributeKeys))
        (set! _cellSize (JR.send (JR.get-field f_htmlCellsVector this) jm_size_0))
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
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _cellSize)
                (let/ec jcontinue
            (set! _result (JR.concat _result (JR.str (JR.toString (JR.send (JR.get-field f_htmlCellsVector this) jm_get_1 _i)))))
            (set! _result (JR.concat _result (JR.str " "))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_ENDTAG this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_after this))))
        (jreturn _result))))))
(define (HtmlRow.jclassValue) HtmlRow%)
(JR.registerType "HtmlRow" HtmlRow%)

(JR.registerClass! HtmlRow% HtmlTag% #f)

(define (HtmlRow.jinit_2 this _before _after)
  (HtmlTag.jinit_0 this)
    (set-field! f_END this ">")
    (set-field! f_START this "<tr ")
    (set-field! f_ENDTAG this "</tr>")
    (set-field! f_numberOfColumns this 0)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_before this (JR.copyString _before))
        (JR.set-field! f_after this (JR.copyString _after))
        (JR.set-field! f_htmlCellsVector this (BasicArrayListD.jnew_0)))))
(define (HtmlRow.jnew_2 _before _after)
  (JR.clinitChain HtmlTag%)
  (define this (new HtmlRow% [jclass "HtmlRow"]))
  (HtmlRow.jinit_2 this _before _after)
  this)



