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
;; package org.allbinary.business.user.address

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ShippingAddressData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.address.ShippingAddressData")))
(define (ShippingAddressData.jclassValue) ShippingAddressData%)
(JR.registerType "ShippingAddressData" ShippingAddressData%)

(define ShippingAddressData.jcell_SETTOBILLINGADDRESS 'jnone)
(define (ShippingAddressData.jstatic_SETTOBILLINGADDRESS)
  (when (eq? ShippingAddressData.jcell_SETTOBILLINGADDRESS 'jnone) (set! ShippingAddressData.jcell_SETTOBILLINGADDRESS "Set To Billing Address"))
  ShippingAddressData.jcell_SETTOBILLINGADDRESS)
(define (ShippingAddressData.jsetstatic_SETTOBILLINGADDRESS value) (set! ShippingAddressData.jcell_SETTOBILLINGADDRESS value))

(define ShippingAddressData.jcell_SELECT 'jnone)
(define (ShippingAddressData.jstatic_SELECT)
  (when (eq? ShippingAddressData.jcell_SELECT 'jnone) (set! ShippingAddressData.jcell_SELECT "Select Shipping Address"))
  ShippingAddressData.jcell_SELECT)
(define (ShippingAddressData.jsetstatic_SELECT value) (set! ShippingAddressData.jcell_SELECT value))

(define ShippingAddressData.jcell_SELECTNAME 'jnone)
(define (ShippingAddressData.jstatic_SELECTNAME)
  (when (eq? ShippingAddressData.jcell_SELECTNAME 'jnone) (set! ShippingAddressData.jcell_SELECTNAME "SELECTSHIPPINGADDRESS"))
  ShippingAddressData.jcell_SELECTNAME)
(define (ShippingAddressData.jsetstatic_SELECTNAME value) (set! ShippingAddressData.jcell_SELECTNAME value))

(define ShippingAddressData.jcell_MULTIPLE 'jnone)
(define (ShippingAddressData.jstatic_MULTIPLE)
  (when (eq? ShippingAddressData.jcell_MULTIPLE 'jnone) (set! ShippingAddressData.jcell_MULTIPLE "SHIPPINGADDRESSES"))
  ShippingAddressData.jcell_MULTIPLE)
(define (ShippingAddressData.jsetstatic_MULTIPLE value) (set! ShippingAddressData.jcell_MULTIPLE value))

(define ShippingAddressData.jcell_SHIPPINGADDRESSES 'jnone)
(define (ShippingAddressData.jstatic_SHIPPINGADDRESSES)
  (when (eq? ShippingAddressData.jcell_SHIPPINGADDRESSES 'jnone) (set! ShippingAddressData.jcell_SHIPPINGADDRESSES "SHIPPINGADDRESSES"))
  ShippingAddressData.jcell_SHIPPINGADDRESSES)
(define (ShippingAddressData.jsetstatic_SHIPPINGADDRESSES value) (set! ShippingAddressData.jcell_SHIPPINGADDRESSES value))

(define ShippingAddressData.jcell_SHIPPINGADDRESS 'jnone)
(define (ShippingAddressData.jstatic_SHIPPINGADDRESS)
  (when (eq? ShippingAddressData.jcell_SHIPPINGADDRESS 'jnone) (set! ShippingAddressData.jcell_SHIPPINGADDRESS "SHIPPINGADDRESS"))
  ShippingAddressData.jcell_SHIPPINGADDRESS)
(define (ShippingAddressData.jsetstatic_SHIPPINGADDRESS value) (set! ShippingAddressData.jcell_SHIPPINGADDRESS value))

(define ShippingAddressData.jcell_ID 'jnone)
(define (ShippingAddressData.jstatic_ID)
  (when (eq? ShippingAddressData.jcell_ID 'jnone) (set! ShippingAddressData.jcell_ID "SHIPPINGADDRESS_ID"))
  ShippingAddressData.jcell_ID)
(define (ShippingAddressData.jsetstatic_ID value) (set! ShippingAddressData.jcell_ID value))

(define ShippingAddressData.jcell_ADDRESS 'jnone)
(define (ShippingAddressData.jstatic_ADDRESS)
  (when (eq? ShippingAddressData.jcell_ADDRESS 'jnone) (set! ShippingAddressData.jcell_ADDRESS "SHIPPINGADDRESS_ADDRESS"))
  ShippingAddressData.jcell_ADDRESS)
(define (ShippingAddressData.jsetstatic_ADDRESS value) (set! ShippingAddressData.jcell_ADDRESS value))

(define ShippingAddressData.jcell_NAME 'jnone)
(define (ShippingAddressData.jstatic_NAME)
  (when (eq? ShippingAddressData.jcell_NAME 'jnone) (set! ShippingAddressData.jcell_NAME "SHIPPINGADDRESS_NAME"))
  ShippingAddressData.jcell_NAME)
(define (ShippingAddressData.jsetstatic_NAME value) (set! ShippingAddressData.jcell_NAME value))

(define ShippingAddressData.jcell_STREET 'jnone)
(define (ShippingAddressData.jstatic_STREET)
  (when (eq? ShippingAddressData.jcell_STREET 'jnone) (set! ShippingAddressData.jcell_STREET "SHIPPINGADDRESS_STREET"))
  ShippingAddressData.jcell_STREET)
(define (ShippingAddressData.jsetstatic_STREET value) (set! ShippingAddressData.jcell_STREET value))

(define ShippingAddressData.jcell_CITY 'jnone)
(define (ShippingAddressData.jstatic_CITY)
  (when (eq? ShippingAddressData.jcell_CITY 'jnone) (set! ShippingAddressData.jcell_CITY "SHIPPINGADDRESS_CITY"))
  ShippingAddressData.jcell_CITY)
(define (ShippingAddressData.jsetstatic_CITY value) (set! ShippingAddressData.jcell_CITY value))

(define ShippingAddressData.jcell_STATE 'jnone)
(define (ShippingAddressData.jstatic_STATE)
  (when (eq? ShippingAddressData.jcell_STATE 'jnone) (set! ShippingAddressData.jcell_STATE "SHIPPINGADDRESS_STATE"))
  ShippingAddressData.jcell_STATE)
(define (ShippingAddressData.jsetstatic_STATE value) (set! ShippingAddressData.jcell_STATE value))

(define ShippingAddressData.jcell_CODE 'jnone)
(define (ShippingAddressData.jstatic_CODE)
  (when (eq? ShippingAddressData.jcell_CODE 'jnone) (set! ShippingAddressData.jcell_CODE "SHIPPINGADDRESS_CODE"))
  ShippingAddressData.jcell_CODE)
(define (ShippingAddressData.jsetstatic_CODE value) (set! ShippingAddressData.jcell_CODE value))

(define ShippingAddressData.jcell_COUNTRY 'jnone)
(define (ShippingAddressData.jstatic_COUNTRY)
  (when (eq? ShippingAddressData.jcell_COUNTRY 'jnone) (set! ShippingAddressData.jcell_COUNTRY "SHIPPINGADDRESS_COUNTRY"))
  ShippingAddressData.jcell_COUNTRY)
(define (ShippingAddressData.jsetstatic_COUNTRY value) (set! ShippingAddressData.jcell_COUNTRY value))

(define ShippingAddressData.jcell_TAX 'jnone)
(define (ShippingAddressData.jstatic_TAX)
  (when (eq? ShippingAddressData.jcell_TAX 'jnone) (set! ShippingAddressData.jcell_TAX "SHIPPINGADDRESS_TAX"))
  ShippingAddressData.jcell_TAX)
(define (ShippingAddressData.jsetstatic_TAX value) (set! ShippingAddressData.jcell_TAX value))

(define (ShippingAddressData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ShippingAddressData.jnew_0)
  (define this (new ShippingAddressData% [jclass "ShippingAddressData"]))
  (ShippingAddressData.jinit_0 this)
  this)



