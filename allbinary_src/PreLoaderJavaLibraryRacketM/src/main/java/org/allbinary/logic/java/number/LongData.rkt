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
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Long.rkt")
(provide (all-defined-out))

(define LongData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.number.LongData")))
(define (LongData.jclassValue) LongData%)
(JR.registerType "LongData" LongData%)

(define LongData.jcell_MAX_LONG_LENGTH 'jnone)
(define (LongData.jstatic_MAX_LONG_LENGTH)
  (when (eq? LongData.jcell_MAX_LONG_LENGTH 'jnone) (set! LongData.jcell_MAX_LONG_LENGTH (string-length (JR.str (Long.jstatic_MAX_VALUE)))))
  LongData.jcell_MAX_LONG_LENGTH)
(define (LongData.jsetstatic_MAX_LONG_LENGTH value) (set! LongData.jcell_MAX_LONG_LENGTH value))

(define (LongData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LongData.jnew_0)
  (define this (new LongData% [jclass "LongData"]))
  (LongData.jinit_0 this)
  this)



