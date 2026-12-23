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
;; package org.allbinary.logic.java.anyType.clazz

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/java/anyType/ConstructorUtil.rkt" (ConstructorUtil.jm_viewAll_2)])
(lazy-require ["../../../../../../org/allbinary/logic/java/anyType/InterfaceUtil.rkt" (InterfaceUtil.jm_viewAll_2)])
(lazy-require ["../../../../../../org/allbinary/logic/java/anyType/MethodUtil.rkt" (MethodUtil.jm_viewAll_2)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define ClassUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.anyType.clazz.ClassUtil")))
(define (ClassUtil.jclassValue) ClassUtil%)
(JR.registerType "ClassUtil" ClassUtil%)

(define (ClassUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ClassUtil.jnew_0)
  (define this (new ClassUtil% [jclass "ClassUtil"]))
  (ClassUtil.jinit_0 this)
  this)

(define (ClassUtil.jm_viewAll_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_myClass _lineBreak)
    (let ([_stringBuffer JR.null][_classes JR.null][_index JR.null])
      (let/ec jreturn
        (if (not (JR.null? _myClass))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _classes (JR.send _myClass jm_getClasses_0))
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (JR.send _stringBuffer jm_append_1 "Class: ")
            (JR.send _stringBuffer jm_append_1 _myClass)
            (JR.send _stringBuffer jm_append_1 " uses ")
            (JR.send _stringBuffer jm_appendint_1 (JR.length _classes))
            (JR.send _stringBuffer jm_append_1 " other classes")
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (JR.send _stringBuffer jm_append_1 "Classes: ")
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _classes))
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 "Class: ")
                (JR.send _stringBuffer jm_append_1 (JR.send (vector-ref _classes _index) jm_getName_0))
                (JR.send _stringBuffer jm_append_1 _lineBreak))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 (InterfaceUtil.jm_viewAll_2 _myClass _lineBreak))
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (JR.send _stringBuffer jm_append_1 (ConstructorUtil.jm_viewAll_2 _myClass _lineBreak))
            (JR.send _stringBuffer jm_append_1 _lineBreak)
            (JR.send _stringBuffer jm_append_1 (MethodUtil.jm_viewAll_2 _myClass _lineBreak))
            (jreturn (JR.send _stringBuffer jm_toString_0)))
            (begin
            (jreturn "Class Null")))))) jp1 jp2)]
        [else
         ((lambda (_anyType _lineBreak)
    (let ()
      (let/ec jreturn
        (if (not (JR.null? _anyType))
            (begin
            (jreturn (ClassUtil.jm_viewAll_2 (JR.javaClass _anyType) _lineBreak)))
            (begin
            (jreturn "Object Null")))))) jp1 jp2)]))



