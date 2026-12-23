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
(lazy-require ["./ParamsUtil.rkt" (ParamsUtil.jm_viewParams_1)])
(provide (all-defined-out))

(define MethodUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.anyType.MethodUtil")))
(define (MethodUtil.jclassValue) MethodUtil%)
(JR.registerType "MethodUtil" MethodUtil%)

(define (MethodUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MethodUtil.jnew_0)
  (define this (new MethodUtil% [jclass "MethodUtil"]))
  (MethodUtil.jinit_0 this)
  this)

(define (MethodUtil.jm_viewAll_2 _myClass _lineBreak)
    (let ([_stringBuffer JR.null][_method JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _method (JR.send _myClass jm_getMethods_0))
        (JR.send _stringBuffer jm_append_1 "Methods: ")
        (JR.send _stringBuffer jm_append_1 _lineBreak)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _method))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (vector-ref _method _index) jm_getReturnType_0) jm_getName_0))
            (JR.send _stringBuffer jm_append_1 " ")
            (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _method _index) jm_getName_0))
            (JR.send _stringBuffer jm_append_1 "(")
            (ParamsUtil.jm_viewParams_1 (JR.send (vector-ref _method _index) jm_getParameterTypes_0))
            (JR.send _stringBuffer jm_append_1 ")")
            (JR.send _stringBuffer jm_append_1 _lineBreak))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



