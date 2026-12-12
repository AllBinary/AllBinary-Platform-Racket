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
;; package org.allbinary.logic.math

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define PrimitiveLongSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.math.PrimitiveLongSingleton")
    (field [f_UNK JR.null])
    (field [f_NUMBER_ARRAY JR.null])
    (field [f_NUMBER_CHAR_ARRAY JR.null])
    (field [f_NUMBER_CHAR_ARRAYS JR.null])
    (field [f_ZERO JR.null])
    (define/public (jm_getNumberFromChar_1 _numberAsChar)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_NUMBER_CHAR_ARRAY this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (= (vector-ref (JR.get-field f_NUMBER_CHAR_ARRAY this) _index) _numberAsChar)
                (begin
                (jreturn (vector-ref (JR.get-field f_NUMBER_ARRAY this) _index)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "numberAsChar was not in array: ") jm_appendchar_1 _numberAsChar) jm_toString_0))))))))
(define (PrimitiveLongSingleton.jclassValue) PrimitiveLongSingleton%)
(JR.registerType "PrimitiveLongSingleton" PrimitiveLongSingleton%)

(define PrimitiveLongSingleton.jcell_instance 'jnone)
(define (PrimitiveLongSingleton.jstatic_instance)
  (when (eq? PrimitiveLongSingleton.jcell_instance 'jnone) (set! PrimitiveLongSingleton.jcell_instance (PrimitiveLongSingleton.jnew_0)))
  PrimitiveLongSingleton.jcell_instance)
(define (PrimitiveLongSingleton.jsetstatic_instance value) (set! PrimitiveLongSingleton.jcell_instance value))

(define (PrimitiveLongSingleton.jinit_0 this)
    (set-field! f_UNK this (JR.typedArray #\C (vector (char->integer #\U) (char->integer #\n) (char->integer #\k))))
    (set-field! f_NUMBER_ARRAY this (JR.typedArray #\B (vector 0 1 2 3 4 5 6 7 8 9)))
    (set-field! f_NUMBER_CHAR_ARRAY this (JR.typedArray #\C (vector (char->integer #\0) (char->integer #\1) (char->integer #\2) (char->integer #\3) (char->integer #\4) (char->integer #\5) (char->integer #\6) (char->integer #\7) (char->integer #\8) (char->integer #\9))))
    (set-field! f_NUMBER_CHAR_ARRAYS this (vector (JR.typedArray #\C (vector (char->integer #\0))) (JR.typedArray #\C (vector (char->integer #\1))) (JR.typedArray #\C (vector (char->integer #\2))) (JR.typedArray #\C (vector (char->integer #\3))) (JR.typedArray #\C (vector (char->integer #\4))) (JR.typedArray #\C (vector (char->integer #\5))) (JR.typedArray #\C (vector (char->integer #\6))) (JR.typedArray #\C (vector (char->integer #\7))) (JR.typedArray #\C (vector (char->integer #\8))) (JR.typedArray #\C (vector (char->integer #\9)))))
    (set-field! f_ZERO this (JR.typedArray #\C (vector (vector-ref (JR.get-field f_NUMBER_CHAR_ARRAY this) 0))))
  (void))
(define (PrimitiveLongSingleton.jnew_0)
  (define this (new PrimitiveLongSingleton% [jclass "PrimitiveLongSingleton"]))
  (PrimitiveLongSingleton.jinit_0 this)
  this)

(define (PrimitiveLongSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimitiveLongSingleton.jstatic_instance)))))



