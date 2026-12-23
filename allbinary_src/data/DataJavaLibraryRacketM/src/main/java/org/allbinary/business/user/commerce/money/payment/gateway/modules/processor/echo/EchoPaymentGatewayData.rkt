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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo

(require racket/class racket/lazy-require
  "../../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EchoPaymentGatewayData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData")))
(define (EchoPaymentGatewayData.jclassValue) EchoPaymentGatewayData%)
(JR.registerType "EchoPaymentGatewayData" EchoPaymentGatewayData%)

(define EchoPaymentGatewayData.jcell_TRANSACTION_TYPE 'jnone)
(define (EchoPaymentGatewayData.jstatic_TRANSACTION_TYPE)
  (when (eq? EchoPaymentGatewayData.jcell_TRANSACTION_TYPE 'jnone) (set! EchoPaymentGatewayData.jcell_TRANSACTION_TYPE "transaction_type"))
  EchoPaymentGatewayData.jcell_TRANSACTION_TYPE)
(define (EchoPaymentGatewayData.jsetstatic_TRANSACTION_TYPE value) (set! EchoPaymentGatewayData.jcell_TRANSACTION_TYPE value))

(define EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID 'jnone)
(define (EchoPaymentGatewayData.jstatic_MERCHANT_ECHO_ID)
  (when (eq? EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID 'jnone) (set! EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID "merchant_echo_id"))
  EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID)
(define (EchoPaymentGatewayData.jsetstatic_MERCHANT_ECHO_ID value) (set! EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID value))

(define EchoPaymentGatewayData.jcell_ORDER_TYPE 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORDER_TYPE)
  (when (eq? EchoPaymentGatewayData.jcell_ORDER_TYPE 'jnone) (set! EchoPaymentGatewayData.jcell_ORDER_TYPE "order_type"))
  EchoPaymentGatewayData.jcell_ORDER_TYPE)
(define (EchoPaymentGatewayData.jsetstatic_ORDER_TYPE value) (set! EchoPaymentGatewayData.jcell_ORDER_TYPE value))

(define EchoPaymentGatewayData.jcell_MERCHANT_PIN 'jnone)
(define (EchoPaymentGatewayData.jstatic_MERCHANT_PIN)
  (when (eq? EchoPaymentGatewayData.jcell_MERCHANT_PIN 'jnone) (set! EchoPaymentGatewayData.jcell_MERCHANT_PIN "merchant_pin"))
  EchoPaymentGatewayData.jcell_MERCHANT_PIN)
(define (EchoPaymentGatewayData.jsetstatic_MERCHANT_PIN value) (set! EchoPaymentGatewayData.jcell_MERCHANT_PIN value))

(define EchoPaymentGatewayData.jcell_ISP_ECHO_ID 'jnone)
(define (EchoPaymentGatewayData.jstatic_ISP_ECHO_ID)
  (when (eq? EchoPaymentGatewayData.jcell_ISP_ECHO_ID 'jnone) (set! EchoPaymentGatewayData.jcell_ISP_ECHO_ID "isp_echo_id"))
  EchoPaymentGatewayData.jcell_ISP_ECHO_ID)
(define (EchoPaymentGatewayData.jsetstatic_ISP_ECHO_ID value) (set! EchoPaymentGatewayData.jcell_ISP_ECHO_ID value))

(define EchoPaymentGatewayData.jcell_ISP_PIN 'jnone)
(define (EchoPaymentGatewayData.jstatic_ISP_PIN)
  (when (eq? EchoPaymentGatewayData.jcell_ISP_PIN 'jnone) (set! EchoPaymentGatewayData.jcell_ISP_PIN "isp_pin"))
  EchoPaymentGatewayData.jcell_ISP_PIN)
(define (EchoPaymentGatewayData.jsetstatic_ISP_PIN value) (set! EchoPaymentGatewayData.jcell_ISP_PIN value))

(define EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_IP_ADDRESS)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS "billing_ip_address"))
  EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_IP_ADDRESS value) (set! EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS value))

(define EchoPaymentGatewayData.jcell_MERCHANT_EMAIL 'jnone)
(define (EchoPaymentGatewayData.jstatic_MERCHANT_EMAIL)
  (when (eq? EchoPaymentGatewayData.jcell_MERCHANT_EMAIL 'jnone) (set! EchoPaymentGatewayData.jcell_MERCHANT_EMAIL "merchant_email"))
  EchoPaymentGatewayData.jcell_MERCHANT_EMAIL)
(define (EchoPaymentGatewayData.jsetstatic_MERCHANT_EMAIL value) (set! EchoPaymentGatewayData.jcell_MERCHANT_EMAIL value))

(define EchoPaymentGatewayData.jcell_AUTHORIZATION 'jnone)
(define (EchoPaymentGatewayData.jstatic_AUTHORIZATION)
  (when (eq? EchoPaymentGatewayData.jcell_AUTHORIZATION 'jnone) (set! EchoPaymentGatewayData.jcell_AUTHORIZATION "authorization"))
  EchoPaymentGatewayData.jcell_AUTHORIZATION)
(define (EchoPaymentGatewayData.jsetstatic_AUTHORIZATION value) (set! EchoPaymentGatewayData.jcell_AUTHORIZATION value))

(define EchoPaymentGatewayData.jcell_BILLING_PREFIX 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_PREFIX)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_PREFIX 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_PREFIX "billing_prefix"))
  EchoPaymentGatewayData.jcell_BILLING_PREFIX)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_PREFIX value) (set! EchoPaymentGatewayData.jcell_BILLING_PREFIX value))

(define EchoPaymentGatewayData.jcell_BILLING_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_NAME "billing_name"))
  EchoPaymentGatewayData.jcell_BILLING_NAME)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_NAME value) (set! EchoPaymentGatewayData.jcell_BILLING_NAME value))

(define EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_FIRST_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME "billing_first_name"))
  EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_FIRST_NAME value) (set! EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME value))

(define EchoPaymentGatewayData.jcell_BILLING_LAST_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_LAST_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_LAST_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_LAST_NAME "billing_last_name"))
  EchoPaymentGatewayData.jcell_BILLING_LAST_NAME)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_LAST_NAME value) (set! EchoPaymentGatewayData.jcell_BILLING_LAST_NAME value))

(define EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_COMPANY_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME "billing_company_name"))
  EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_COMPANY_NAME value) (set! EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME value))

(define EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_ADDRESS1)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 "billing_address1"))
  EchoPaymentGatewayData.jcell_BILLING_ADDRESS1)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_ADDRESS1 value) (set! EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 value))

(define EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_ADDRESS2)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 "billing_address2"))
  EchoPaymentGatewayData.jcell_BILLING_ADDRESS2)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_ADDRESS2 value) (set! EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 value))

(define EchoPaymentGatewayData.jcell_BILLING_CITY 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_CITY)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_CITY 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_CITY "billing_city"))
  EchoPaymentGatewayData.jcell_BILLING_CITY)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_CITY value) (set! EchoPaymentGatewayData.jcell_BILLING_CITY value))

(define EchoPaymentGatewayData.jcell_BILLING_STATE 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_STATE)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_STATE 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_STATE "billing_state"))
  EchoPaymentGatewayData.jcell_BILLING_STATE)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_STATE value) (set! EchoPaymentGatewayData.jcell_BILLING_STATE value))

(define EchoPaymentGatewayData.jcell_BILLING_ZIP 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_ZIP)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_ZIP 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_ZIP "billing_zip"))
  EchoPaymentGatewayData.jcell_BILLING_ZIP)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_ZIP value) (set! EchoPaymentGatewayData.jcell_BILLING_ZIP value))

(define EchoPaymentGatewayData.jcell_BILLING_COUNTRY 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_COUNTRY)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_COUNTRY 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_COUNTRY "billing_country"))
  EchoPaymentGatewayData.jcell_BILLING_COUNTRY)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_COUNTRY value) (set! EchoPaymentGatewayData.jcell_BILLING_COUNTRY value))

(define EchoPaymentGatewayData.jcell_BILLING_PHONE 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_PHONE)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_PHONE 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_PHONE "billing_phone"))
  EchoPaymentGatewayData.jcell_BILLING_PHONE)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_PHONE value) (set! EchoPaymentGatewayData.jcell_BILLING_PHONE value))

(define EchoPaymentGatewayData.jcell_BILLING_FAX 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_FAX)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_FAX 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_FAX "billing_fax"))
  EchoPaymentGatewayData.jcell_BILLING_FAX)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_FAX value) (set! EchoPaymentGatewayData.jcell_BILLING_FAX value))

(define EchoPaymentGatewayData.jcell_BILLING_EMAIL 'jnone)
(define (EchoPaymentGatewayData.jstatic_BILLING_EMAIL)
  (when (eq? EchoPaymentGatewayData.jcell_BILLING_EMAIL 'jnone) (set! EchoPaymentGatewayData.jcell_BILLING_EMAIL "billing_email"))
  EchoPaymentGatewayData.jcell_BILLING_EMAIL)
(define (EchoPaymentGatewayData.jsetstatic_BILLING_EMAIL value) (set! EchoPaymentGatewayData.jcell_BILLING_EMAIL value))

(define EchoPaymentGatewayData.jcell_CC_NUMBER 'jnone)
(define (EchoPaymentGatewayData.jstatic_CC_NUMBER)
  (when (eq? EchoPaymentGatewayData.jcell_CC_NUMBER 'jnone) (set! EchoPaymentGatewayData.jcell_CC_NUMBER "cc_number"))
  EchoPaymentGatewayData.jcell_CC_NUMBER)
(define (EchoPaymentGatewayData.jsetstatic_CC_NUMBER value) (set! EchoPaymentGatewayData.jcell_CC_NUMBER value))

(define EchoPaymentGatewayData.jcell_CCEXP_MONTH 'jnone)
(define (EchoPaymentGatewayData.jstatic_CCEXP_MONTH)
  (when (eq? EchoPaymentGatewayData.jcell_CCEXP_MONTH 'jnone) (set! EchoPaymentGatewayData.jcell_CCEXP_MONTH "ccexp_month"))
  EchoPaymentGatewayData.jcell_CCEXP_MONTH)
(define (EchoPaymentGatewayData.jsetstatic_CCEXP_MONTH value) (set! EchoPaymentGatewayData.jcell_CCEXP_MONTH value))

(define EchoPaymentGatewayData.jcell_CCEXP_YEAR 'jnone)
(define (EchoPaymentGatewayData.jstatic_CCEXP_YEAR)
  (when (eq? EchoPaymentGatewayData.jcell_CCEXP_YEAR 'jnone) (set! EchoPaymentGatewayData.jcell_CCEXP_YEAR "ccexp_year"))
  EchoPaymentGatewayData.jcell_CCEXP_YEAR)
(define (EchoPaymentGatewayData.jsetstatic_CCEXP_YEAR value) (set! EchoPaymentGatewayData.jcell_CCEXP_YEAR value))

(define EchoPaymentGatewayData.jcell_CNP_RECURRING 'jnone)
(define (EchoPaymentGatewayData.jstatic_CNP_RECURRING)
  (when (eq? EchoPaymentGatewayData.jcell_CNP_RECURRING 'jnone) (set! EchoPaymentGatewayData.jcell_CNP_RECURRING "cnp_recurring"))
  EchoPaymentGatewayData.jcell_CNP_RECURRING)
(define (EchoPaymentGatewayData.jsetstatic_CNP_RECURRING value) (set! EchoPaymentGatewayData.jcell_CNP_RECURRING value))

(define EchoPaymentGatewayData.jcell_cnp_security 'jnone)
(define (EchoPaymentGatewayData.jstatic_cnp_security)
  (when (eq? EchoPaymentGatewayData.jcell_cnp_security 'jnone) (set! EchoPaymentGatewayData.jcell_cnp_security "cnp_security"))
  EchoPaymentGatewayData.jcell_cnp_security)
(define (EchoPaymentGatewayData.jsetstatic_cnp_security value) (set! EchoPaymentGatewayData.jcell_cnp_security value))

(define EchoPaymentGatewayData.jcell_COUNTER 'jnone)
(define (EchoPaymentGatewayData.jstatic_COUNTER)
  (when (eq? EchoPaymentGatewayData.jcell_COUNTER 'jnone) (set! EchoPaymentGatewayData.jcell_COUNTER "counter"))
  EchoPaymentGatewayData.jcell_COUNTER)
(define (EchoPaymentGatewayData.jsetstatic_COUNTER value) (set! EchoPaymentGatewayData.jcell_COUNTER value))

(define EchoPaymentGatewayData.jcell_DEBUG 'jnone)
(define (EchoPaymentGatewayData.jstatic_DEBUG)
  (when (eq? EchoPaymentGatewayData.jcell_DEBUG 'jnone) (set! EchoPaymentGatewayData.jcell_DEBUG "debug"))
  EchoPaymentGatewayData.jcell_DEBUG)
(define (EchoPaymentGatewayData.jsetstatic_DEBUG value) (set! EchoPaymentGatewayData.jcell_DEBUG value))

(define EchoPaymentGatewayData.jcell_EC_ACCOUNT 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ACCOUNT)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ACCOUNT 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ACCOUNT "ec_account"))
  EchoPaymentGatewayData.jcell_EC_ACCOUNT)
(define (EchoPaymentGatewayData.jsetstatic_EC_ACCOUNT value) (set! EchoPaymentGatewayData.jcell_EC_ACCOUNT value))

(define EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ACCOUNT_TYPE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE "ec_account_type"))
  EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE)
(define (EchoPaymentGatewayData.jsetstatic_EC_ACCOUNT_TYPE value) (set! EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE value))

(define EchoPaymentGatewayData.jcell_EC_ADDRESS1 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ADDRESS1)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ADDRESS1 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ADDRESS1 "ec_address1"))
  EchoPaymentGatewayData.jcell_EC_ADDRESS1)
(define (EchoPaymentGatewayData.jsetstatic_EC_ADDRESS1 value) (set! EchoPaymentGatewayData.jcell_EC_ADDRESS1 value))

(define EchoPaymentGatewayData.jcell_EC_ADDRESS2 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ADDRESS2)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ADDRESS2 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ADDRESS2 "ec_address2"))
  EchoPaymentGatewayData.jcell_EC_ADDRESS2)
(define (EchoPaymentGatewayData.jsetstatic_EC_ADDRESS2 value) (set! EchoPaymentGatewayData.jcell_EC_ADDRESS2 value))

(define EchoPaymentGatewayData.jcell_EC_BANK_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_BANK_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_EC_BANK_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_EC_BANK_NAME "ec_bank_name"))
  EchoPaymentGatewayData.jcell_EC_BANK_NAME)
(define (EchoPaymentGatewayData.jsetstatic_EC_BANK_NAME value) (set! EchoPaymentGatewayData.jcell_EC_BANK_NAME value))

(define EchoPaymentGatewayData.jcell_EC_CITY 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_CITY)
  (when (eq? EchoPaymentGatewayData.jcell_EC_CITY 'jnone) (set! EchoPaymentGatewayData.jcell_EC_CITY "ec_city"))
  EchoPaymentGatewayData.jcell_EC_CITY)
(define (EchoPaymentGatewayData.jsetstatic_EC_CITY value) (set! EchoPaymentGatewayData.jcell_EC_CITY value))

(define EchoPaymentGatewayData.jcell_EC_EMAIL 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_EMAIL)
  (when (eq? EchoPaymentGatewayData.jcell_EC_EMAIL 'jnone) (set! EchoPaymentGatewayData.jcell_EC_EMAIL "ec_email"))
  EchoPaymentGatewayData.jcell_EC_EMAIL)
(define (EchoPaymentGatewayData.jsetstatic_EC_EMAIL value) (set! EchoPaymentGatewayData.jcell_EC_EMAIL value))

(define EchoPaymentGatewayData.jcell_EC_FIRST_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_FIRST_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_EC_FIRST_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_EC_FIRST_NAME "ec_first_name"))
  EchoPaymentGatewayData.jcell_EC_FIRST_NAME)
(define (EchoPaymentGatewayData.jsetstatic_EC_FIRST_NAME value) (set! EchoPaymentGatewayData.jcell_EC_FIRST_NAME value))

(define EchoPaymentGatewayData.jcell_EC_ID_COUNTRY 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_COUNTRY)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_COUNTRY 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_COUNTRY "ec_id_country"))
  EchoPaymentGatewayData.jcell_EC_ID_COUNTRY)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_COUNTRY value) (set! EchoPaymentGatewayData.jcell_EC_ID_COUNTRY value))

(define EchoPaymentGatewayData.jcell_EC_ID_EXP_MM 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_EXP_MM)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_EXP_MM 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_EXP_MM "ec_id_exp_mm"))
  EchoPaymentGatewayData.jcell_EC_ID_EXP_MM)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_EXP_MM value) (set! EchoPaymentGatewayData.jcell_EC_ID_EXP_MM value))

(define EchoPaymentGatewayData.jcell_EC_ID_EXP_DD 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_EXP_DD)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_EXP_DD 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_EXP_DD "ec_id_exp_dd"))
  EchoPaymentGatewayData.jcell_EC_ID_EXP_DD)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_EXP_DD value) (set! EchoPaymentGatewayData.jcell_EC_ID_EXP_DD value))

(define EchoPaymentGatewayData.jcell_EC_ID_EXP_YY 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_EXP_YY)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_EXP_YY 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_EXP_YY "ec_id_exp_yy"))
  EchoPaymentGatewayData.jcell_EC_ID_EXP_YY)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_EXP_YY value) (set! EchoPaymentGatewayData.jcell_EC_ID_EXP_YY value))

(define EchoPaymentGatewayData.jcell_EC_ID_NUMBER 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_NUMBER)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_NUMBER 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_NUMBER "ec_id_number"))
  EchoPaymentGatewayData.jcell_EC_ID_NUMBER)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_NUMBER value) (set! EchoPaymentGatewayData.jcell_EC_ID_NUMBER value))

(define EchoPaymentGatewayData.jcell_EC_ID_STATE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_STATE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_STATE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_STATE "ec_id_state"))
  EchoPaymentGatewayData.jcell_EC_ID_STATE)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_STATE value) (set! EchoPaymentGatewayData.jcell_EC_ID_STATE value))

(define EchoPaymentGatewayData.jcell_EC_ID_TYPE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ID_TYPE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ID_TYPE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ID_TYPE "ec_id_type"))
  EchoPaymentGatewayData.jcell_EC_ID_TYPE)
(define (EchoPaymentGatewayData.jsetstatic_EC_ID_TYPE value) (set! EchoPaymentGatewayData.jcell_EC_ID_TYPE value))

(define EchoPaymentGatewayData.jcell_EC_LAST_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_LAST_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_EC_LAST_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_EC_LAST_NAME "ec_last_name"))
  EchoPaymentGatewayData.jcell_EC_LAST_NAME)
(define (EchoPaymentGatewayData.jsetstatic_EC_LAST_NAME value) (set! EchoPaymentGatewayData.jcell_EC_LAST_NAME value))

(define EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_BUSINESS_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME "ec_BUSINESS_NAME"))
  EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME)
(define (EchoPaymentGatewayData.jsetstatic_EC_BUSINESS_NAME value) (set! EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME value))

(define EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_LICENSE_NUMBER)
  (when (eq? EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER 'jnone) (set! EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER "ec_LICENSE_NUMBER"))
  EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER)
(define (EchoPaymentGatewayData.jsetstatic_EC_LICENSE_NUMBER value) (set! EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER value))

(define EchoPaymentGatewayData.jcell_EC_LICENSE_STATE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_LICENSE_STATE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_LICENSE_STATE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_LICENSE_STATE "ec_LICENSE_STATE"))
  EchoPaymentGatewayData.jcell_EC_LICENSE_STATE)
(define (EchoPaymentGatewayData.jsetstatic_EC_LICENSE_STATE value) (set! EchoPaymentGatewayData.jcell_EC_LICENSE_STATE value))

(define EchoPaymentGatewayData.jcell_EC_MERCHANT_REF 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_MERCHANT_REF)
  (when (eq? EchoPaymentGatewayData.jcell_EC_MERCHANT_REF 'jnone) (set! EchoPaymentGatewayData.jcell_EC_MERCHANT_REF "ec_MERCHANT_REF"))
  EchoPaymentGatewayData.jcell_EC_MERCHANT_REF)
(define (EchoPaymentGatewayData.jsetstatic_EC_MERCHANT_REF value) (set! EchoPaymentGatewayData.jcell_EC_MERCHANT_REF value))

(define EchoPaymentGatewayData.jcell_EC_NBDS_CODE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_NBDS_CODE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_NBDS_CODE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_NBDS_CODE "ec_NBDS_CODE"))
  EchoPaymentGatewayData.jcell_EC_NBDS_CODE)
(define (EchoPaymentGatewayData.jsetstatic_EC_NBDS_CODE value) (set! EchoPaymentGatewayData.jcell_EC_NBDS_CODE value))

(define EchoPaymentGatewayData.jcell_EC_OTHER_NAME 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_OTHER_NAME)
  (when (eq? EchoPaymentGatewayData.jcell_EC_OTHER_NAME 'jnone) (set! EchoPaymentGatewayData.jcell_EC_OTHER_NAME "ec_other_name"))
  EchoPaymentGatewayData.jcell_EC_OTHER_NAME)
(define (EchoPaymentGatewayData.jsetstatic_EC_OTHER_NAME value) (set! EchoPaymentGatewayData.jcell_EC_OTHER_NAME value))

(define EchoPaymentGatewayData.jcell_EC_PAYEE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_PAYEE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_PAYEE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_PAYEE "ec_payee"))
  EchoPaymentGatewayData.jcell_EC_PAYEE)
(define (EchoPaymentGatewayData.jsetstatic_EC_PAYEE value) (set! EchoPaymentGatewayData.jcell_EC_PAYEE value))

(define EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_PAYMENT_TYPE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE "ec_payment_type"))
  EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE)
(define (EchoPaymentGatewayData.jsetstatic_EC_PAYMENT_TYPE value) (set! EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE value))

(define EchoPaymentGatewayData.jcell_EC_RT 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_RT)
  (when (eq? EchoPaymentGatewayData.jcell_EC_RT 'jnone) (set! EchoPaymentGatewayData.jcell_EC_RT "ec_rt"))
  EchoPaymentGatewayData.jcell_EC_RT)
(define (EchoPaymentGatewayData.jsetstatic_EC_RT value) (set! EchoPaymentGatewayData.jcell_EC_RT value))

(define EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_SERIAL_NUMBER)
  (when (eq? EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER 'jnone) (set! EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER "ec_serial_number"))
  EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER)
(define (EchoPaymentGatewayData.jsetstatic_EC_SERIAL_NUMBER value) (set! EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER value))

(define EchoPaymentGatewayData.jcell_EC_STATE 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_STATE)
  (when (eq? EchoPaymentGatewayData.jcell_EC_STATE 'jnone) (set! EchoPaymentGatewayData.jcell_EC_STATE "ec_state"))
  EchoPaymentGatewayData.jcell_EC_STATE)
(define (EchoPaymentGatewayData.jsetstatic_EC_STATE value) (set! EchoPaymentGatewayData.jcell_EC_STATE value))

(define EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_TRANSACTION_DT)
  (when (eq? EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT 'jnone) (set! EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT "ec_transaction_dt"))
  EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT)
(define (EchoPaymentGatewayData.jsetstatic_EC_TRANSACTION_DT value) (set! EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT value))

(define EchoPaymentGatewayData.jcell_EC_ZIP 'jnone)
(define (EchoPaymentGatewayData.jstatic_EC_ZIP)
  (when (eq? EchoPaymentGatewayData.jcell_EC_ZIP 'jnone) (set! EchoPaymentGatewayData.jcell_EC_ZIP "ec_zip"))
  EchoPaymentGatewayData.jcell_EC_ZIP)
(define (EchoPaymentGatewayData.jsetstatic_EC_ZIP value) (set! EchoPaymentGatewayData.jcell_EC_ZIP value))

(define EchoPaymentGatewayData.jcell_GRAND_TOTAL 'jnone)
(define (EchoPaymentGatewayData.jstatic_GRAND_TOTAL)
  (when (eq? EchoPaymentGatewayData.jcell_GRAND_TOTAL 'jnone) (set! EchoPaymentGatewayData.jcell_GRAND_TOTAL "grand_total"))
  EchoPaymentGatewayData.jcell_GRAND_TOTAL)
(define (EchoPaymentGatewayData.jsetstatic_GRAND_TOTAL value) (set! EchoPaymentGatewayData.jcell_GRAND_TOTAL value))

(define EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR 'jnone)
(define (EchoPaymentGatewayData.jstatic_MERCHANT_TRACE_NBR)
  (when (eq? EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR 'jnone) (set! EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR "merchant_trace_nbr"))
  EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR)
(define (EchoPaymentGatewayData.jsetstatic_MERCHANT_TRACE_NBR value) (set! EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR value))

(define EchoPaymentGatewayData.jcell_ORDER_NUMBER 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORDER_NUMBER)
  (when (eq? EchoPaymentGatewayData.jcell_ORDER_NUMBER 'jnone) (set! EchoPaymentGatewayData.jcell_ORDER_NUMBER "order_number"))
  EchoPaymentGatewayData.jcell_ORDER_NUMBER)
(define (EchoPaymentGatewayData.jsetstatic_ORDER_NUMBER value) (set! EchoPaymentGatewayData.jcell_ORDER_NUMBER value))

(define EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORIGINAL_AMOUNT)
  (when (eq? EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT 'jnone) (set! EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT "original_amount"))
  EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT)
(define (EchoPaymentGatewayData.jsetstatic_ORIGINAL_AMOUNT value) (set! EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT value))

(define EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORIGINAL_TRANDATE_MM)
  (when (eq? EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM 'jnone) (set! EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM "original_trandate_mm"))
  EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM)
(define (EchoPaymentGatewayData.jsetstatic_ORIGINAL_TRANDATE_MM value) (set! EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM value))

(define EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORIGINAL_TRANDATE_DD)
  (when (eq? EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD 'jnone) (set! EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD "original_trandate_dd"))
  EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD)
(define (EchoPaymentGatewayData.jsetstatic_ORIGINAL_TRANDATE_DD value) (set! EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD value))

(define EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORIGINAL_TRANDATE_YYYY)
  (when (eq? EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY 'jnone) (set! EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY "original_trandate_yyyy"))
  EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY)
(define (EchoPaymentGatewayData.jsetstatic_ORIGINAL_TRANDATE_YYYY value) (set! EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY value))

(define EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE 'jnone)
(define (EchoPaymentGatewayData.jstatic_ORIGINAL_REFERENCE)
  (when (eq? EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE 'jnone) (set! EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE "original_reference"))
  EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE)
(define (EchoPaymentGatewayData.jsetstatic_ORIGINAL_REFERENCE value) (set! EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE value))

(define EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION 'jnone)
(define (EchoPaymentGatewayData.jstatic_PRODUCT_DESCRIPTION)
  (when (eq? EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION 'jnone) (set! EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION "product_description"))
  EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION)
(define (EchoPaymentGatewayData.jsetstatic_PRODUCT_DESCRIPTION value) (set! EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION value))

(define EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER 'jnone)
(define (EchoPaymentGatewayData.jstatic_PURCHASE_ORDER_NUMBER)
  (when (eq? EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER 'jnone) (set! EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER "purchase_order_number"))
  EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER)
(define (EchoPaymentGatewayData.jsetstatic_PURCHASE_ORDER_NUMBER value) (set! EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER value))

(define EchoPaymentGatewayData.jcell_SALES_TAX 'jnone)
(define (EchoPaymentGatewayData.jstatic_SALES_TAX)
  (when (eq? EchoPaymentGatewayData.jcell_SALES_TAX 'jnone) (set! EchoPaymentGatewayData.jcell_SALES_TAX "sales_tax"))
  EchoPaymentGatewayData.jcell_SALES_TAX)
(define (EchoPaymentGatewayData.jsetstatic_SALES_TAX value) (set! EchoPaymentGatewayData.jcell_SALES_TAX value))

(define (EchoPaymentGatewayData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EchoPaymentGatewayData.jnew_0)
  (define this (new EchoPaymentGatewayData% [jclass "EchoPaymentGatewayData"]))
  (EchoPaymentGatewayData.jinit_0 this)
  this)



