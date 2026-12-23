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
;; package org.allbinary.business.user.commerce.inventory.basket

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define BasketInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.basket.BasketInterface")
    (define/public (jm_addItem_2 _id _num)
      (raise (JR.newException "AbstractMethodError" "addItem")))
    (define/public (jm_removeItem_1 _id)
      (raise (JR.newException "AbstractMethodError" "removeItem")))
    (define/public (jm_adjustItem_2 _id _num)
      (raise (JR.newException "AbstractMethodError" "adjustItem")))
    (define/public (jm_getTotalWeight_0)
      (raise (JR.newException "AbstractMethodError" "getTotalWeight")))
    (define/public (jm_getNumberOfItems_0)
      (raise (JR.newException "AbstractMethodError" "getNumberOfItems")))
    (define/public (jm_getIds_0)
      (raise (JR.newException "AbstractMethodError" "getIds")))
    (define/public (jm_getItems_0)
      (raise (JR.newException "AbstractMethodError" "getItems")))
    (define/public (jm_getNumberOf_1 _product)
      (raise (JR.newException "AbstractMethodError" "getNumberOf")))
    (define/public (jm_getSubTotal_0)
      (raise (JR.newException "AbstractMethodError" "getSubTotal")))))
(define (BasketInterface.jclassValue) BasketInterface%)
(JR.registerType "BasketInterface" BasketInterface%)

(define (BasketInterface.jinit_0 this)
  (void))
(define (BasketInterface.jnew_0)
  (define this (new BasketInterface% [jclass "BasketInterface"]))
  (BasketInterface.jinit_0 this)
  this)



