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

(define OrderHistoryData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData")))
(define (OrderHistoryData.jclassValue) OrderHistoryData%)
(JR.registerType "OrderHistoryData" OrderHistoryData%)

(define OrderHistoryData.jcell_MAXIDLEN 'jnone)
(define (OrderHistoryData.jstatic_MAXIDLEN)
  (when (eq? OrderHistoryData.jcell_MAXIDLEN 'jnone) (set! OrderHistoryData.jcell_MAXIDLEN 19))
  OrderHistoryData.jcell_MAXIDLEN)
(define (OrderHistoryData.jsetstatic_MAXIDLEN value) (set! OrderHistoryData.jcell_MAXIDLEN value))

(define OrderHistoryData.jcell_DATEDELTA 'jnone)
(define (OrderHistoryData.jstatic_DATEDELTA)
  (when (eq? OrderHistoryData.jcell_DATEDELTA 'jnone) (set! OrderHistoryData.jcell_DATEDELTA "DATE_DELTA"))
  OrderHistoryData.jcell_DATEDELTA)
(define (OrderHistoryData.jsetstatic_DATEDELTA value) (set! OrderHistoryData.jcell_DATEDELTA value))

(define OrderHistoryData.jcell_DATETYPE 'jnone)
(define (OrderHistoryData.jstatic_DATETYPE)
  (when (eq? OrderHistoryData.jcell_DATETYPE 'jnone) (set! OrderHistoryData.jcell_DATETYPE "DATE_TYPE"))
  OrderHistoryData.jcell_DATETYPE)
(define (OrderHistoryData.jsetstatic_DATETYPE value) (set! OrderHistoryData.jcell_DATETYPE value))

(define OrderHistoryData.jcell_TYPELONG 'jnone)
(define (OrderHistoryData.jstatic_TYPELONG)
  (when (eq? OrderHistoryData.jcell_TYPELONG 'jnone) (set! OrderHistoryData.jcell_TYPELONG "TYPE_LONG"))
  OrderHistoryData.jcell_TYPELONG)
(define (OrderHistoryData.jsetstatic_TYPELONG value) (set! OrderHistoryData.jcell_TYPELONG value))

(define OrderHistoryData.jcell_TYPECAESAR 'jnone)
(define (OrderHistoryData.jstatic_TYPECAESAR)
  (when (eq? OrderHistoryData.jcell_TYPECAESAR 'jnone) (set! OrderHistoryData.jcell_TYPECAESAR "TYPE_CAESAR"))
  OrderHistoryData.jcell_TYPECAESAR)
(define (OrderHistoryData.jsetstatic_TYPECAESAR value) (set! OrderHistoryData.jcell_TYPECAESAR value))

(define OrderHistoryData.jcell_TODATE 'jnone)
(define (OrderHistoryData.jstatic_TODATE)
  (when (eq? OrderHistoryData.jcell_TODATE 'jnone) (set! OrderHistoryData.jcell_TODATE "TO_DATE"))
  OrderHistoryData.jcell_TODATE)
(define (OrderHistoryData.jsetstatic_TODATE value) (set! OrderHistoryData.jcell_TODATE value))

(define OrderHistoryData.jcell_FROMHOUR 'jnone)
(define (OrderHistoryData.jstatic_FROMHOUR)
  (when (eq? OrderHistoryData.jcell_FROMHOUR 'jnone) (set! OrderHistoryData.jcell_FROMHOUR "FROM_HOUR"))
  OrderHistoryData.jcell_FROMHOUR)
(define (OrderHistoryData.jsetstatic_FROMHOUR value) (set! OrderHistoryData.jcell_FROMHOUR value))

(define OrderHistoryData.jcell_FROMDAY 'jnone)
(define (OrderHistoryData.jstatic_FROMDAY)
  (when (eq? OrderHistoryData.jcell_FROMDAY 'jnone) (set! OrderHistoryData.jcell_FROMDAY "FROM_DAY"))
  OrderHistoryData.jcell_FROMDAY)
(define (OrderHistoryData.jsetstatic_FROMDAY value) (set! OrderHistoryData.jcell_FROMDAY value))

(define OrderHistoryData.jcell_FROMMONTH 'jnone)
(define (OrderHistoryData.jstatic_FROMMONTH)
  (when (eq? OrderHistoryData.jcell_FROMMONTH 'jnone) (set! OrderHistoryData.jcell_FROMMONTH "FROM_MONTH"))
  OrderHistoryData.jcell_FROMMONTH)
(define (OrderHistoryData.jsetstatic_FROMMONTH value) (set! OrderHistoryData.jcell_FROMMONTH value))

(define OrderHistoryData.jcell_FROMYEAR 'jnone)
(define (OrderHistoryData.jstatic_FROMYEAR)
  (when (eq? OrderHistoryData.jcell_FROMYEAR 'jnone) (set! OrderHistoryData.jcell_FROMYEAR "FROM_YEAR"))
  OrderHistoryData.jcell_FROMYEAR)
(define (OrderHistoryData.jsetstatic_FROMYEAR value) (set! OrderHistoryData.jcell_FROMYEAR value))

(define OrderHistoryData.jcell_TOHOUR 'jnone)
(define (OrderHistoryData.jstatic_TOHOUR)
  (when (eq? OrderHistoryData.jcell_TOHOUR 'jnone) (set! OrderHistoryData.jcell_TOHOUR "TO_HOUR"))
  OrderHistoryData.jcell_TOHOUR)
(define (OrderHistoryData.jsetstatic_TOHOUR value) (set! OrderHistoryData.jcell_TOHOUR value))

(define OrderHistoryData.jcell_TODAY 'jnone)
(define (OrderHistoryData.jstatic_TODAY)
  (when (eq? OrderHistoryData.jcell_TODAY 'jnone) (set! OrderHistoryData.jcell_TODAY "TO_DAY"))
  OrderHistoryData.jcell_TODAY)
(define (OrderHistoryData.jsetstatic_TODAY value) (set! OrderHistoryData.jcell_TODAY value))

(define OrderHistoryData.jcell_TOMONTH 'jnone)
(define (OrderHistoryData.jstatic_TOMONTH)
  (when (eq? OrderHistoryData.jcell_TOMONTH 'jnone) (set! OrderHistoryData.jcell_TOMONTH "TO_MONTH"))
  OrderHistoryData.jcell_TOMONTH)
(define (OrderHistoryData.jsetstatic_TOMONTH value) (set! OrderHistoryData.jcell_TOMONTH value))

(define OrderHistoryData.jcell_TOYEAR 'jnone)
(define (OrderHistoryData.jstatic_TOYEAR)
  (when (eq? OrderHistoryData.jcell_TOYEAR 'jnone) (set! OrderHistoryData.jcell_TOYEAR "TO_YEAR"))
  OrderHistoryData.jcell_TOYEAR)
(define (OrderHistoryData.jsetstatic_TOYEAR value) (set! OrderHistoryData.jcell_TOYEAR value))

(define OrderHistoryData.jcell_ORDERHISTORY 'jnone)
(define (OrderHistoryData.jstatic_ORDERHISTORY)
  (when (eq? OrderHistoryData.jcell_ORDERHISTORY 'jnone) (set! OrderHistoryData.jcell_ORDERHISTORY "ORDERHISTORY"))
  OrderHistoryData.jcell_ORDERHISTORY)
(define (OrderHistoryData.jsetstatic_ORDERHISTORY value) (set! OrderHistoryData.jcell_ORDERHISTORY value))

(define OrderHistoryData.jcell_SHIPPEDDATE 'jnone)
(define (OrderHistoryData.jstatic_SHIPPEDDATE)
  (when (eq? OrderHistoryData.jcell_SHIPPEDDATE 'jnone) (set! OrderHistoryData.jcell_SHIPPEDDATE "ORDERHISTORY_SHIPPED_DATE"))
  OrderHistoryData.jcell_SHIPPEDDATE)
(define (OrderHistoryData.jsetstatic_SHIPPEDDATE value) (set! OrderHistoryData.jcell_SHIPPEDDATE value))

(define OrderHistoryData.jcell_ORDERDATE 'jnone)
(define (OrderHistoryData.jstatic_ORDERDATE)
  (when (eq? OrderHistoryData.jcell_ORDERDATE 'jnone) (set! OrderHistoryData.jcell_ORDERDATE "ORDERHISTORY_ORDER_DATE"))
  OrderHistoryData.jcell_ORDERDATE)
(define (OrderHistoryData.jsetstatic_ORDERDATE value) (set! OrderHistoryData.jcell_ORDERDATE value))

(define OrderHistoryData.jcell_TRANSDATE 'jnone)
(define (OrderHistoryData.jstatic_TRANSDATE)
  (when (eq? OrderHistoryData.jcell_TRANSDATE 'jnone) (set! OrderHistoryData.jcell_TRANSDATE "ORDERHISTORY_TRANS_DATE"))
  OrderHistoryData.jcell_TRANSDATE)
(define (OrderHistoryData.jsetstatic_TRANSDATE value) (set! OrderHistoryData.jcell_TRANSDATE value))

(define OrderHistoryData.jcell_CANCELDATE 'jnone)
(define (OrderHistoryData.jstatic_CANCELDATE)
  (when (eq? OrderHistoryData.jcell_CANCELDATE 'jnone) (set! OrderHistoryData.jcell_CANCELDATE "ORDERHISTORY_CANCEL_DATE"))
  OrderHistoryData.jcell_CANCELDATE)
(define (OrderHistoryData.jsetstatic_CANCELDATE value) (set! OrderHistoryData.jcell_CANCELDATE value))

(define OrderHistoryData.jcell_SHIPPEDDATEFORMATTED 'jnone)
(define (OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED)
  (when (eq? OrderHistoryData.jcell_SHIPPEDDATEFORMATTED 'jnone) (set! OrderHistoryData.jcell_SHIPPEDDATEFORMATTED "ORDERHISTORY_SHIPPED_DATE_FORMATTED"))
  OrderHistoryData.jcell_SHIPPEDDATEFORMATTED)
(define (OrderHistoryData.jsetstatic_SHIPPEDDATEFORMATTED value) (set! OrderHistoryData.jcell_SHIPPEDDATEFORMATTED value))

(define OrderHistoryData.jcell_ORDERDATEFORMATTED 'jnone)
(define (OrderHistoryData.jstatic_ORDERDATEFORMATTED)
  (when (eq? OrderHistoryData.jcell_ORDERDATEFORMATTED 'jnone) (set! OrderHistoryData.jcell_ORDERDATEFORMATTED "ORDERHISTORY_ORDER_DATE_FORMATTED"))
  OrderHistoryData.jcell_ORDERDATEFORMATTED)
(define (OrderHistoryData.jsetstatic_ORDERDATEFORMATTED value) (set! OrderHistoryData.jcell_ORDERDATEFORMATTED value))

(define OrderHistoryData.jcell_TRANSDATEFORMATTED 'jnone)
(define (OrderHistoryData.jstatic_TRANSDATEFORMATTED)
  (when (eq? OrderHistoryData.jcell_TRANSDATEFORMATTED 'jnone) (set! OrderHistoryData.jcell_TRANSDATEFORMATTED "ORDERHISTORY_TRANS_DATE_FORMATTED"))
  OrderHistoryData.jcell_TRANSDATEFORMATTED)
(define (OrderHistoryData.jsetstatic_TRANSDATEFORMATTED value) (set! OrderHistoryData.jcell_TRANSDATEFORMATTED value))

(define OrderHistoryData.jcell_CANCELDATEFORMATTED 'jnone)
(define (OrderHistoryData.jstatic_CANCELDATEFORMATTED)
  (when (eq? OrderHistoryData.jcell_CANCELDATEFORMATTED 'jnone) (set! OrderHistoryData.jcell_CANCELDATEFORMATTED "ORDERHISTORY_CANCEL_DATE_FORMATTED"))
  OrderHistoryData.jcell_CANCELDATEFORMATTED)
(define (OrderHistoryData.jsetstatic_CANCELDATEFORMATTED value) (set! OrderHistoryData.jcell_CANCELDATEFORMATTED value))

(define OrderHistoryData.jcell_SUBTOTAL 'jnone)
(define (OrderHistoryData.jstatic_SUBTOTAL)
  (when (eq? OrderHistoryData.jcell_SUBTOTAL 'jnone) (set! OrderHistoryData.jcell_SUBTOTAL "ORDERHISTORY_SUB_TOTAL"))
  OrderHistoryData.jcell_SUBTOTAL)
(define (OrderHistoryData.jsetstatic_SUBTOTAL value) (set! OrderHistoryData.jcell_SUBTOTAL value))

(define OrderHistoryData.jcell_SHIPPINGCOST 'jnone)
(define (OrderHistoryData.jstatic_SHIPPINGCOST)
  (when (eq? OrderHistoryData.jcell_SHIPPINGCOST 'jnone) (set! OrderHistoryData.jcell_SHIPPINGCOST "ORDERHISTORY_SHIPPING_COST"))
  OrderHistoryData.jcell_SHIPPINGCOST)
(define (OrderHistoryData.jsetstatic_SHIPPINGCOST value) (set! OrderHistoryData.jcell_SHIPPINGCOST value))

(define OrderHistoryData.jcell_TAX 'jnone)
(define (OrderHistoryData.jstatic_TAX)
  (when (eq? OrderHistoryData.jcell_TAX 'jnone) (set! OrderHistoryData.jcell_TAX "ORDERHISTORY_TAX"))
  OrderHistoryData.jcell_TAX)
(define (OrderHistoryData.jsetstatic_TAX value) (set! OrderHistoryData.jcell_TAX value))

(define OrderHistoryData.jcell_TOTAL 'jnone)
(define (OrderHistoryData.jstatic_TOTAL)
  (when (eq? OrderHistoryData.jcell_TOTAL 'jnone) (set! OrderHistoryData.jcell_TOTAL "ORDERHISTORY_TOTAL"))
  OrderHistoryData.jcell_TOTAL)
(define (OrderHistoryData.jsetstatic_TOTAL value) (set! OrderHistoryData.jcell_TOTAL value))

(define OrderHistoryData.jcell_CANCELINFO 'jnone)
(define (OrderHistoryData.jstatic_CANCELINFO)
  (when (eq? OrderHistoryData.jcell_CANCELINFO 'jnone) (set! OrderHistoryData.jcell_CANCELINFO "ORDERHISTORY_CANCEL_INFO"))
  OrderHistoryData.jcell_CANCELINFO)
(define (OrderHistoryData.jsetstatic_CANCELINFO value) (set! OrderHistoryData.jcell_CANCELINFO value))

(define OrderHistoryData.jcell_CANCELTYPE 'jnone)
(define (OrderHistoryData.jstatic_CANCELTYPE)
  (when (eq? OrderHistoryData.jcell_CANCELTYPE 'jnone) (set! OrderHistoryData.jcell_CANCELTYPE "ORDERHISTORY_CANCEL_TYPE"))
  OrderHistoryData.jcell_CANCELTYPE)
(define (OrderHistoryData.jsetstatic_CANCELTYPE value) (set! OrderHistoryData.jcell_CANCELTYPE value))

(define OrderHistoryData.jcell_STATUS 'jnone)
(define (OrderHistoryData.jstatic_STATUS)
  (when (eq? OrderHistoryData.jcell_STATUS 'jnone) (set! OrderHistoryData.jcell_STATUS "ORDERHISTORY_STATUS"))
  OrderHistoryData.jcell_STATUS)
(define (OrderHistoryData.jsetstatic_STATUS value) (set! OrderHistoryData.jcell_STATUS value))

(define OrderHistoryData.jcell_PREPROCESSINGNAME 'jnone)
(define (OrderHistoryData.jstatic_PREPROCESSINGNAME)
  (when (eq? OrderHistoryData.jcell_PREPROCESSINGNAME 'jnone) (set! OrderHistoryData.jcell_PREPROCESSINGNAME "PREPROCESSING"))
  OrderHistoryData.jcell_PREPROCESSINGNAME)
(define (OrderHistoryData.jsetstatic_PREPROCESSINGNAME value) (set! OrderHistoryData.jcell_PREPROCESSINGNAME value))

(define OrderHistoryData.jcell_PROCESSINGNAME 'jnone)
(define (OrderHistoryData.jstatic_PROCESSINGNAME)
  (when (eq? OrderHistoryData.jcell_PROCESSINGNAME 'jnone) (set! OrderHistoryData.jcell_PROCESSINGNAME "PROCESSING"))
  OrderHistoryData.jcell_PROCESSINGNAME)
(define (OrderHistoryData.jsetstatic_PROCESSINGNAME value) (set! OrderHistoryData.jcell_PROCESSINGNAME value))

(define OrderHistoryData.jcell_CANCELLEDNAME 'jnone)
(define (OrderHistoryData.jstatic_CANCELLEDNAME)
  (when (eq? OrderHistoryData.jcell_CANCELLEDNAME 'jnone) (set! OrderHistoryData.jcell_CANCELLEDNAME "CANCELLED"))
  OrderHistoryData.jcell_CANCELLEDNAME)
(define (OrderHistoryData.jsetstatic_CANCELLEDNAME value) (set! OrderHistoryData.jcell_CANCELLEDNAME value))

(define OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME 'jnone)
(define (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME)
  (when (eq? OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME 'jnone) (set! OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME "PARTIALLYSHIPPED"))
  OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME)
(define (OrderHistoryData.jsetstatic_PARTIALLYSHIPPEDNAME value) (set! OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME value))

(define OrderHistoryData.jcell_SHIPPEDNAME 'jnone)
(define (OrderHistoryData.jstatic_SHIPPEDNAME)
  (when (eq? OrderHistoryData.jcell_SHIPPEDNAME 'jnone) (set! OrderHistoryData.jcell_SHIPPEDNAME "SHIPPED"))
  OrderHistoryData.jcell_SHIPPEDNAME)
(define (OrderHistoryData.jsetstatic_SHIPPEDNAME value) (set! OrderHistoryData.jcell_SHIPPEDNAME value))

(define OrderHistoryData.jcell_PREPROCESSING 'jnone)
(define (OrderHistoryData.jstatic_PREPROCESSING)
  (when (eq? OrderHistoryData.jcell_PREPROCESSING 'jnone) (set! OrderHistoryData.jcell_PREPROCESSING "Order Preprocessing"))
  OrderHistoryData.jcell_PREPROCESSING)
(define (OrderHistoryData.jsetstatic_PREPROCESSING value) (set! OrderHistoryData.jcell_PREPROCESSING value))

(define OrderHistoryData.jcell_PROCESSING 'jnone)
(define (OrderHistoryData.jstatic_PROCESSING)
  (when (eq? OrderHistoryData.jcell_PROCESSING 'jnone) (set! OrderHistoryData.jcell_PROCESSING "Order Processing"))
  OrderHistoryData.jcell_PROCESSING)
(define (OrderHistoryData.jsetstatic_PROCESSING value) (set! OrderHistoryData.jcell_PROCESSING value))

(define OrderHistoryData.jcell_CANCELLED 'jnone)
(define (OrderHistoryData.jstatic_CANCELLED)
  (when (eq? OrderHistoryData.jcell_CANCELLED 'jnone) (set! OrderHistoryData.jcell_CANCELLED "Order Cancelled"))
  OrderHistoryData.jcell_CANCELLED)
(define (OrderHistoryData.jsetstatic_CANCELLED value) (set! OrderHistoryData.jcell_CANCELLED value))

(define OrderHistoryData.jcell_PARTIALLYSHIPPED 'jnone)
(define (OrderHistoryData.jstatic_PARTIALLYSHIPPED)
  (when (eq? OrderHistoryData.jcell_PARTIALLYSHIPPED 'jnone) (set! OrderHistoryData.jcell_PARTIALLYSHIPPED "Order Partially Shipped"))
  OrderHistoryData.jcell_PARTIALLYSHIPPED)
(define (OrderHistoryData.jsetstatic_PARTIALLYSHIPPED value) (set! OrderHistoryData.jcell_PARTIALLYSHIPPED value))

(define OrderHistoryData.jcell_SHIPPED 'jnone)
(define (OrderHistoryData.jstatic_SHIPPED)
  (when (eq? OrderHistoryData.jcell_SHIPPED 'jnone) (set! OrderHistoryData.jcell_SHIPPED "Order Shipped"))
  OrderHistoryData.jcell_SHIPPED)
(define (OrderHistoryData.jsetstatic_SHIPPED value) (set! OrderHistoryData.jcell_SHIPPED value))

(define OrderHistoryData.jcell_SETSTATUS 'jnone)
(define (OrderHistoryData.jstatic_SETSTATUS)
  (when (eq? OrderHistoryData.jcell_SETSTATUS 'jnone) (set! OrderHistoryData.jcell_SETSTATUS "Set Status"))
  OrderHistoryData.jcell_SETSTATUS)
(define (OrderHistoryData.jsetstatic_SETSTATUS value) (set! OrderHistoryData.jcell_SETSTATUS value))

(define (OrderHistoryData.jinit_0 this)
  (void))
(define (OrderHistoryData.jnew_0)
  (define this (new OrderHistoryData% [jclass "OrderHistoryData"]))
  (OrderHistoryData.jinit_0 this)
  this)



