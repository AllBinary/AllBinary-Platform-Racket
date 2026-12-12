#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.logic

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

;ActualPlatform
(define NullUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.NullUtil")
    (field [f_NULL_OBJECT JR.null])
    (field [f_NULL_CLASS JR.null])
    (field [f_NULL_OBJECT_ARRAY JR.null])
    (field [f_NULL_CHAR_ARRAY JR.null])
    (field [f_NULL_BYTE_ARRAY JR.null])
    (field [f_NULL_SHORT_ARRAY_ARRAY JR.null])
    (field [f_NULL_INT_ARRAY JR.null])
    (field [f_NULL_INT_ARRAY_ARRAY JR.null])
    (field [f_NULL_INT_ARRAY_ARRAY_ARRAY JR.null])
    (field [f_NULL_FLOAT_ARRAY JR.null])))
(define (NullUtil.jclassValue) NullUtil%)
(JR.registerType "NullUtil" NullUtil%)

(define NullUtil.jcell_instance 'jnone)
(define (NullUtil.jstatic_instance)
  (when (eq? NullUtil.jcell_instance 'jnone) (set! NullUtil.jcell_instance (NullUtil.jnew_0)))
  NullUtil.jcell_instance)
(define (NullUtil.jsetstatic_instance value) (set! NullUtil.jcell_instance value))

(define (NullUtil.jinit_0 this)
    (JR.set-field! f_NULL_OBJECT this (JR.newJObject "Object"))
    (JR.set-field! f_NULL_CLASS this (JR.javaClass (JR.get-field f_NULL_OBJECT this)))
    (JR.set-field! f_NULL_OBJECT_ARRAY this (JR.newArray JR.null 0))
    (JR.set-field! f_NULL_CHAR_ARRAY this (JR.newTypedArray #\C 0 0))
    (JR.set-field! f_NULL_BYTE_ARRAY this (JR.newTypedArray #\B 0 0))
    (JR.set-field! f_NULL_SHORT_ARRAY_ARRAY this (JR.newTypedArray #\S 0 0 0))
    (JR.set-field! f_NULL_INT_ARRAY this (JR.newTypedArray #\I 0 0))
    (JR.set-field! f_NULL_INT_ARRAY_ARRAY this (JR.newTypedArray #\I 0 0 0))
    (JR.set-field! f_NULL_INT_ARRAY_ARRAY_ARRAY this (JR.newTypedArray #\I 0 0 0 0))
    (JR.set-field! f_NULL_FLOAT_ARRAY this (JR.newTypedArray #\F 0.0 0))
  (void))
(define (NullUtil.jnew_0)
  (define this (new NullUtil% [jclass "NullUtil"]))
  (NullUtil.jinit_0 this)
  this)

(define (NullUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullUtil.jstatic_instance)))))



