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

(define BillingAddressData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.address.BillingAddressData")))
(define (BillingAddressData.jclassValue) BillingAddressData%)
(JR.registerType "BillingAddressData" BillingAddressData%)

(define BillingAddressData.jcell_MAX 'jnone)
(define (BillingAddressData.jstatic_MAX)
  (when (eq? BillingAddressData.jcell_MAX 'jnone) (set! BillingAddressData.jcell_MAX 255))
  BillingAddressData.jcell_MAX)
(define (BillingAddressData.jsetstatic_MAX value) (set! BillingAddressData.jcell_MAX value))

(define BillingAddressData.jcell_MIN 'jnone)
(define (BillingAddressData.jstatic_MIN)
  (when (eq? BillingAddressData.jcell_MIN 'jnone) (set! BillingAddressData.jcell_MIN 0))
  BillingAddressData.jcell_MIN)
(define (BillingAddressData.jsetstatic_MIN value) (set! BillingAddressData.jcell_MIN value))

(define BillingAddressData.jcell_MULTIPLE 'jnone)
(define (BillingAddressData.jstatic_MULTIPLE)
  (when (eq? BillingAddressData.jcell_MULTIPLE 'jnone) (set! BillingAddressData.jcell_MULTIPLE "BILLINGADDRESSES"))
  BillingAddressData.jcell_MULTIPLE)
(define (BillingAddressData.jsetstatic_MULTIPLE value) (set! BillingAddressData.jcell_MULTIPLE value))

(define BillingAddressData.jcell_STATES 'jnone)
(define (BillingAddressData.jstatic_STATES)
  (when (eq? BillingAddressData.jcell_STATES 'jnone) (set! BillingAddressData.jcell_STATES "BILLINGADDRESS_STATES"))
  BillingAddressData.jcell_STATES)
(define (BillingAddressData.jsetstatic_STATES value) (set! BillingAddressData.jcell_STATES value))

(define BillingAddressData.jcell_SETTOSHIPPINGADDRESS 'jnone)
(define (BillingAddressData.jstatic_SETTOSHIPPINGADDRESS)
  (when (eq? BillingAddressData.jcell_SETTOSHIPPINGADDRESS 'jnone) (set! BillingAddressData.jcell_SETTOSHIPPINGADDRESS "Set To Shipping Address"))
  BillingAddressData.jcell_SETTOSHIPPINGADDRESS)
(define (BillingAddressData.jsetstatic_SETTOSHIPPINGADDRESS value) (set! BillingAddressData.jcell_SETTOSHIPPINGADDRESS value))

(define BillingAddressData.jcell_SELECT 'jnone)
(define (BillingAddressData.jstatic_SELECT)
  (when (eq? BillingAddressData.jcell_SELECT 'jnone) (set! BillingAddressData.jcell_SELECT "Select Billing Address"))
  BillingAddressData.jcell_SELECT)
(define (BillingAddressData.jsetstatic_SELECT value) (set! BillingAddressData.jcell_SELECT value))

(define BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME 'jnone)
(define (BillingAddressData.jstatic_SETTOSHIPPINGADDRESSNAME)
  (when (eq? BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME 'jnone) (set! BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME "SETTOSHIPPINGADDRESS"))
  BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME)
(define (BillingAddressData.jsetstatic_SETTOSHIPPINGADDRESSNAME value) (set! BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME value))

(define BillingAddressData.jcell_BILLINGADDRESSES 'jnone)
(define (BillingAddressData.jstatic_BILLINGADDRESSES)
  (when (eq? BillingAddressData.jcell_BILLINGADDRESSES 'jnone) (set! BillingAddressData.jcell_BILLINGADDRESSES "BILLINGADDRESSES"))
  BillingAddressData.jcell_BILLINGADDRESSES)
(define (BillingAddressData.jsetstatic_BILLINGADDRESSES value) (set! BillingAddressData.jcell_BILLINGADDRESSES value))

(define BillingAddressData.jcell_BILLINGADDRESS 'jnone)
(define (BillingAddressData.jstatic_BILLINGADDRESS)
  (when (eq? BillingAddressData.jcell_BILLINGADDRESS 'jnone) (set! BillingAddressData.jcell_BILLINGADDRESS "BILLINGADDRESS"))
  BillingAddressData.jcell_BILLINGADDRESS)
(define (BillingAddressData.jsetstatic_BILLINGADDRESS value) (set! BillingAddressData.jcell_BILLINGADDRESS value))

(define BillingAddressData.jcell_ID 'jnone)
(define (BillingAddressData.jstatic_ID)
  (when (eq? BillingAddressData.jcell_ID 'jnone) (set! BillingAddressData.jcell_ID "BILLINGADDRESS_ID"))
  BillingAddressData.jcell_ID)
(define (BillingAddressData.jsetstatic_ID value) (set! BillingAddressData.jcell_ID value))

(define BillingAddressData.jcell_ADDRESS 'jnone)
(define (BillingAddressData.jstatic_ADDRESS)
  (when (eq? BillingAddressData.jcell_ADDRESS 'jnone) (set! BillingAddressData.jcell_ADDRESS "BILLINGADDRESS_ADDRESS"))
  BillingAddressData.jcell_ADDRESS)
(define (BillingAddressData.jsetstatic_ADDRESS value) (set! BillingAddressData.jcell_ADDRESS value))

(define BillingAddressData.jcell_NAME 'jnone)
(define (BillingAddressData.jstatic_NAME)
  (when (eq? BillingAddressData.jcell_NAME 'jnone) (set! BillingAddressData.jcell_NAME "BILLINGADDRESS_NAME"))
  BillingAddressData.jcell_NAME)
(define (BillingAddressData.jsetstatic_NAME value) (set! BillingAddressData.jcell_NAME value))

(define BillingAddressData.jcell_STREET 'jnone)
(define (BillingAddressData.jstatic_STREET)
  (when (eq? BillingAddressData.jcell_STREET 'jnone) (set! BillingAddressData.jcell_STREET "BILLINGADDRESS_STREET"))
  BillingAddressData.jcell_STREET)
(define (BillingAddressData.jsetstatic_STREET value) (set! BillingAddressData.jcell_STREET value))

(define BillingAddressData.jcell_CITY 'jnone)
(define (BillingAddressData.jstatic_CITY)
  (when (eq? BillingAddressData.jcell_CITY 'jnone) (set! BillingAddressData.jcell_CITY "BILLINGADDRESS_CITY"))
  BillingAddressData.jcell_CITY)
(define (BillingAddressData.jsetstatic_CITY value) (set! BillingAddressData.jcell_CITY value))

(define BillingAddressData.jcell_STATE 'jnone)
(define (BillingAddressData.jstatic_STATE)
  (when (eq? BillingAddressData.jcell_STATE 'jnone) (set! BillingAddressData.jcell_STATE "BILLINGADDRESS_STATE"))
  BillingAddressData.jcell_STATE)
(define (BillingAddressData.jsetstatic_STATE value) (set! BillingAddressData.jcell_STATE value))

(define BillingAddressData.jcell_CODE 'jnone)
(define (BillingAddressData.jstatic_CODE)
  (when (eq? BillingAddressData.jcell_CODE 'jnone) (set! BillingAddressData.jcell_CODE "BILLINGADDRESS_CODE"))
  BillingAddressData.jcell_CODE)
(define (BillingAddressData.jsetstatic_CODE value) (set! BillingAddressData.jcell_CODE value))

(define BillingAddressData.jcell_COUNTRY 'jnone)
(define (BillingAddressData.jstatic_COUNTRY)
  (when (eq? BillingAddressData.jcell_COUNTRY 'jnone) (set! BillingAddressData.jcell_COUNTRY "BILLINGADDRESS_COUNTRY"))
  BillingAddressData.jcell_COUNTRY)
(define (BillingAddressData.jsetstatic_COUNTRY value) (set! BillingAddressData.jcell_COUNTRY value))

(define (BillingAddressData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BillingAddressData.jnew_0)
  (define this (new BillingAddressData% [jclass "BillingAddressData"]))
  (BillingAddressData.jinit_0 this)
  this)



