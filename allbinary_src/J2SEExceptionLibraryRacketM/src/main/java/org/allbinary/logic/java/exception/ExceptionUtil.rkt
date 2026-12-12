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
;; package org.allbinary.logic.java.exception

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/PrintStream.rkt")
(provide (all-defined-out))

;ActualPlatform
(define ExceptionUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.exception.ExceptionUtil")
    (field [f_NONE JR.null])
    (define/public (jm_getStackTrace_1 _e)
    (let ([_byteArrayOutputStream JR.null][_printStream JR.null][_output JR.null])
      (let/ec jreturn
        (when (not (JR.null? _e))
            (begin
            (set! _byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (set! _printStream (PrintStream.jnew_1 _byteArrayOutputStream))
            (JR.send _e jm_printStackTrace_1 _printStream)
            (set! _output (JR.send _byteArrayOutputStream jm_toString_0))
            (jreturn (JR.copyString _output))))
        (jreturn (JR.get-field f_NONE this)))))))
(define (ExceptionUtil.jclassValue) ExceptionUtil%)
(JR.registerType "ExceptionUtil" ExceptionUtil%)

(define ExceptionUtil.jcell_instance 'jnone)
(define (ExceptionUtil.jstatic_instance)
  (when (eq? ExceptionUtil.jcell_instance 'jnone) (set! ExceptionUtil.jcell_instance (ExceptionUtil.jnew_0)))
  ExceptionUtil.jcell_instance)
(define (ExceptionUtil.jsetstatic_instance value) (set! ExceptionUtil.jcell_instance value))

(define ExceptionUtil.jcell_PRETEND_EXCEPTION 'jnone)
(define (ExceptionUtil.jstatic_PRETEND_EXCEPTION)
  (when (eq? ExceptionUtil.jcell_PRETEND_EXCEPTION 'jnone) (set! ExceptionUtil.jcell_PRETEND_EXCEPTION (JR.newException "Exception" "Not Really An Exception")))
  ExceptionUtil.jcell_PRETEND_EXCEPTION)
(define (ExceptionUtil.jsetstatic_PRETEND_EXCEPTION value) (set! ExceptionUtil.jcell_PRETEND_EXCEPTION value))

(define (ExceptionUtil.jinit_0 this)
    (set-field! f_NONE this "No Stack Trace")
    (let ()
      (let/ec jreturn (void))))
(define (ExceptionUtil.jnew_0)
  (define this (new ExceptionUtil% [jclass "ExceptionUtil"]))
  (ExceptionUtil.jinit_0 this)
  this)

(define (ExceptionUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ExceptionUtil.jstatic_instance)))))



