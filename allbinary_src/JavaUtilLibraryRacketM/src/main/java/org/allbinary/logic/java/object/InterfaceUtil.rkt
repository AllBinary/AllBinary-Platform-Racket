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

(define InterfaceUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.anyType.InterfaceUtil")))
(define (InterfaceUtil.jclassValue) InterfaceUtil%)
(JR.registerType "InterfaceUtil" InterfaceUtil%)

(define (InterfaceUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InterfaceUtil.jnew_0)
  (define this (new InterfaceUtil% [jclass "InterfaceUtil"]))
  (InterfaceUtil.jinit_0 this)
  this)

(define (InterfaceUtil.jm_viewAll_2 _myClass _lineBreak)
    (let ([_stringBuffer JR.null][_interfaces JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _interfaces (JR.send _myClass jm_getInterfaces_0))
        (JR.send _stringBuffer jm_append_1 _lineBreak)
        (JR.send _stringBuffer jm_append_1 "Interfaces: ")
        (JR.send _stringBuffer jm_append_1 _lineBreak)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _interfaces))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 "Interface: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _interfaces _index) jm_getName_0))
            (JR.send _stringBuffer jm_append_1 _lineBreak))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))

(define (InterfaceUtil.jm_getClass_2 _interfaceName _interfaces)
    (let ([_index JR.null])
      (let/ec jreturn
        (when (and (and (not (JR.null? _interfaceName)) (not (JR.null? _interfaces))) (> (JR.length _interfaces) 0))
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _interfaces))
                    (let/ec jcontinue
                (when (>= (JR.send (JR.send (vector-ref _interfaces _index) jm_getName_0) jm_indexOf_1 _interfaceName) 0)
                    (begin
                    (jreturn (vector-ref _interfaces _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn JR.null))))

(define (InterfaceUtil.jm_isImplemented_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) #t)
         ((lambda (_clazz _anyType)
    (let ([_classes JR.null][_index JR.null])
      (let/ec jreturn
        (set! _classes (JR.send (JR.javaClass _anyType) jm_getInterfaces_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _classes))
                (let/ec jcontinue
            (when (eq? (JR.send _clazz jm_compareTo_1 (JR.send (vector-ref _classes _index) jm_getName_0)) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f)))) jp1 jp2)]
        [else
         ((lambda (_className _anyType)
    (let ([_classes JR.null][_index JR.null])
      (let/ec jreturn
        (set! _classes (JR.send (JR.javaClass _anyType) jm_getInterfaces_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _classes))
                (let/ec jcontinue
            (when (eq? (JR.send (JR.send (vector-ref _classes _index) jm_getName_0) jm_indexOf_1 _className) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f)))) jp1 jp2)]))

(define (InterfaceUtil.jm_isImplementedView_2 _clazz _anyType)
    (let ([_stringBuffer JR.null][_classes JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _classes (JR.send (JR.javaClass _anyType) jm_getInterfaces_0))
        (JR.send _stringBuffer jm_append_1 "isImplementedView: \n")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _classes))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 _clazz)
            (JR.send _stringBuffer jm_append_1 " should be = ")
            (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _classes _index) jm_getName_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _classes _index) jm_getName_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



