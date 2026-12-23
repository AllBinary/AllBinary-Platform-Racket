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
;; package org.allbinary.business.advertisement.search

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define AdvertisementSearchInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.search.AdvertisementSearchInterface")
    (define/public (jm_getWebSite_0)
      (raise (JR.newException "AbstractMethodError" "getWebSite")))
    (define/public (jm_getCategory_0)
      (raise (JR.newException "AbstractMethodError" "getCategory")))
    (define/public (jm_getSizeConstraints_0)
      (raise (JR.newException "AbstractMethodError" "getSizeConstraints")))
    (define/public (jm_getPricingConstraints_0)
      (raise (JR.newException "AbstractMethodError" "getPricingConstraints")))
    (define/public (jm_getPageNumber_0)
      (raise (JR.newException "AbstractMethodError" "getPageNumber")))
    (define/public (jm_getProductsPerPage_0)
      (raise (JR.newException "AbstractMethodError" "getProductsPerPage")))
    (define/public (jm_getSearchParams_0)
      (raise (JR.newException "AbstractMethodError" "getSearchParams")))
    (define/public (jm_setCategory_1 _advertisementCategoryInterface)
      (raise (JR.newException "AbstractMethodError" "setCategory")))
    (define/public (jm_setSizeConstraints_1 _twoDimensionConstraintsInterface)
      (raise (JR.newException "AbstractMethodError" "setSizeConstraints")))
    (define/public (jm_setPricingConstraints_1 _priceConstraintInterface)
      (raise (JR.newException "AbstractMethodError" "setPricingConstraints")))
    (define/public (jm_setPageNumber_1 _pageNumber)
      (raise (JR.newException "AbstractMethodError" "setPageNumber")))
    (define/public (jm_setProductsPerPage_1 _productsPerPage)
      (raise (JR.newException "AbstractMethodError" "setProductsPerPage")))
    (define/public (jm_setSearchParams_1 _columnAndKeywordHashMap)
      (raise (JR.newException "AbstractMethodError" "setSearchParams")))))
(define (AdvertisementSearchInterface.jclassValue) AdvertisementSearchInterface%)
(JR.registerType "AdvertisementSearchInterface" AdvertisementSearchInterface%)

(define (AdvertisementSearchInterface.jinit_0 this)
  (void))
(define (AdvertisementSearchInterface.jnew_0)
  (define this (new AdvertisementSearchInterface% [jclass "AdvertisementSearchInterface"]))
  (AdvertisementSearchInterface.jinit_0 this)
  this)



