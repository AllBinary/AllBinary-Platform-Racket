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

(define AdvertisementAreaConstraintsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface")
    (define/public (jm_getDisplayInBrowserContraints_0)
      (raise (JR.newException "AbstractMethodError" "getDisplayInBrowserContraints")))
    (define/public (jm_getTwoDimensionContraints_0)
      (raise (JR.newException "AbstractMethodError" "getTwoDimensionContraints")))))
(define (AdvertisementAreaConstraintsInterface.jclassValue) AdvertisementAreaConstraintsInterface%)
(JR.registerType "AdvertisementAreaConstraintsInterface" AdvertisementAreaConstraintsInterface%)

(define (AdvertisementAreaConstraintsInterface.jinit_0 this)
  (void))
(define (AdvertisementAreaConstraintsInterface.jnew_0)
  (define this (new AdvertisementAreaConstraintsInterface% [jclass "AdvertisementAreaConstraintsInterface"]))
  (AdvertisementAreaConstraintsInterface.jinit_0 this)
  this)



