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
  "../../../../../allbinary_java.rkt"
  "./AdvertisementProductInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementProductInterface.rkt"))

(define AdvertisementProduct%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.product.AdvertisementProduct")
    (field [f_type JR.null])
    (field [f_link JR.null])
    (field [f_number 0])
    (field [f_constraint JR.null])
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/public (jm_getLink_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_link this)))))
    (define/public (jm_getNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_number this)))))
    (define/public (jm_getTwoDimensionalConstraint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_constraint this)))))))
(define (AdvertisementProduct.jclassValue) AdvertisementProduct%)
(JR.registerType "AdvertisementProduct" AdvertisementProduct%)

(define (AdvertisementProduct.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementProduct.jnew_0)
  (define this (new AdvertisementProduct% [jclass "AdvertisementProduct"]))
  (AdvertisementProduct.jinit_0 this)
  this)



