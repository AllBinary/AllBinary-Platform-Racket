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
;; package org.allbinary.init.crypt.jcehelper

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CryptInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.init.crypt.jcehelper.CryptInterface")
    (define/public (jm_encrypt_1 _array)
      (raise (JR.newException "AbstractMethodError" "encrypt")))
    (define/public (jm_decrypt_1 _array)
      (raise (JR.newException "AbstractMethodError" "decrypt")))))
(define (CryptInterface.jclassValue) CryptInterface%)
(JR.registerType "CryptInterface" CryptInterface%)

(define (CryptInterface.jinit_0 this)
  (void))
(define (CryptInterface.jnew_0)
  (define this (new CryptInterface% [jclass "CryptInterface"]))
  (CryptInterface.jinit_0 this)
  this)



