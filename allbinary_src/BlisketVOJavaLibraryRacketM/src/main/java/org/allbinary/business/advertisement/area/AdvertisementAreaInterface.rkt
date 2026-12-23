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
;; package org.allbinary.business.advertisement.area

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementAreaInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.area.AdvertisementAreaInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getStoreName_0)
      (raise (JR.newException "AbstractMethodError" "getStoreName")))
    (define/public (jm_getDescription_0)
      (raise (JR.newException "AbstractMethodError" "getDescription")))
    (define/public (jm_getConstraints_0)
      (raise (JR.newException "AbstractMethodError" "getConstraints")))
    (define/public (jm_getCampaign_0)
      (raise (JR.newException "AbstractMethodError" "getCampaign")))
    (define/public (jm_setName_1 _name)
      (raise (JR.newException "AbstractMethodError" "setName")))
    (define/public (jm_setStoreName_1 _storeName)
      (raise (JR.newException "AbstractMethodError" "setStoreName")))
    (define/public (jm_setDescription_1 _description)
      (raise (JR.newException "AbstractMethodError" "setDescription")))
    (define/public (jm_setConstraints_1 _advertisementConstraintsInterface)
      (raise (JR.newException "AbstractMethodError" "setConstraints")))
    (define/public (jm_setCampaign_1 _campaign)
      (raise (JR.newException "AbstractMethodError" "setCampaign")))))
(define (AdvertisementAreaInterface.jclassValue) AdvertisementAreaInterface%)
(JR.registerType "AdvertisementAreaInterface" AdvertisementAreaInterface%)

(define (AdvertisementAreaInterface.jinit_0 this)
  (void))
(define (AdvertisementAreaInterface.jnew_0)
  (define this (new AdvertisementAreaInterface% [jclass "AdvertisementAreaInterface"]))
  (AdvertisementAreaInterface.jinit_0 this)
  this)



