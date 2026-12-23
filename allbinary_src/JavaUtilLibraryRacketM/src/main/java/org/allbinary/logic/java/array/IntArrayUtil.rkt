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
;; package org.allbinary.logic.java.array

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define IntArrayUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.array.IntArrayUtil")))
(define (IntArrayUtil.jclassValue) IntArrayUtil%)
(JR.registerType "IntArrayUtil" IntArrayUtil%)

(define (IntArrayUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (IntArrayUtil.jnew_0)
  (define this (new IntArrayUtil% [jclass "IntArrayUtil"]))
  (IntArrayUtil.jinit_0 this)
  this)

(define (IntArrayUtil.jm_toString_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (JR.arrayOf? jp1 #\I)))
         ((lambda (_array)
    (let ([_stringBuffer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _array))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_appendint_1 (vector-ref _array _index))
            (when (< _index (JR.length _array))
                (begin
                (JR.send _stringBuffer jm_append_1 ", "))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0))))) jp1)]
        [(and (or (JR.null? jp1) (vector? jp1)))
         ((lambda (_array)
    (let ([_stringBuffer JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _array))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 "{")
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 (JR.length (vector-ref _array _index)))
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_appendint_1 (vector-ref (vector-ref _array _index) _index2))
                (when (< _index2 (JR.i32 (- (JR.length (vector-ref _array _index)) 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 ", "))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 "}")
            (when (< _index (JR.i32 (- (JR.length _array) 1)))
                (begin
                (JR.send _stringBuffer jm_append_1 ", \n"))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0))))) jp1)]
        [else
         ((lambda (_array)
    (let ([_stringBuffer JR.null][_index3 JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _array))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 "{")
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 (JR.length (vector-ref _array _index)))
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 "{")
                (begin
                    (set! _index3 0)
                    (let/ec jbreak (let jloop () (when (< _index3 (JR.length (vector-ref (vector-ref _array _index) _index2)))
                        (let/ec jcontinue
                    (JR.send _stringBuffer jm_appendint_1 (vector-ref (vector-ref (vector-ref _array _index) _index2) _index3))
                    (when (< _index3 (JR.i32 (- (JR.length (vector-ref (vector-ref _array _index) _index2)) 1)))
                        (begin
                        (JR.send _stringBuffer jm_append_1 ", "))))
                        (set! _index3 (JR.i32 (+ _index3 1))) (jloop)))))
                (JR.send _stringBuffer jm_append_1 "}")
                (when (< _index2 (JR.i32 (- (JR.length (vector-ref _array _index)) 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 ", "))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 "}")
            (when (< _index (JR.i32 (- (JR.length _array) 1)))
                (begin
                (JR.send _stringBuffer jm_append_1 ", \n"))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0))))) jp1)]))



