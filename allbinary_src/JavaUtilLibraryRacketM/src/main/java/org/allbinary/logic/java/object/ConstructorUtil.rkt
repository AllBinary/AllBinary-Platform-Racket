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
;; package org.allbinary.logic.java.anyType

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define ConstructorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.anyType.ConstructorUtil")))
(define (ConstructorUtil.jclassValue) ConstructorUtil%)
(JR.registerType "ConstructorUtil" ConstructorUtil%)

(define (ConstructorUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ConstructorUtil.jnew_0)
  (define this (new ConstructorUtil% [jclass "ConstructorUtil"]))
  (ConstructorUtil.jinit_0 this)
  this)

(define (ConstructorUtil.jm_viewAll_2 _myClass _lineBreak)
    (let ([_stringBuffer JR.null][_constructor JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _constructor (JR.send _myClass jm_getConstructors_0))
        (JR.send _stringBuffer jm_append_1 "Constructors: ")
        (JR.send _stringBuffer jm_append_1 _lineBreak)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _constructor))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 (ConstructorUtil.jm_view_2 (vector-ref _constructor _index) _lineBreak)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))

(define (ConstructorUtil.jm_view_2 _constructor _lineBreak)
    (let ([_commonSeps JR.null][_stringBuffer JR.null][_classes JR.null][_index JR.null])
      (let/ec jreturn
        (if (not (JR.null? _constructor))
            (begin
            (set! _commonSeps (CommonSeps.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.send _constructor jm_getName_0))
            (set! _classes (JR.send _constructor jm_getParameterTypes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _classes))
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
                (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _classes _index) jm_getName_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLON _commonSeps))
                (JR.send _stringBuffer jm_appendint_1 _index))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (jreturn (JR.send _stringBuffer jm_toString_0)))
            (begin
            (jreturn "Constructor Null"))))))



