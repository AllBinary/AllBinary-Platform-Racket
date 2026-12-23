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
;; package org.allbinary.data.tables.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define InventoryEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface")
    (define/public (jm_getItem_1 _id)
      (raise (JR.newException "AbstractMethodError" "getItem")))
    (define/public (jm_getItems_1 _storeFrontInterface)
      (raise (JR.newException "AbstractMethodError" "getItems")))
    (define/public (jm_getWeight_1 _id)
      (raise (JR.newException "AbstractMethodError" "getWeight")))
    (define/public (jm_deleteWhere_2 _key _value)
      (raise (JR.newException "AbstractMethodError" "deleteWhere")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (InventoryEntityInterface.jclassValue) InventoryEntityInterface%)
(JR.registerType "InventoryEntityInterface" InventoryEntityInterface%)

(define (InventoryEntityInterface.jinit_0 this)
  (void))
(define (InventoryEntityInterface.jnew_0)
  (define this (new InventoryEntityInterface% [jclass "InventoryEntityInterface"]))
  (InventoryEntityInterface.jinit_0 this)
  this)



