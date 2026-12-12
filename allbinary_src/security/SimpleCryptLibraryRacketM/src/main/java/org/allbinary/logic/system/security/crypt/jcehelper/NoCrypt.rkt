#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.logic.system.security.crypt.jcehelper

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/init/crypt/jcehelper/CryptInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/init/crypt/jcehelper/CryptInterface.rkt"))

(define NoCrypt%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt")
    (define/public (jm_encrypt_1 _array)
    (let ()
      (let/ec jreturn
        (jreturn _array))))
    (define/public (jm_decrypt_1 _array)
    (let ()
      (let/ec jreturn
        (jreturn _array))))))
(define (NoCrypt.jclassValue) NoCrypt%)
(JR.registerType "NoCrypt" NoCrypt%)

(define (NoCrypt.jinit_0 this)
  (void))
(define (NoCrypt.jnew_0)
  (define this (new NoCrypt% [jclass "NoCrypt"]))
  (NoCrypt.jinit_0 this)
  this)



