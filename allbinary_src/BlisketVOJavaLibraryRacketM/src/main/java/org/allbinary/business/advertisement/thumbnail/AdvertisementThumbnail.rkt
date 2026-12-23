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
;; package org.allbinary.business.advertisement.thumbnail

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AdvertisementThumbnailInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementThumbnailInterface.rkt"))

(define AdvertisementThumbnail%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail")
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
(define (AdvertisementThumbnail.jclassValue) AdvertisementThumbnail%)
(JR.registerType "AdvertisementThumbnail" AdvertisementThumbnail%)

(define (AdvertisementThumbnail.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementThumbnail.jnew_0)
  (define this (new AdvertisementThumbnail% [jclass "AdvertisementThumbnail"]))
  (AdvertisementThumbnail.jinit_0 this)
  this)



