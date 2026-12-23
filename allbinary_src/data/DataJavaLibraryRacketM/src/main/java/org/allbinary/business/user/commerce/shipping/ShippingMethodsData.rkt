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
;; package org.allbinary.business.user.commerce.shipping

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ShippingMethodsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.ShippingMethodsData")))
(define (ShippingMethodsData.jclassValue) ShippingMethodsData%)
(JR.registerType "ShippingMethodsData" ShippingMethodsData%)

(define ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES 'jnone)
(define (ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES)
  (when (eq? ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES 'jnone) (set! ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES "SHIPPINGMETHODS_ORDERSUMMARIES"))
  ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES)
(define (ShippingMethodsData.jsetstatic_SHIPPINGMETHODSORDERSUMMARIES value) (set! ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES value))

(define ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY 'jnone)
(define (ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY)
  (when (eq? ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY 'jnone) (set! ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY "SHIPPINGMETHOD_ORDERSUMMARY"))
  ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY)
(define (ShippingMethodsData.jsetstatic_SHIPPINGMETHODORDERSUMMARY value) (set! ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY value))

(define ShippingMethodsData.jcell_SHIPPINGMETHODS 'jnone)
(define (ShippingMethodsData.jstatic_SHIPPINGMETHODS)
  (when (eq? ShippingMethodsData.jcell_SHIPPINGMETHODS 'jnone) (set! ShippingMethodsData.jcell_SHIPPINGMETHODS "SHIPPINGMETHODS"))
  ShippingMethodsData.jcell_SHIPPINGMETHODS)
(define (ShippingMethodsData.jsetstatic_SHIPPINGMETHODS value) (set! ShippingMethodsData.jcell_SHIPPINGMETHODS value))

(define ShippingMethodsData.jcell_NAME 'jnone)
(define (ShippingMethodsData.jstatic_NAME)
  (when (eq? ShippingMethodsData.jcell_NAME 'jnone) (set! ShippingMethodsData.jcell_NAME "SHIPPINGMETHODS_NAME"))
  ShippingMethodsData.jcell_NAME)
(define (ShippingMethodsData.jsetstatic_NAME value) (set! ShippingMethodsData.jcell_NAME value))

(define ShippingMethodsData.jcell_SHIPPINGCOST 'jnone)
(define (ShippingMethodsData.jstatic_SHIPPINGCOST)
  (when (eq? ShippingMethodsData.jcell_SHIPPINGCOST 'jnone) (set! ShippingMethodsData.jcell_SHIPPINGCOST "SHIPPINGMETHOD_SHIPPINGCOST"))
  ShippingMethodsData.jcell_SHIPPINGCOST)
(define (ShippingMethodsData.jsetstatic_SHIPPINGCOST value) (set! ShippingMethodsData.jcell_SHIPPINGCOST value))

(define ShippingMethodsData.jcell_TAXRATE 'jnone)
(define (ShippingMethodsData.jstatic_TAXRATE)
  (when (eq? ShippingMethodsData.jcell_TAXRATE 'jnone) (set! ShippingMethodsData.jcell_TAXRATE "SHIPPINGMETHOD_TAXRATE"))
  ShippingMethodsData.jcell_TAXRATE)
(define (ShippingMethodsData.jsetstatic_TAXRATE value) (set! ShippingMethodsData.jcell_TAXRATE value))

(define ShippingMethodsData.jcell_SUBTOTAL 'jnone)
(define (ShippingMethodsData.jstatic_SUBTOTAL)
  (when (eq? ShippingMethodsData.jcell_SUBTOTAL 'jnone) (set! ShippingMethodsData.jcell_SUBTOTAL "SHIPPINGMETHOD_SUBTOTAL"))
  ShippingMethodsData.jcell_SUBTOTAL)
(define (ShippingMethodsData.jsetstatic_SUBTOTAL value) (set! ShippingMethodsData.jcell_SUBTOTAL value))

(define ShippingMethodsData.jcell_TAX 'jnone)
(define (ShippingMethodsData.jstatic_TAX)
  (when (eq? ShippingMethodsData.jcell_TAX 'jnone) (set! ShippingMethodsData.jcell_TAX "SHIPPINGMETHOD_TAX"))
  ShippingMethodsData.jcell_TAX)
(define (ShippingMethodsData.jsetstatic_TAX value) (set! ShippingMethodsData.jcell_TAX value))

(define ShippingMethodsData.jcell_TOTAL 'jnone)
(define (ShippingMethodsData.jstatic_TOTAL)
  (when (eq? ShippingMethodsData.jcell_TOTAL 'jnone) (set! ShippingMethodsData.jcell_TOTAL "SHIPPINGMETHOD_TOTAL"))
  ShippingMethodsData.jcell_TOTAL)
(define (ShippingMethodsData.jsetstatic_TOTAL value) (set! ShippingMethodsData.jcell_TOTAL value))

(define (ShippingMethodsData.jinit_0 this)
  (void))
(define (ShippingMethodsData.jnew_0)
  (define this (new ShippingMethodsData% [jclass "ShippingMethodsData"]))
  (ShippingMethodsData.jinit_0 this)
  this)



