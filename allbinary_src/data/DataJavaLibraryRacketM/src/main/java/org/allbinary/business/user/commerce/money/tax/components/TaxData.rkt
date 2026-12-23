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
;; package org.allbinary.business.user.commerce.money.tax.components

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TaxData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.tax.components.TaxData")))
(define (TaxData.jclassValue) TaxData%)
(JR.registerType "TaxData" TaxData%)

(define TaxData.jcell_NAME 'jnone)
(define (TaxData.jstatic_NAME)
  (when (eq? TaxData.jcell_NAME 'jnone) (set! TaxData.jcell_NAME "TAX_NAME"))
  TaxData.jcell_NAME)
(define (TaxData.jsetstatic_NAME value) (set! TaxData.jcell_NAME value))

(define TaxData.jcell_RATE 'jnone)
(define (TaxData.jstatic_RATE)
  (when (eq? TaxData.jcell_RATE 'jnone) (set! TaxData.jcell_RATE "TAX_RATE"))
  TaxData.jcell_RATE)
(define (TaxData.jsetstatic_RATE value) (set! TaxData.jcell_RATE value))

(define (TaxData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TaxData.jnew_0)
  (define this (new TaxData% [jclass "TaxData"]))
  (TaxData.jinit_0 this)
  this)



