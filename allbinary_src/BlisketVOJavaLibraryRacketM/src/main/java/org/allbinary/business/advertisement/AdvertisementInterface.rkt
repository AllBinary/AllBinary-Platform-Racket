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
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.AdvertisementInterface")
    (define/public (jm_getArtist_0)
      (raise (JR.newException "AbstractMethodError" "getArtist")))
    (define/public (jm_getArtistLink_0)
      (raise (JR.newException "AbstractMethodError" "getArtistLink")))
    (define/public (jm_getTitle_0)
      (raise (JR.newException "AbstractMethodError" "getTitle")))
    (define/public (jm_getDateAdded_0)
      (raise (JR.newException "AbstractMethodError" "getDateAdded")))
    (define/public (jm_getDirectory_0)
      (raise (JR.newException "AbstractMethodError" "getDirectory")))
    (define/public (jm_getFramedLink_0)
      (raise (JR.newException "AbstractMethodError" "getFramedLink")))
    (define/public (jm_getListPrice_0)
      (raise (JR.newException "AbstractMethodError" "getListPrice")))
    (define/public (jm_getOurPrice_0)
      (raise (JR.newException "AbstractMethodError" "getOurPrice")))
    (define/public (jm_getRank_0)
      (raise (JR.newException "AbstractMethodError" "getRank")))
    (define/public (jm_getImage_0)
      (raise (JR.newException "AbstractMethodError" "getImage")))
    (define/public (jm_getProduct_0)
      (raise (JR.newException "AbstractMethodError" "getProduct")))
    (define/public (jm_getThumbnail_0)
      (raise (JR.newException "AbstractMethodError" "getThumbnail")))
    (define/public (jm_getDisplayInBrowserContraintsInterface_0)
      (raise (JR.newException "AbstractMethodError" "getDisplayInBrowserContraintsInterface")))
    (define/public (jm_setArtist_1 _artist)
      (raise (JR.newException "AbstractMethodError" "setArtist")))
    (define/public (jm_setArtistLink_1 _artistLink)
      (raise (JR.newException "AbstractMethodError" "setArtistLink")))
    (define/public (jm_setTitle_1 _title)
      (raise (JR.newException "AbstractMethodError" "setTitle")))
    (define/public (jm_setDateAdded_1 _dateAdded)
      (raise (JR.newException "AbstractMethodError" "setDateAdded")))
    (define/public (jm_setDirectory_1 _directory)
      (raise (JR.newException "AbstractMethodError" "setDirectory")))
    (define/public (jm_setFramedLink_1 _framedLink)
      (raise (JR.newException "AbstractMethodError" "setFramedLink")))
    (define/public (jm_setRank_1 _rank)
      (raise (JR.newException "AbstractMethodError" "setRank")))
    (define/public (jm_setImage_1 _AdvertisementImageInterface)
      (raise (JR.newException "AbstractMethodError" "setImage")))
    (define/public (jm_setProduct_1 _AdvertisementProductInterface)
      (raise (JR.newException "AbstractMethodError" "setProduct")))
    (define/public (jm_setThumbnail_1 _AdvertisementThumbnailInterface)
      (raise (JR.newException "AbstractMethodError" "setThumbnail")))))
(define (AdvertisementInterface.jclassValue) AdvertisementInterface%)
(JR.registerType "AdvertisementInterface" AdvertisementInterface%)

(define (AdvertisementInterface.jinit_0 this)
  (void))
(define (AdvertisementInterface.jnew_0)
  (define this (new AdvertisementInterface% [jclass "AdvertisementInterface"]))
  (AdvertisementInterface.jinit_0 this)
  this)



