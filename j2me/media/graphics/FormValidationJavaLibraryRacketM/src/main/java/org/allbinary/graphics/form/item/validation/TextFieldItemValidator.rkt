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
;; package org.allbinary.graphics.form.item.validation

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/control/validate/ValidatorBase.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/control/validate/ValidatorBase.rkt"))

(define TextFieldItemValidator%
  (class ValidatorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.validation.TextFieldItemValidator")
    (field [f_textFieldItem JR.null])
    (field [f_min 0])
    (field [f_max 0])
    (field [f_allowOnEmpty #f])
    (define/override (jm_isValid_0)
    (let ([_booleanFactory JR.null][_result JR.null][_string JR.null][_textLength JR.null])
      (let/ec jreturn
        (set! _booleanFactory (BooleanFactory.jm_getInstance_0))
        (set! _result (JR.get-field f_TRUE _booleanFactory))
        (set! _string (JR.send (JR.get-field f_textFieldItem this) jm_getString_0))
        (set! _textLength (string-length _string))
        (if (or (and (= _textLength 0) (JR.get-field f_allowOnEmpty this)) (and (> _textLength (JR.get-field f_min this)) (< _textLength (JR.get-field f_max this))))
            (begin
            (void))
            (begin
            (if (< _textLength (JR.get-field f_min this))
                (begin
                (set! _result (JR.get-field f_FALSE _booleanFactory)))
                (when (> _textLength (JR.get-field f_max this))
                (begin
                (set! _result (JR.get-field f_FALSE _booleanFactory)))))))
        (jreturn _result))))
    (define/override (jm_toList_0)
    (let ([_list JR.null][_string JR.null][_textLength JR.null][_label JR.null][_name JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (set! _string (JR.send (JR.get-field f_textFieldItem this) jm_getString_0))
        (set! _textLength (string-length _string))
        (if (and (> _textLength (JR.get-field f_min this)) (< _textLength (JR.get-field f_max this)))
            (begin
            (void))
            (begin
            (set! _label (JR.send (JR.get-field f_textFieldItem this) jm_getLabel_0))
            (set! _name (JR.substring _label 0 (JR.i32 (- (string-length _label) 2))))
            (if (< _textLength (JR.get-field f_min this))
                (begin
                (JR.send _list jm_add_1 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _name) jm_append_1 " is to short") jm_toString_0)))
                (when (> _textLength (JR.get-field f_max this))
                (begin
                (JR.send _list jm_add_1 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _name) jm_append_1 " is to long") jm_toString_0)))))))
        (jreturn _list))))))
(define (TextFieldItemValidator.jclassValue) TextFieldItemValidator%)
(JR.registerType "TextFieldItemValidator" TextFieldItemValidator%)

(JR.registerClass! TextFieldItemValidator% ValidatorBase% #f)

(define (TextFieldItemValidator.jinit_4 this _textFieldItem _min _max _allowOnEmpty)
  (ValidatorBase.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_textFieldItem this _textFieldItem)
        (JR.set-field! f_min this _min)
        (JR.set-field! f_max this _max)
        (JR.set-field! f_allowOnEmpty this _allowOnEmpty))))
(define (TextFieldItemValidator.jnew_4 _textFieldItem _min _max _allowOnEmpty)
  (JR.clinitChain ValidatorBase%)
  (define this (new TextFieldItemValidator% [jclass "TextFieldItemValidator"]))
  (TextFieldItemValidator.jinit_4 this _textFieldItem _min _max _allowOnEmpty)
  this)



