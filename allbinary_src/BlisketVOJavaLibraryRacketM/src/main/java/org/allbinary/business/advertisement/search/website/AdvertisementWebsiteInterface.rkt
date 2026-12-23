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
;; package org.allbinary.business.advertisement.search.website

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementWebsiteInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface")
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))))
(define (AdvertisementWebsiteInterface.jclassValue) AdvertisementWebsiteInterface%)
(JR.registerType "AdvertisementWebsiteInterface" AdvertisementWebsiteInterface%)

(define (AdvertisementWebsiteInterface.jinit_0 this)
  (void))
(define (AdvertisementWebsiteInterface.jnew_0)
  (define this (new AdvertisementWebsiteInterface% [jclass "AdvertisementWebsiteInterface"]))
  (AdvertisementWebsiteInterface.jinit_0 this)
  this)



