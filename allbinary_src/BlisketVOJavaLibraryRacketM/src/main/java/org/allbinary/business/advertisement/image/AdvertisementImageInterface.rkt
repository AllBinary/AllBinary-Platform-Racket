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
;; package org.allbinary.business.advertisement.image

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementImageInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.image.AdvertisementImageInterface")
    (define/public (jm_getFileName_0)
      (raise (JR.newException "AbstractMethodError" "getFileName")))
    (define/public (jm_getUrl_0)
      (raise (JR.newException "AbstractMethodError" "getUrl")))
    (define/public (jm_getTwoDimensionalConstraint_0)
      (raise (JR.newException "AbstractMethodError" "getTwoDimensionalConstraint")))))
(define (AdvertisementImageInterface.jclassValue) AdvertisementImageInterface%)
(JR.registerType "AdvertisementImageInterface" AdvertisementImageInterface%)

(define (AdvertisementImageInterface.jinit_0 this)
  (void))
(define (AdvertisementImageInterface.jnew_0)
  (define this (new AdvertisementImageInterface% [jclass "AdvertisementImageInterface"]))
  (AdvertisementImageInterface.jinit_0 this)
  this)



