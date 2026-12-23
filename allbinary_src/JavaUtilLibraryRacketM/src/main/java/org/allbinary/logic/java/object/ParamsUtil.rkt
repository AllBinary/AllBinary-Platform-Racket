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
(provide (all-defined-out))

(define ParamsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.anyType.ParamsUtil")))
(define (ParamsUtil.jclassValue) ParamsUtil%)
(JR.registerType "ParamsUtil" ParamsUtil%)

(define (ParamsUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ParamsUtil.jnew_0)
  (define this (new ParamsUtil% [jclass "ParamsUtil"]))
  (ParamsUtil.jinit_0 this)
  this)

(define (ParamsUtil.jm_viewParams_1 _params)
    (let ([_stringBuffer JR.null][_index JR.null])
      (let/ec jreturn
        (if (not (JR.null? _params))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _params))
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 " ")
                (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _params _index) jm_getName_0)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn (JR.send _stringBuffer jm_toString_0)))
            (begin
            (jreturn "Params Null"))))))



