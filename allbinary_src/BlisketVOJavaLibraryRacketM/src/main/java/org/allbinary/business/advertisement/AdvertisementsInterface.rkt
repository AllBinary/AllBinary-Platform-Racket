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

(define AdvertisementsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.AdvertisementsInterface")
    (define/public (jm_add_1 _advertisementInterface)
      (raise (JR.newException "AbstractMethodError" "add")))
    (define/public (jm_get_1 _index)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_getCurrentPageNum_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentPageNum")))
    (define/public (jm_getErrorDescription_0)
      (raise (JR.newException "AbstractMethodError" "getErrorDescription")))
    (define/public (jm_getErrorNum_0)
      (raise (JR.newException "AbstractMethodError" "getErrorNum")))
    (define/public (jm_getNumberOfPosters_0)
      (raise (JR.newException "AbstractMethodError" "getNumberOfPosters")))
    (define/public (jm_getNumberOfProductsInPage_0)
      (raise (JR.newException "AbstractMethodError" "getNumberOfProductsInPage")))
    (define/public (jm_getStatusCode_0)
      (raise (JR.newException "AbstractMethodError" "getStatusCode")))
    (define/public (jm_getTotalNumberOfProducts_0)
      (raise (JR.newException "AbstractMethodError" "getTotalNumberOfProducts")))
    (define/public (jm_isSearchValid_0)
      (raise (JR.newException "AbstractMethodError" "isSearchValid")))
    (define/public (jm_setCurrentPageNum_1 _currentPageNum)
      (raise (JR.newException "AbstractMethodError" "setCurrentPageNum")))
    (define/public (jm_setErrorDescription_1 _errorDescription)
      (raise (JR.newException "AbstractMethodError" "setErrorDescription")))
    (define/public (jm_setErrorNum_1 _errorNum)
      (raise (JR.newException "AbstractMethodError" "setErrorNum")))
    (define/public (jm_setNumberOfProductsInPage_1 _numberOfProductsInPage)
      (raise (JR.newException "AbstractMethodError" "setNumberOfProductsInPage")))
    (define/public (jm_setStatusCode_1 _statusCode)
      (raise (JR.newException "AbstractMethodError" "setStatusCode")))
    (define/public (jm_setTotalNumberOfProducts_1 _totalNumberOfProducts)
      (raise (JR.newException "AbstractMethodError" "setTotalNumberOfProducts")))
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))))
(define (AdvertisementsInterface.jclassValue) AdvertisementsInterface%)
(JR.registerType "AdvertisementsInterface" AdvertisementsInterface%)

(define (AdvertisementsInterface.jinit_0 this)
  (void))
(define (AdvertisementsInterface.jnew_0)
  (define this (new AdvertisementsInterface% [jclass "AdvertisementsInterface"]))
  (AdvertisementsInterface.jinit_0 this)
  this)



