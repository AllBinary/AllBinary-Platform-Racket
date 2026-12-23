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
;; package org.allbinary.logic.java

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

;import org.omg.CosNaming.NamingContext;
(define JNDIUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.JNDIUtil")))
(define (JNDIUtil.jclassValue) JNDIUtil%)
(JR.registerType "JNDIUtil" JNDIUtil%)

(define (JNDIUtil.jinit_0 this)
  (void))
(define (JNDIUtil.jnew_0)
  (define this (new JNDIUtil% [jclass "JNDIUtil"]))
  (JNDIUtil.jinit_0 this)
  this)



