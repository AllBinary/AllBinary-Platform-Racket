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
;; package org.allbinary.business.advertisement.affiliate.sales

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

(define AffiliateSales%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.affiliate.sales.AffiliateSales")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (AffiliateSales.jclassValue) AffiliateSales%)
(JR.registerType "AffiliateSales" AffiliateSales%)

(define (AffiliateSales.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AffiliateSales.jnew_0)
  (define this (new AffiliateSales% [jclass "AffiliateSales"]))
  (AffiliateSales.jinit_0 this)
  this)



