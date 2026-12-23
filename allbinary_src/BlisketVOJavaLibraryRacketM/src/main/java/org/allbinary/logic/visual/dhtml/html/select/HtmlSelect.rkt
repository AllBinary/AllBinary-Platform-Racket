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
;; package org.allbinary.logic.visual.dhtml.html.select

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/LineReader.rkt" (LineReader.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/visual/dhtml/html/HtmlTag.rkt"))

(define HtmlSelect%
  (class HtmlTag%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.select.HtmlSelect")
    (field [f_END JR.null])
    (field [f_STARTSELECT JR.null])
    (field [f_ENDSELECT JR.null])
    (field [f_SIZE JR.null])
    (field [f_NAME JR.null])
    (field [f_STARTOPTION JR.null])
    (field [f_SELETED JR.null])
    (field [f_ENDOPTION JR.null])
    (field [f_before JR.null])
    (field [f_name JR.null])
    (field [f_after JR.null])
    (field [f_size JR.null])
    (field [f_selected JR.null])
    (field [f_options JR.null])
    (field [f_multiple JR.null])
    (field [f_isMultipleSelect #f])
    (define/public (jm_addOption_1 _key)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_options this) jm_add_1 _key))))
    (define/public (jm_addOptions_1 _fileName)
    (let ([_lineReader JR.null][_option JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send this jm_addOption_1 "Error")))])
            (set! _lineReader (LineReader.jnew_1 _fileName))
            (let/ec jbreak (let jloop () (when (JR.send _lineReader jm_hasNext_0)
                    (let/ec jcontinue
                (set! _option (JR.send _lineReader jm_next_0))
                (JR.send this jm_addOption_1 _option)) (jloop))))))))
    (define/public (jm_setSelected_1 _selected)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selected this _selected))))
    (define/public (jm_isMultiple_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isMultipleSelect this)))))
    (define/public (jm_setMultiple_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isMultipleSelect this _value))))
    (define/public (jm_getOptions_0)
    (let ([_stringUtil JR.null][_result JR.null][_optionsArray JR.null][_optionsSize JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _optionsArray (JR.send (JR.get-field f_options this) jm_toArray_0))
        (set! _optionsSize (JR.length _optionsArray))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _optionsSize)
                (let/ec jcontinue
            (set! _value (vector-ref _optionsArray _i))
            (when (and (not (JR.null? _value)) (not (eq? (JR.compareTo _value (JR.get-field f_EMPTY_STRING _stringUtil)) 0)))
                (begin
                (set! _result (JR.concat _result (JR.str (JR.get-field f_STARTOPTION this))))
                (set! _result (JR.concat _result (JR.str (JR.get-field f_END this))))
                (set! _result (JR.concat _result (JR.str _value)))
                (set! _result (JR.concat _result (JR.str (JR.get-field f_ENDOPTION this)))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _result))))
    (define/override (jm_toString_0)
    (let ([_stringUtil JR.null][_result JR.null][_attributeKeys JR.null][_attributeSize JR.null][_key JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _attributeKeys (JR.send (JR.send (JR.get-field f_otherAttributes this) jm_keySet_0) jm_toArray_0))
        (set! _attributeSize (JR.length _attributeKeys))
        (set! _result (JR.get-field f_before this))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_STARTSELECT this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_NAME this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_name this))))
        (set! _result (JR.concat _result (JR.str "\" ")))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_SIZE this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_size this))))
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
        (when (JR.send this jm_isMultiple_0)
            (begin
            (set! _result (JR.concat _result (JR.str (JR.concat (JR.concat " " (JR.get-field f_multiple this)) " "))))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_END this))))
        (set! _result (JR.concat _result (JR.str (JR.send this jm_getOptions_0))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_ENDSELECT this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_after this))))
        (jreturn _result))))))
(define (HtmlSelect.jclassValue) HtmlSelect%)
(JR.registerType "HtmlSelect" HtmlSelect%)

(JR.registerClass! HtmlSelect% HtmlTag% #f)

(define (HtmlSelect.jinit_4 this _before _size _name _after)
  (HtmlTag.jinit_0 this)
    (set-field! f_END this ">")
    (set-field! f_STARTSELECT this "<SELECT ")
    (set-field! f_ENDSELECT this "</SELECT>")
    (set-field! f_SIZE this "SIZE=\"")
    (set-field! f_NAME this "NAME=\"")
    (set-field! f_STARTOPTION this "<OPTION")
    (set-field! f_SELETED this "SELECTED")
    (set-field! f_ENDOPTION this "</OPTION>")
    
    
    
    
    
    
    (set-field! f_multiple this "multiple")
    (set-field! f_isMultipleSelect this #f)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_before this _before)
        (JR.set-field! f_size this _size)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_after this _after)
        (JR.set-field! f_options this (BasicArrayListD.jnew_0)))))
(define (HtmlSelect.jnew_4 _before _size _name _after)
  (JR.clinitChain HtmlTag%)
  (define this (new HtmlSelect% [jclass "HtmlSelect"]))
  (HtmlSelect.jinit_4 this _before _size _name _after)
  this)



