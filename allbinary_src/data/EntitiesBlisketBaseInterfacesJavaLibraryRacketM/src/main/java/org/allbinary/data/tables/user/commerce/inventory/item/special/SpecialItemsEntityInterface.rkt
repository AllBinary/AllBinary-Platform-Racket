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
;; package org.allbinary.data.tables.user.commerce.inventory.item.special

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define SpecialItemsEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntityInterface")
    (define/public (jm_delete_1 _value)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (SpecialItemsEntityInterface.jclassValue) SpecialItemsEntityInterface%)
(JR.registerType "SpecialItemsEntityInterface" SpecialItemsEntityInterface%)

(define (SpecialItemsEntityInterface.jinit_0 this)
  (void))
(define (SpecialItemsEntityInterface.jnew_0)
  (define this (new SpecialItemsEntityInterface% [jclass "SpecialItemsEntityInterface"]))
  (SpecialItemsEntityInterface.jinit_0 this)
  this)



