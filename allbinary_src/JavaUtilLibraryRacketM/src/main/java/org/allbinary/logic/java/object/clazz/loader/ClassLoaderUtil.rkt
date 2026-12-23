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
;; package org.allbinary.logic.java.anyType.clazz.loader

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ClassLoaderUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.anyType.clazz.loader.ClassLoaderUtil")))
(define (ClassLoaderUtil.jclassValue) ClassLoaderUtil%)
(JR.registerType "ClassLoaderUtil" ClassLoaderUtil%)

(define (ClassLoaderUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ClassLoaderUtil.jnew_0)
  (define this (new ClassLoaderUtil% [jclass "ClassLoaderUtil"]))
  (ClassLoaderUtil.jinit_0 this)
  this)

(define (ClassLoaderUtil.jm_getName_1 _anyType)
    (let ([_classLoader JR.null])
      (let/ec jreturn
        (set! _classLoader (JR.classCall (JR.javaClass _anyType) 'jm_getClassLoader_0))
        (when (not (JR.null? _classLoader))
            (begin
            (jreturn (JR.concat "ClassLoader: " (JR.javaClass _classLoader)))))
        (raise (JR.newException "Exception" "Unable to get ClassLoader")))))



