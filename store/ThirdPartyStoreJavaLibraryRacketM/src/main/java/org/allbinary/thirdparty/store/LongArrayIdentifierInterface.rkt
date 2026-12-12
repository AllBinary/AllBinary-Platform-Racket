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
;; package org.allbinary.thirdparty.store

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LongArrayIdentifierInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thirdparty.store.LongArrayIdentifierInterface")
    (define/public (jm_getLongArrayIdentifier_0)
      (raise (JR.newException "AbstractMethodError" "getLongArrayIdentifier")))))
(define (LongArrayIdentifierInterface.jclassValue) LongArrayIdentifierInterface%)
(JR.registerType "LongArrayIdentifierInterface" LongArrayIdentifierInterface%)

(define (LongArrayIdentifierInterface.jinit_0 this)
  (void))
(define (LongArrayIdentifierInterface.jnew_0)
  (define this (new LongArrayIdentifierInterface% [jclass "LongArrayIdentifierInterface"]))
  (LongArrayIdentifierInterface.jinit_0 this)
  this)



