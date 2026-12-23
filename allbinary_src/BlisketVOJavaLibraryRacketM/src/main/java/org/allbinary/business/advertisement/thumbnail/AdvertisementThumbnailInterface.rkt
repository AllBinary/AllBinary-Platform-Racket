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
  "../../../../../org/allbinary/business/advertisement/image/AdvertisementImageInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/business/advertisement/image/AdvertisementImageInterface.rkt"))

(define AdvertisementThumbnailInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface")))
(define (AdvertisementThumbnailInterface.jclassValue) AdvertisementThumbnailInterface%)
(JR.registerType "AdvertisementThumbnailInterface" AdvertisementThumbnailInterface%)

(define (AdvertisementThumbnailInterface.jinit_0 this)
  (void))
(define (AdvertisementThumbnailInterface.jnew_0)
  (define this (new AdvertisementThumbnailInterface% [jclass "AdvertisementThumbnailInterface"]))
  (AdvertisementThumbnailInterface.jinit_0 this)
  this)



