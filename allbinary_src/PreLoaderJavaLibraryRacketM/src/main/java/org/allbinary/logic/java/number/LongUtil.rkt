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
;; package org.allbinary.logic.java.number

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["./LongData.rkt" (LongData.jstatic_MAX_LONG_LENGTH)])
(provide (all-defined-out))

(define LongUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.number.LongUtil")))
(define (LongUtil.jclassValue) LongUtil%)
(JR.registerType "LongUtil" LongUtil%)

(define (LongUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LongUtil.jnew_0)
  (define this (new LongUtil% [jclass "LongUtil"]))
  (LongUtil.jinit_0 this)
  this)

(define (LongUtil.jm_fillIn_1 _end)
    (let ([_frameStringBuffer JR.null][_commonPhoneStrings JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _frameStringBuffer (StringMaker.jnew_0))
        (when (< (JR.valueCall _frameStringBuffer 'jm_length_0) (LongData.jstatic_MAX_LONG_LENGTH))
            (begin
            (set! _commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
            (set! _size (JR.i32 (- (LongData.jstatic_MAX_LONG_LENGTH) (JR.valueCall _frameStringBuffer 'jm_length_0))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _frameStringBuffer jm_append_1 (JR.get-field f_ZERO _commonPhoneStrings)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (JR.send _frameStringBuffer jm_append_1 _end)
        (jreturn (JR.send _frameStringBuffer jm_toString_0)))))



