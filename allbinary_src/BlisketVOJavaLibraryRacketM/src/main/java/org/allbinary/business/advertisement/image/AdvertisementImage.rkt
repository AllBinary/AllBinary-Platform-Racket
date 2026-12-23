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
  "../../../../../allbinary_java.rkt"
  "./AdvertisementImageInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementImageInterface.rkt"))

(define AdvertisementImage%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.image.AdvertisementImage")
    (field [f_imageFileName JR.null])
    (field [f_imageUrl JR.null])
    (field [f_constraint JR.null])
    (define/public (jm_getFileName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageFileName this)))))
    (define/public (jm_getUrl_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageUrl this)))))
    (define/public (jm_getTwoDimensionalConstraint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_constraint this)))))))
(define (AdvertisementImage.jclassValue) AdvertisementImage%)
(JR.registerType "AdvertisementImage" AdvertisementImage%)

(define (AdvertisementImage.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementImage.jnew_0)
  (define this (new AdvertisementImage% [jclass "AdvertisementImage"]))
  (AdvertisementImage.jinit_0 this)
  this)



