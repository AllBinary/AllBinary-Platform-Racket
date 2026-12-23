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
;; package org.allbinary.business.user.commerce.inventory.order

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OrderData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderData")))
(define (OrderData.jclassValue) OrderData%)
(JR.registerType "OrderData" OrderData%)

(define OrderData.jcell_ORDERS 'jnone)
(define (OrderData.jstatic_ORDERS)
  (when (eq? OrderData.jcell_ORDERS 'jnone) (set! OrderData.jcell_ORDERS "ORDERS"))
  OrderData.jcell_ORDERS)
(define (OrderData.jsetstatic_ORDERS value) (set! OrderData.jcell_ORDERS value))

(define OrderData.jcell_ORDER 'jnone)
(define (OrderData.jstatic_ORDER)
  (when (eq? OrderData.jcell_ORDER 'jnone) (set! OrderData.jcell_ORDER "ORDER"))
  OrderData.jcell_ORDER)
(define (OrderData.jsetstatic_ORDER value) (set! OrderData.jcell_ORDER value))

(define OrderData.jcell_ID 'jnone)
(define (OrderData.jstatic_ID)
  (when (eq? OrderData.jcell_ID 'jnone) (set! OrderData.jcell_ID "ORDER_ID"))
  OrderData.jcell_ID)
(define (OrderData.jsetstatic_ID value) (set! OrderData.jcell_ID value))

(define OrderData.jcell_CUSTOMERCOMMENT 'jnone)
(define (OrderData.jstatic_CUSTOMERCOMMENT)
  (when (eq? OrderData.jcell_CUSTOMERCOMMENT 'jnone) (set! OrderData.jcell_CUSTOMERCOMMENT "ORDER_CUSTOMER_COMMENT"))
  OrderData.jcell_CUSTOMERCOMMENT)
(define (OrderData.jsetstatic_CUSTOMERCOMMENT value) (set! OrderData.jcell_CUSTOMERCOMMENT value))

(define OrderData.jcell_CUSTOMERCANCELCOMMENT 'jnone)
(define (OrderData.jstatic_CUSTOMERCANCELCOMMENT)
  (when (eq? OrderData.jcell_CUSTOMERCANCELCOMMENT 'jnone) (set! OrderData.jcell_CUSTOMERCANCELCOMMENT "ORDER_CUSTOMER_CANCEL_COMMENT"))
  OrderData.jcell_CUSTOMERCANCELCOMMENT)
(define (OrderData.jsetstatic_CUSTOMERCANCELCOMMENT value) (set! OrderData.jcell_CUSTOMERCANCELCOMMENT value))

(define OrderData.jcell_STORECOMMENT 'jnone)
(define (OrderData.jstatic_STORECOMMENT)
  (when (eq? OrderData.jcell_STORECOMMENT 'jnone) (set! OrderData.jcell_STORECOMMENT "ORDER_STORE_COMMENT"))
  OrderData.jcell_STORECOMMENT)
(define (OrderData.jsetstatic_STORECOMMENT value) (set! OrderData.jcell_STORECOMMENT value))

(define OrderData.jcell_STORECANCELCOMMENT 'jnone)
(define (OrderData.jstatic_STORECANCELCOMMENT)
  (when (eq? OrderData.jcell_STORECANCELCOMMENT 'jnone) (set! OrderData.jcell_STORECANCELCOMMENT "ORDER_STORE_CANCEL_COMMENT"))
  OrderData.jcell_STORECANCELCOMMENT)
(define (OrderData.jsetstatic_STORECANCELCOMMENT value) (set! OrderData.jcell_STORECANCELCOMMENT value))

(define (OrderData.jinit_0 this)
  (void))
(define (OrderData.jnew_0)
  (define this (new OrderData% [jclass "OrderData"]))
  (OrderData.jinit_0 this)
  this)



