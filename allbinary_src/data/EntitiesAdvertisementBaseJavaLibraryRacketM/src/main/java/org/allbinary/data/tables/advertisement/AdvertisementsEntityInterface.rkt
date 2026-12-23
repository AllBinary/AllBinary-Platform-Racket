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
;; package org.allbinary.data.tables.advertisement

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define AdvertisementsEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.AdvertisementsEntityInterface")
    (define/public (jm_delete_1 _value)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (AdvertisementsEntityInterface.jclassValue) AdvertisementsEntityInterface%)
(JR.registerType "AdvertisementsEntityInterface" AdvertisementsEntityInterface%)

(define (AdvertisementsEntityInterface.jinit_0 this)
  (void))
(define (AdvertisementsEntityInterface.jnew_0)
  (define this (new AdvertisementsEntityInterface% [jclass "AdvertisementsEntityInterface"]))
  (AdvertisementsEntityInterface.jinit_0 this)
  this)



