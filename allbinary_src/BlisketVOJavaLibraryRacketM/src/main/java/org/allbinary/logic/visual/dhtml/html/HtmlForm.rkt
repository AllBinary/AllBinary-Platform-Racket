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
;; package org.allbinary.logic.visual.dhtml.html

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define HtmlForm%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.HtmlForm")
    (field [f_FORMBEGIN JR.null])
    (field [f_END JR.null])
    (field [f_FORMEND JR.null])
    (field [f_ACTION JR.null])
    (field [f_GET JR.null])
    (field [f_POST JR.null])
    (field [f_METHODS JR.null])
    (field [f_METHOD JR.null])
    (field [f_method JR.null])
    (field [f_action JR.null])
    (field [f_inputs JR.null])
    (define/public (jm_setPost_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_method this (JR.get-field f_POST this)))))
    (define/public (jm_setGet_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_method this (JR.get-field f_GET this)))))
    (define/public (jm_addInput_1 _htmlInput)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_inputs this) jm_add_1 _htmlInput))))
    (define/public (jm_addTable_1 _htmlTable)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_inputs this) jm_add_1 _htmlTable))))
    (define/override (jm_toString_0)
    (let ([_stringUtil JR.null][_result JR.null][_inputArray JR.null][_inputSize JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _result (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _inputArray (JR.send (JR.get-field f_inputs this) jm_toArray_0))
        (set! _inputSize (JR.length _inputArray))
        (set! _result (JR.get-field f_FORMBEGIN this))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_METHOD this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_method this))))
        (set! _result (JR.concat _result (JR.str "\" ")))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_ACTION this))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_action this))))
        (set! _result (JR.concat _result (JR.str "\" ")))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_END this))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _inputSize)
                (let/ec jcontinue
            (set! _result (JR.concat _result (JR.str (JR.toString (vector-ref _inputArray _i)))))
            (set! _result (JR.concat _result (JR.str " "))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _result (JR.concat _result (JR.str (JR.get-field f_FORMEND this))))
        (jreturn _result))))))
(define (HtmlForm.jclassValue) HtmlForm%)
(JR.registerType "HtmlForm" HtmlForm%)

(define (HtmlForm.jinit_1 this _action)
    (set-field! f_FORMBEGIN this "<form ")
    (set-field! f_END this ">")
    (set-field! f_FORMEND this "</form>")
    (set-field! f_ACTION this "ACTION=\"")
    (set-field! f_GET this "GET\"")
    (set-field! f_POST this "POST\"")
    (set-field! f_METHODS this (vector (JR.get-field f_GET this) (JR.get-field f_POST this)))
    (set-field! f_METHOD this "METHOD=\"")
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_action this _action)
        (JR.set-field! f_inputs this (BasicArrayListD.jnew_0)))))
(define (HtmlForm.jnew_1 _action)
  (define this (new HtmlForm% [jclass "HtmlForm"]))
  (HtmlForm.jinit_1 this _action)
  this)



