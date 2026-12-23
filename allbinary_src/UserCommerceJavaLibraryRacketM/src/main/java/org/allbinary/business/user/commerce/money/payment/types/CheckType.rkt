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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CheckType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.CheckType")
    (field [f_types JR.null])))
(define (CheckType.jclassValue) CheckType%)
(JR.registerType "CheckType" CheckType%)

(define (CheckType.jinit_0 this)
    (set-field! f_types this (vector "Check" "Money Order" "Cashiers Check"))
    (let ()
      (let/ec jreturn (void))))
(define (CheckType.jnew_0)
  (define this (new CheckType% [jclass "CheckType"]))
  (CheckType.jinit_0 this)
  this)



