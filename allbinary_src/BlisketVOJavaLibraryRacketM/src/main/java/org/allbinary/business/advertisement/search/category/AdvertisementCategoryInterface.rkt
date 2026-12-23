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
;; package org.allbinary.business.advertisement.search.category

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementCategoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface")
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))))
(define (AdvertisementCategoryInterface.jclassValue) AdvertisementCategoryInterface%)
(JR.registerType "AdvertisementCategoryInterface" AdvertisementCategoryInterface%)

(define (AdvertisementCategoryInterface.jinit_0 this)
  (void))
(define (AdvertisementCategoryInterface.jnew_0)
  (define this (new AdvertisementCategoryInterface% [jclass "AdvertisementCategoryInterface"]))
  (AdvertisementCategoryInterface.jinit_0 this)
  this)



