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
;; package org.allbinary.business.installer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define Portion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.Portion")
    (field [f_current JR.null])
    (field [f_total JR.null])
    (define/public (jm_getCurrent_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_current this)))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_total this)))))))
(define (Portion.jclassValue) Portion%)
(JR.registerType "Portion" Portion%)

(define (Portion.jinit_1 this _hashMap)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_current this (JR.send _hashMap jm_get_1 "current"))
        (JR.set-field! f_total this (JR.send _hashMap jm_get_1 "total")))))
(define (Portion.jnew_1 _hashMap)
  (define this (new Portion% [jclass "Portion"]))
  (Portion.jinit_1 this _hashMap)
  this)



