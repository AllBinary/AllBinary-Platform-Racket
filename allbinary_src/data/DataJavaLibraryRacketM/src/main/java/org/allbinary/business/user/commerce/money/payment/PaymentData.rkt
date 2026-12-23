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
;; package org.allbinary.business.user.commerce.money.payment

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.PaymentData")))
(define (PaymentData.jclassValue) PaymentData%)
(JR.registerType "PaymentData" PaymentData%)

(define PaymentData.jcell_MIN 'jnone)
(define (PaymentData.jstatic_MIN)
  (when (eq? PaymentData.jcell_MIN 'jnone) (set! PaymentData.jcell_MIN 4))
  PaymentData.jcell_MIN)
(define (PaymentData.jsetstatic_MIN value) (set! PaymentData.jcell_MIN value))

(define PaymentData.jcell_MAX 'jnone)
(define (PaymentData.jstatic_MAX)
  (when (eq? PaymentData.jcell_MAX 'jnone) (set! PaymentData.jcell_MAX 19))
  PaymentData.jcell_MAX)
(define (PaymentData.jsetstatic_MAX value) (set! PaymentData.jcell_MAX value))

(define PaymentData.jcell_ADDNEW 'jnone)
(define (PaymentData.jstatic_ADDNEW)
  (when (eq? PaymentData.jcell_ADDNEW 'jnone) (set! PaymentData.jcell_ADDNEW "Add New Payment"))
  PaymentData.jcell_ADDNEW)
(define (PaymentData.jsetstatic_ADDNEW value) (set! PaymentData.jcell_ADDNEW value))

(define PaymentData.jcell_VIEW 'jnone)
(define (PaymentData.jstatic_VIEW)
  (when (eq? PaymentData.jcell_VIEW 'jnone) (set! PaymentData.jcell_VIEW "View Payment"))
  PaymentData.jcell_VIEW)
(define (PaymentData.jsetstatic_VIEW value) (set! PaymentData.jcell_VIEW value))

(define PaymentData.jcell_SELECT 'jnone)
(define (PaymentData.jstatic_SELECT)
  (when (eq? PaymentData.jcell_SELECT 'jnone) (set! PaymentData.jcell_SELECT "Select Payment"))
  PaymentData.jcell_SELECT)
(define (PaymentData.jsetstatic_SELECT value) (set! PaymentData.jcell_SELECT value))

(define PaymentData.jcell_CHANGE 'jnone)
(define (PaymentData.jstatic_CHANGE)
  (when (eq? PaymentData.jcell_CHANGE 'jnone) (set! PaymentData.jcell_CHANGE "Change Payment"))
  PaymentData.jcell_CHANGE)
(define (PaymentData.jsetstatic_CHANGE value) (set! PaymentData.jcell_CHANGE value))

(define PaymentData.jcell_PAYMENT 'jnone)
(define (PaymentData.jstatic_PAYMENT)
  (when (eq? PaymentData.jcell_PAYMENT 'jnone) (set! PaymentData.jcell_PAYMENT "PAYMENT"))
  PaymentData.jcell_PAYMENT)
(define (PaymentData.jsetstatic_PAYMENT value) (set! PaymentData.jcell_PAYMENT value))

(define PaymentData.jcell_METHOD 'jnone)
(define (PaymentData.jstatic_METHOD)
  (when (eq? PaymentData.jcell_METHOD 'jnone) (set! PaymentData.jcell_METHOD "PAYMENT_METHOD"))
  PaymentData.jcell_METHOD)
(define (PaymentData.jsetstatic_METHOD value) (set! PaymentData.jcell_METHOD value))

(define PaymentData.jcell_ID 'jnone)
(define (PaymentData.jstatic_ID)
  (when (eq? PaymentData.jcell_ID 'jnone) (set! PaymentData.jcell_ID "PAYMENT_ID"))
  PaymentData.jcell_ID)
(define (PaymentData.jsetstatic_ID value) (set! PaymentData.jcell_ID value))

(define PaymentData.jcell_NUMBER 'jnone)
(define (PaymentData.jstatic_NUMBER)
  (when (eq? PaymentData.jcell_NUMBER 'jnone) (set! PaymentData.jcell_NUMBER "PAYMENT_NUMBER"))
  PaymentData.jcell_NUMBER)
(define (PaymentData.jsetstatic_NUMBER value) (set! PaymentData.jcell_NUMBER value))

(define PaymentData.jcell_NAME 'jnone)
(define (PaymentData.jstatic_NAME)
  (when (eq? PaymentData.jcell_NAME 'jnone) (set! PaymentData.jcell_NAME "PAYMENT_NAME"))
  PaymentData.jcell_NAME)
(define (PaymentData.jsetstatic_NAME value) (set! PaymentData.jcell_NAME value))

(define PaymentData.jcell_TYPE 'jnone)
(define (PaymentData.jstatic_TYPE)
  (when (eq? PaymentData.jcell_TYPE 'jnone) (set! PaymentData.jcell_TYPE "PAYMENT_TYPE"))
  PaymentData.jcell_TYPE)
(define (PaymentData.jsetstatic_TYPE value) (set! PaymentData.jcell_TYPE value))

(define PaymentData.jcell_EXPIRATION 'jnone)
(define (PaymentData.jstatic_EXPIRATION)
  (when (eq? PaymentData.jcell_EXPIRATION 'jnone) (set! PaymentData.jcell_EXPIRATION "PAYMENT_EXPIRATION"))
  PaymentData.jcell_EXPIRATION)
(define (PaymentData.jsetstatic_EXPIRATION value) (set! PaymentData.jcell_EXPIRATION value))

(define PaymentData.jcell_TENDERTYPE 'jnone)
(define (PaymentData.jstatic_TENDERTYPE)
  (when (eq? PaymentData.jcell_TENDERTYPE 'jnone) (set! PaymentData.jcell_TENDERTYPE "PAYMENT_TENDERTYPE"))
  PaymentData.jcell_TENDERTYPE)
(define (PaymentData.jsetstatic_TENDERTYPE value) (set! PaymentData.jcell_TENDERTYPE value))

(define PaymentData.jcell_TRANSACTIONTYPE 'jnone)
(define (PaymentData.jstatic_TRANSACTIONTYPE)
  (when (eq? PaymentData.jcell_TRANSACTIONTYPE 'jnone) (set! PaymentData.jcell_TRANSACTIONTYPE "PAYMENT_TRANSACTIONTYPE"))
  PaymentData.jcell_TRANSACTIONTYPE)
(define (PaymentData.jsetstatic_TRANSACTIONTYPE value) (set! PaymentData.jcell_TRANSACTIONTYPE value))

(define PaymentData.jcell_ABA 'jnone)
(define (PaymentData.jstatic_ABA)
  (when (eq? PaymentData.jcell_ABA 'jnone) (set! PaymentData.jcell_ABA "PAYMENT_ABA"))
  PaymentData.jcell_ABA)
(define (PaymentData.jsetstatic_ABA value) (set! PaymentData.jcell_ABA value))

(define PaymentData.jcell_ACCOUNT 'jnone)
(define (PaymentData.jstatic_ACCOUNT)
  (when (eq? PaymentData.jcell_ACCOUNT 'jnone) (set! PaymentData.jcell_ACCOUNT "PAYMENT_ACCOUNT"))
  PaymentData.jcell_ACCOUNT)
(define (PaymentData.jsetstatic_ACCOUNT value) (set! PaymentData.jcell_ACCOUNT value))

(define PaymentData.jcell_ACCOUNTTYPE 'jnone)
(define (PaymentData.jstatic_ACCOUNTTYPE)
  (when (eq? PaymentData.jcell_ACCOUNTTYPE 'jnone) (set! PaymentData.jcell_ACCOUNTTYPE "PAYMENT_ACCOUNTTYPE"))
  PaymentData.jcell_ACCOUNTTYPE)
(define (PaymentData.jsetstatic_ACCOUNTTYPE value) (set! PaymentData.jcell_ACCOUNTTYPE value))

(define PaymentData.jcell_AUTHORIZATIONCODE 'jnone)
(define (PaymentData.jstatic_AUTHORIZATIONCODE)
  (when (eq? PaymentData.jcell_AUTHORIZATIONCODE 'jnone) (set! PaymentData.jcell_AUTHORIZATIONCODE "PAYMENT_AUTHORIZATIONCODE"))
  PaymentData.jcell_AUTHORIZATIONCODE)
(define (PaymentData.jsetstatic_AUTHORIZATIONCODE value) (set! PaymentData.jcell_AUTHORIZATIONCODE value))

(define PaymentData.jcell_CHECKNUMBER 'jnone)
(define (PaymentData.jstatic_CHECKNUMBER)
  (when (eq? PaymentData.jcell_CHECKNUMBER 'jnone) (set! PaymentData.jcell_CHECKNUMBER "PAYMENT_CHECKNUMBER"))
  PaymentData.jcell_CHECKNUMBER)
(define (PaymentData.jsetstatic_CHECKNUMBER value) (set! PaymentData.jcell_CHECKNUMBER value))

(define PaymentData.jcell_CHECKTYPE 'jnone)
(define (PaymentData.jstatic_CHECKTYPE)
  (when (eq? PaymentData.jcell_CHECKTYPE 'jnone) (set! PaymentData.jcell_CHECKTYPE "PAYMENT_CHECKTYPE"))
  PaymentData.jcell_CHECKTYPE)
(define (PaymentData.jsetstatic_CHECKTYPE value) (set! PaymentData.jcell_CHECKTYPE value))

(define PaymentData.jcell_DRIVERSLICENSE 'jnone)
(define (PaymentData.jstatic_DRIVERSLICENSE)
  (when (eq? PaymentData.jcell_DRIVERSLICENSE 'jnone) (set! PaymentData.jcell_DRIVERSLICENSE "PAYMENT_DRIVERSLICENSE"))
  PaymentData.jcell_DRIVERSLICENSE)
(define (PaymentData.jsetstatic_DRIVERSLICENSE value) (set! PaymentData.jcell_DRIVERSLICENSE value))

(define PaymentData.jcell_MAGNETICINKCHECKREADER 'jnone)
(define (PaymentData.jstatic_MAGNETICINKCHECKREADER)
  (when (eq? PaymentData.jcell_MAGNETICINKCHECKREADER 'jnone) (set! PaymentData.jcell_MAGNETICINKCHECKREADER "PAYMENT_MAGNETICINKCHECKREADER"))
  PaymentData.jcell_MAGNETICINKCHECKREADER)
(define (PaymentData.jsetstatic_MAGNETICINKCHECKREADER value) (set! PaymentData.jcell_MAGNETICINKCHECKREADER value))

(define (PaymentData.jinit_0 this)
  (void))
(define (PaymentData.jnew_0)
  (define this (new PaymentData% [jclass "PaymentData"]))
  (PaymentData.jinit_0 this)
  this)



