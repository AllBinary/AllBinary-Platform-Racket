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
;; package org.allbinary.business.advertisement.product

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementProductInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.product.AdvertisementProductInterface")
    (define/public (jm_getType_0)
      (raise (JR.newException "AbstractMethodError" "getType")))
    (define/public (jm_getLink_0)
      (raise (JR.newException "AbstractMethodError" "getLink")))
    (define/public (jm_getNumber_0)
      (raise (JR.newException "AbstractMethodError" "getNumber")))
    (define/public (jm_getTwoDimensionalConstraint_0)
      (raise (JR.newException "AbstractMethodError" "getTwoDimensionalConstraint")))))
(define (AdvertisementProductInterface.jclassValue) AdvertisementProductInterface%)
(JR.registerType "AdvertisementProductInterface" AdvertisementProductInterface%)

(define (AdvertisementProductInterface.jinit_0 this)
  (void))
(define (AdvertisementProductInterface.jnew_0)
  (define this (new AdvertisementProductInterface% [jclass "AdvertisementProductInterface"]))
  (AdvertisementProductInterface.jinit_0 this)
  this)



