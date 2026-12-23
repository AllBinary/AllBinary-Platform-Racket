#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.logic.control.crypt.jcehelper

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AbCrypt%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.crypt.jcehelper.AbCrypt")
    (define/public (jm_encrypt_1 _array)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_decrypt_1 _array)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_mutilate_1 _array)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (AbCrypt.jclassValue) AbCrypt%)
(JR.registerType "AbCrypt" AbCrypt%)

(define (AbCrypt.jinit_2 this _algorithm _key)
    (let ()
      (let/ec jreturn (void))))
(define (AbCrypt.jnew_2 _algorithm _key)
  (define this (new AbCrypt% [jclass "AbCrypt"]))
  (AbCrypt.jinit_2 this _algorithm _key)
  this)



