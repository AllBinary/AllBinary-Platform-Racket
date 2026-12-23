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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

;NoPlatform
(define ExceptionUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.exception.ExceptionUtil")
    (field [f_PRETEND_EXCEPTION JR.null])
    (define/public (jm_getStackTrace_1 _e)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (ExceptionUtil.jclassValue) ExceptionUtil%)
(JR.registerType "ExceptionUtil" ExceptionUtil%)

(define ExceptionUtil.jcell_instance 'jnone)
(define (ExceptionUtil.jstatic_instance)
  (when (eq? ExceptionUtil.jcell_instance 'jnone) (set! ExceptionUtil.jcell_instance (ExceptionUtil.jnew_0)))
  ExceptionUtil.jcell_instance)
(define (ExceptionUtil.jsetstatic_instance value) (set! ExceptionUtil.jcell_instance value))

(define (ExceptionUtil.jinit_0 this)
    (set-field! f_PRETEND_EXCEPTION this (JR.newException "Exception" "Not Really An Exception"))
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



