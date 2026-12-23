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
;; package org.allbinary.data.tables.advertisement.areas

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define AdvertisementAreasEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityInterface")
    (define/public (jm_get_1 _storeName)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_get_2 _storeName _advertisementAreaName)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_delete_1 _value)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (AdvertisementAreasEntityInterface.jclassValue) AdvertisementAreasEntityInterface%)
(JR.registerType "AdvertisementAreasEntityInterface" AdvertisementAreasEntityInterface%)

(define (AdvertisementAreasEntityInterface.jinit_0 this)
  (void))
(define (AdvertisementAreasEntityInterface.jnew_0)
  (define this (new AdvertisementAreasEntityInterface% [jclass "AdvertisementAreasEntityInterface"]))
  (AdvertisementAreasEntityInterface.jinit_0 this)
  this)



