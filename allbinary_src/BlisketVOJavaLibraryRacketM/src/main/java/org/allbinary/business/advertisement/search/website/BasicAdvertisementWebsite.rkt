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
  "../../../../../../allbinary_java.rkt"
  "./AdvertisementWebsiteInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementWebsiteInterface.rkt"))

(define BasicAdvertisementWebsite%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.search.website.BasicAdvertisementWebsite")
    (field [f_websiteId JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_websiteId this)))))))
(define (BasicAdvertisementWebsite.jclassValue) BasicAdvertisementWebsite%)
(JR.registerType "BasicAdvertisementWebsite" BasicAdvertisementWebsite%)

(define (BasicAdvertisementWebsite.jinit_1 this _websiteId)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_websiteId this _websiteId))))
(define (BasicAdvertisementWebsite.jnew_1 _websiteId)
  (define this (new BasicAdvertisementWebsite% [jclass "BasicAdvertisementWebsite"]))
  (BasicAdvertisementWebsite.jinit_1 this _websiteId)
  this)



