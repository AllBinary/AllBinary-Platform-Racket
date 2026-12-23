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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet

(require racket/class racket/lazy-require
  "../../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AuthorizeNetData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData")))
(define (AuthorizeNetData.jclassValue) AuthorizeNetData%)
(JR.registerType "AuthorizeNetData" AuthorizeNetData%)

(define AuthorizeNetData.jcell_X_LOGIN 'jnone)
(define (AuthorizeNetData.jstatic_X_LOGIN)
  (when (eq? AuthorizeNetData.jcell_X_LOGIN 'jnone) (set! AuthorizeNetData.jcell_X_LOGIN "x_login"))
  AuthorizeNetData.jcell_X_LOGIN)
(define (AuthorizeNetData.jsetstatic_X_LOGIN value) (set! AuthorizeNetData.jcell_X_LOGIN value))

(define AuthorizeNetData.jcell_X_TRAN_KEY 'jnone)
(define (AuthorizeNetData.jstatic_X_TRAN_KEY)
  (when (eq? AuthorizeNetData.jcell_X_TRAN_KEY 'jnone) (set! AuthorizeNetData.jcell_X_TRAN_KEY "x_tran_key"))
  AuthorizeNetData.jcell_X_TRAN_KEY)
(define (AuthorizeNetData.jsetstatic_X_TRAN_KEY value) (set! AuthorizeNetData.jcell_X_TRAN_KEY value))

(define AuthorizeNetData.jcell_X_VERSION 'jnone)
(define (AuthorizeNetData.jstatic_X_VERSION)
  (when (eq? AuthorizeNetData.jcell_X_VERSION 'jnone) (set! AuthorizeNetData.jcell_X_VERSION "x_version"))
  AuthorizeNetData.jcell_X_VERSION)
(define (AuthorizeNetData.jsetstatic_X_VERSION value) (set! AuthorizeNetData.jcell_X_VERSION value))

(define AuthorizeNetData.jcell_X_TEST_REQUEST 'jnone)
(define (AuthorizeNetData.jstatic_X_TEST_REQUEST)
  (when (eq? AuthorizeNetData.jcell_X_TEST_REQUEST 'jnone) (set! AuthorizeNetData.jcell_X_TEST_REQUEST "x_test_request"))
  AuthorizeNetData.jcell_X_TEST_REQUEST)
(define (AuthorizeNetData.jsetstatic_X_TEST_REQUEST value) (set! AuthorizeNetData.jcell_X_TEST_REQUEST value))

(define AuthorizeNetData.jcell_X_RELAY_RESPONSE 'jnone)
(define (AuthorizeNetData.jstatic_X_RELAY_RESPONSE)
  (when (eq? AuthorizeNetData.jcell_X_RELAY_RESPONSE 'jnone) (set! AuthorizeNetData.jcell_X_RELAY_RESPONSE "x_relay_response"))
  AuthorizeNetData.jcell_X_RELAY_RESPONSE)
(define (AuthorizeNetData.jsetstatic_X_RELAY_RESPONSE value) (set! AuthorizeNetData.jcell_X_RELAY_RESPONSE value))

(define AuthorizeNetData.jcell_X_DUPLICATE_WINDOW 'jnone)
(define (AuthorizeNetData.jstatic_X_DUPLICATE_WINDOW)
  (when (eq? AuthorizeNetData.jcell_X_DUPLICATE_WINDOW 'jnone) (set! AuthorizeNetData.jcell_X_DUPLICATE_WINDOW "x_duplicate_window"))
  AuthorizeNetData.jcell_X_DUPLICATE_WINDOW)
(define (AuthorizeNetData.jsetstatic_X_DUPLICATE_WINDOW value) (set! AuthorizeNetData.jcell_X_DUPLICATE_WINDOW value))

(define AuthorizeNetData.jcell_X_FIRST_NAME 'jnone)
(define (AuthorizeNetData.jstatic_X_FIRST_NAME)
  (when (eq? AuthorizeNetData.jcell_X_FIRST_NAME 'jnone) (set! AuthorizeNetData.jcell_X_FIRST_NAME "x_first_name"))
  AuthorizeNetData.jcell_X_FIRST_NAME)
(define (AuthorizeNetData.jsetstatic_X_FIRST_NAME value) (set! AuthorizeNetData.jcell_X_FIRST_NAME value))

(define AuthorizeNetData.jcell_X_LAST_NAME 'jnone)
(define (AuthorizeNetData.jstatic_X_LAST_NAME)
  (when (eq? AuthorizeNetData.jcell_X_LAST_NAME 'jnone) (set! AuthorizeNetData.jcell_X_LAST_NAME "x_last_name"))
  AuthorizeNetData.jcell_X_LAST_NAME)
(define (AuthorizeNetData.jsetstatic_X_LAST_NAME value) (set! AuthorizeNetData.jcell_X_LAST_NAME value))

(define AuthorizeNetData.jcell_X_COMPANY 'jnone)
(define (AuthorizeNetData.jstatic_X_COMPANY)
  (when (eq? AuthorizeNetData.jcell_X_COMPANY 'jnone) (set! AuthorizeNetData.jcell_X_COMPANY "x_company"))
  AuthorizeNetData.jcell_X_COMPANY)
(define (AuthorizeNetData.jsetstatic_X_COMPANY value) (set! AuthorizeNetData.jcell_X_COMPANY value))

(define AuthorizeNetData.jcell_X_ADDRESS 'jnone)
(define (AuthorizeNetData.jstatic_X_ADDRESS)
  (when (eq? AuthorizeNetData.jcell_X_ADDRESS 'jnone) (set! AuthorizeNetData.jcell_X_ADDRESS "x_address"))
  AuthorizeNetData.jcell_X_ADDRESS)
(define (AuthorizeNetData.jsetstatic_X_ADDRESS value) (set! AuthorizeNetData.jcell_X_ADDRESS value))

(define AuthorizeNetData.jcell_X_CITY 'jnone)
(define (AuthorizeNetData.jstatic_X_CITY)
  (when (eq? AuthorizeNetData.jcell_X_CITY 'jnone) (set! AuthorizeNetData.jcell_X_CITY "x_city"))
  AuthorizeNetData.jcell_X_CITY)
(define (AuthorizeNetData.jsetstatic_X_CITY value) (set! AuthorizeNetData.jcell_X_CITY value))

(define AuthorizeNetData.jcell_X_STATE 'jnone)
(define (AuthorizeNetData.jstatic_X_STATE)
  (when (eq? AuthorizeNetData.jcell_X_STATE 'jnone) (set! AuthorizeNetData.jcell_X_STATE "x_state"))
  AuthorizeNetData.jcell_X_STATE)
(define (AuthorizeNetData.jsetstatic_X_STATE value) (set! AuthorizeNetData.jcell_X_STATE value))

(define AuthorizeNetData.jcell_X_ZIP 'jnone)
(define (AuthorizeNetData.jstatic_X_ZIP)
  (when (eq? AuthorizeNetData.jcell_X_ZIP 'jnone) (set! AuthorizeNetData.jcell_X_ZIP "x_zip"))
  AuthorizeNetData.jcell_X_ZIP)
(define (AuthorizeNetData.jsetstatic_X_ZIP value) (set! AuthorizeNetData.jcell_X_ZIP value))

(define AuthorizeNetData.jcell_X_COUNTRY 'jnone)
(define (AuthorizeNetData.jstatic_X_COUNTRY)
  (when (eq? AuthorizeNetData.jcell_X_COUNTRY 'jnone) (set! AuthorizeNetData.jcell_X_COUNTRY "x_country"))
  AuthorizeNetData.jcell_X_COUNTRY)
(define (AuthorizeNetData.jsetstatic_X_COUNTRY value) (set! AuthorizeNetData.jcell_X_COUNTRY value))

(define AuthorizeNetData.jcell_X_PHONE 'jnone)
(define (AuthorizeNetData.jstatic_X_PHONE)
  (when (eq? AuthorizeNetData.jcell_X_PHONE 'jnone) (set! AuthorizeNetData.jcell_X_PHONE "x_phone"))
  AuthorizeNetData.jcell_X_PHONE)
(define (AuthorizeNetData.jsetstatic_X_PHONE value) (set! AuthorizeNetData.jcell_X_PHONE value))

(define AuthorizeNetData.jcell_X_FAX 'jnone)
(define (AuthorizeNetData.jstatic_X_FAX)
  (when (eq? AuthorizeNetData.jcell_X_FAX 'jnone) (set! AuthorizeNetData.jcell_X_FAX "x_fax"))
  AuthorizeNetData.jcell_X_FAX)
(define (AuthorizeNetData.jsetstatic_X_FAX value) (set! AuthorizeNetData.jcell_X_FAX value))

(define AuthorizeNetData.jcell_X_CUST_ID 'jnone)
(define (AuthorizeNetData.jstatic_X_CUST_ID)
  (when (eq? AuthorizeNetData.jcell_X_CUST_ID 'jnone) (set! AuthorizeNetData.jcell_X_CUST_ID "x_cust_id"))
  AuthorizeNetData.jcell_X_CUST_ID)
(define (AuthorizeNetData.jsetstatic_X_CUST_ID value) (set! AuthorizeNetData.jcell_X_CUST_ID value))

(define AuthorizeNetData.jcell_X_CUSTOMER_IP 'jnone)
(define (AuthorizeNetData.jstatic_X_CUSTOMER_IP)
  (when (eq? AuthorizeNetData.jcell_X_CUSTOMER_IP 'jnone) (set! AuthorizeNetData.jcell_X_CUSTOMER_IP "x_customer_ip"))
  AuthorizeNetData.jcell_X_CUSTOMER_IP)
(define (AuthorizeNetData.jsetstatic_X_CUSTOMER_IP value) (set! AuthorizeNetData.jcell_X_CUSTOMER_IP value))

(define AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID 'jnone)
(define (AuthorizeNetData.jstatic_X_CUSTOMER_TAX_ID)
  (when (eq? AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID 'jnone) (set! AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID "x_customer_tax_id"))
  AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID)
(define (AuthorizeNetData.jsetstatic_X_CUSTOMER_TAX_ID value) (set! AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID value))

(define AuthorizeNetData.jcell_X_EMAIL_CUSTOMER 'jnone)
(define (AuthorizeNetData.jstatic_X_EMAIL_CUSTOMER)
  (when (eq? AuthorizeNetData.jcell_X_EMAIL_CUSTOMER 'jnone) (set! AuthorizeNetData.jcell_X_EMAIL_CUSTOMER "x_email_customer"))
  AuthorizeNetData.jcell_X_EMAIL_CUSTOMER)
(define (AuthorizeNetData.jsetstatic_X_EMAIL_CUSTOMER value) (set! AuthorizeNetData.jcell_X_EMAIL_CUSTOMER value))

(define AuthorizeNetData.jcell_X_EMAIL 'jnone)
(define (AuthorizeNetData.jstatic_X_EMAIL)
  (when (eq? AuthorizeNetData.jcell_X_EMAIL 'jnone) (set! AuthorizeNetData.jcell_X_EMAIL "x_email"))
  AuthorizeNetData.jcell_X_EMAIL)
(define (AuthorizeNetData.jsetstatic_X_EMAIL value) (set! AuthorizeNetData.jcell_X_EMAIL value))

(define AuthorizeNetData.jcell_X_EMAIL_MERCHANT 'jnone)
(define (AuthorizeNetData.jstatic_X_EMAIL_MERCHANT)
  (when (eq? AuthorizeNetData.jcell_X_EMAIL_MERCHANT 'jnone) (set! AuthorizeNetData.jcell_X_EMAIL_MERCHANT "x_email_merchant"))
  AuthorizeNetData.jcell_X_EMAIL_MERCHANT)
(define (AuthorizeNetData.jsetstatic_X_EMAIL_MERCHANT value) (set! AuthorizeNetData.jcell_X_EMAIL_MERCHANT value))

(define AuthorizeNetData.jcell_X_INVOICE_NUM 'jnone)
(define (AuthorizeNetData.jstatic_X_INVOICE_NUM)
  (when (eq? AuthorizeNetData.jcell_X_INVOICE_NUM 'jnone) (set! AuthorizeNetData.jcell_X_INVOICE_NUM "x_invoice_num"))
  AuthorizeNetData.jcell_X_INVOICE_NUM)
(define (AuthorizeNetData.jsetstatic_X_INVOICE_NUM value) (set! AuthorizeNetData.jcell_X_INVOICE_NUM value))

(define AuthorizeNetData.jcell_X_DESCRIPTION 'jnone)
(define (AuthorizeNetData.jstatic_X_DESCRIPTION)
  (when (eq? AuthorizeNetData.jcell_X_DESCRIPTION 'jnone) (set! AuthorizeNetData.jcell_X_DESCRIPTION "x_description"))
  AuthorizeNetData.jcell_X_DESCRIPTION)
(define (AuthorizeNetData.jsetstatic_X_DESCRIPTION value) (set! AuthorizeNetData.jcell_X_DESCRIPTION value))

(define AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_FIRST_NAME)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME "x_ship_to_first_name"))
  AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_FIRST_NAME value) (set! AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME value))

(define AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_LAST_NAME)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME "x_ship_to_last_name"))
  AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_LAST_NAME value) (set! AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME value))

(define AuthorizeNetData.jcell_X_SHIP_TO_COMPANY 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_COMPANY)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_COMPANY 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_COMPANY "x_ship_to_company"))
  AuthorizeNetData.jcell_X_SHIP_TO_COMPANY)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_COMPANY value) (set! AuthorizeNetData.jcell_X_SHIP_TO_COMPANY value))

(define AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_ADDRESS)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS "x_ship_to_address"))
  AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_ADDRESS value) (set! AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS value))

(define AuthorizeNetData.jcell_X_SHIP_TO_CITY 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_CITY)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_CITY 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_CITY "x_ship_to_city"))
  AuthorizeNetData.jcell_X_SHIP_TO_CITY)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_CITY value) (set! AuthorizeNetData.jcell_X_SHIP_TO_CITY value))

(define AuthorizeNetData.jcell_X_SHIP_TO_STATE 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_STATE)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_STATE 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_STATE "x_ship_to_state"))
  AuthorizeNetData.jcell_X_SHIP_TO_STATE)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_STATE value) (set! AuthorizeNetData.jcell_X_SHIP_TO_STATE value))

(define AuthorizeNetData.jcell_X_SHIP_TO_ZIP 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_ZIP)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_ZIP 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_ZIP "x_ship_to_zip"))
  AuthorizeNetData.jcell_X_SHIP_TO_ZIP)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_ZIP value) (set! AuthorizeNetData.jcell_X_SHIP_TO_ZIP value))

(define AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY 'jnone)
(define (AuthorizeNetData.jstatic_X_SHIP_TO_COUNTRY)
  (when (eq? AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY 'jnone) (set! AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY "x_ship_to_country"))
  AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY)
(define (AuthorizeNetData.jsetstatic_X_SHIP_TO_COUNTRY value) (set! AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY value))

(define AuthorizeNetData.jcell_X_AMOUNT 'jnone)
(define (AuthorizeNetData.jstatic_X_AMOUNT)
  (when (eq? AuthorizeNetData.jcell_X_AMOUNT 'jnone) (set! AuthorizeNetData.jcell_X_AMOUNT "x_amount"))
  AuthorizeNetData.jcell_X_AMOUNT)
(define (AuthorizeNetData.jsetstatic_X_AMOUNT value) (set! AuthorizeNetData.jcell_X_AMOUNT value))

(define AuthorizeNetData.jcell_X_CURRENCY_CODE 'jnone)
(define (AuthorizeNetData.jstatic_X_CURRENCY_CODE)
  (when (eq? AuthorizeNetData.jcell_X_CURRENCY_CODE 'jnone) (set! AuthorizeNetData.jcell_X_CURRENCY_CODE "x_currency_code"))
  AuthorizeNetData.jcell_X_CURRENCY_CODE)
(define (AuthorizeNetData.jsetstatic_X_CURRENCY_CODE value) (set! AuthorizeNetData.jcell_X_CURRENCY_CODE value))

(define AuthorizeNetData.jcell_X_METHOD 'jnone)
(define (AuthorizeNetData.jstatic_X_METHOD)
  (when (eq? AuthorizeNetData.jcell_X_METHOD 'jnone) (set! AuthorizeNetData.jcell_X_METHOD "x_method"))
  AuthorizeNetData.jcell_X_METHOD)
(define (AuthorizeNetData.jsetstatic_X_METHOD value) (set! AuthorizeNetData.jcell_X_METHOD value))

(define AuthorizeNetData.jcell_X_TYPE 'jnone)
(define (AuthorizeNetData.jstatic_X_TYPE)
  (when (eq? AuthorizeNetData.jcell_X_TYPE 'jnone) (set! AuthorizeNetData.jcell_X_TYPE "x_type"))
  AuthorizeNetData.jcell_X_TYPE)
(define (AuthorizeNetData.jsetstatic_X_TYPE value) (set! AuthorizeNetData.jcell_X_TYPE value))

(define AuthorizeNetData.jcell_X_RECURRING_BILLING 'jnone)
(define (AuthorizeNetData.jstatic_X_RECURRING_BILLING)
  (when (eq? AuthorizeNetData.jcell_X_RECURRING_BILLING 'jnone) (set! AuthorizeNetData.jcell_X_RECURRING_BILLING "x_recurring_billing"))
  AuthorizeNetData.jcell_X_RECURRING_BILLING)
(define (AuthorizeNetData.jsetstatic_X_RECURRING_BILLING value) (set! AuthorizeNetData.jcell_X_RECURRING_BILLING value))

(define AuthorizeNetData.jcell_X_BANK_ABA_CODE 'jnone)
(define (AuthorizeNetData.jstatic_X_BANK_ABA_CODE)
  (when (eq? AuthorizeNetData.jcell_X_BANK_ABA_CODE 'jnone) (set! AuthorizeNetData.jcell_X_BANK_ABA_CODE "x_bank_aba_code"))
  AuthorizeNetData.jcell_X_BANK_ABA_CODE)
(define (AuthorizeNetData.jsetstatic_X_BANK_ABA_CODE value) (set! AuthorizeNetData.jcell_X_BANK_ABA_CODE value))

(define AuthorizeNetData.jcell_X_BANK_ACCT_NUM 'jnone)
(define (AuthorizeNetData.jstatic_X_BANK_ACCT_NUM)
  (when (eq? AuthorizeNetData.jcell_X_BANK_ACCT_NUM 'jnone) (set! AuthorizeNetData.jcell_X_BANK_ACCT_NUM "x_bank_acct_num"))
  AuthorizeNetData.jcell_X_BANK_ACCT_NUM)
(define (AuthorizeNetData.jsetstatic_X_BANK_ACCT_NUM value) (set! AuthorizeNetData.jcell_X_BANK_ACCT_NUM value))

(define AuthorizeNetData.jcell_X_BANK_ACCT_TYPE 'jnone)
(define (AuthorizeNetData.jstatic_X_BANK_ACCT_TYPE)
  (when (eq? AuthorizeNetData.jcell_X_BANK_ACCT_TYPE 'jnone) (set! AuthorizeNetData.jcell_X_BANK_ACCT_TYPE "x_bank_acct_type"))
  AuthorizeNetData.jcell_X_BANK_ACCT_TYPE)
(define (AuthorizeNetData.jsetstatic_X_BANK_ACCT_TYPE value) (set! AuthorizeNetData.jcell_X_BANK_ACCT_TYPE value))

(define AuthorizeNetData.jcell_X_BANK_NAME 'jnone)
(define (AuthorizeNetData.jstatic_X_BANK_NAME)
  (when (eq? AuthorizeNetData.jcell_X_BANK_NAME 'jnone) (set! AuthorizeNetData.jcell_X_BANK_NAME "x_bank_name"))
  AuthorizeNetData.jcell_X_BANK_NAME)
(define (AuthorizeNetData.jsetstatic_X_BANK_NAME value) (set! AuthorizeNetData.jcell_X_BANK_NAME value))

(define AuthorizeNetData.jcell_X_BANK_ACCT_NAME 'jnone)
(define (AuthorizeNetData.jstatic_X_BANK_ACCT_NAME)
  (when (eq? AuthorizeNetData.jcell_X_BANK_ACCT_NAME 'jnone) (set! AuthorizeNetData.jcell_X_BANK_ACCT_NAME "x_bank_acct_name"))
  AuthorizeNetData.jcell_X_BANK_ACCT_NAME)
(define (AuthorizeNetData.jsetstatic_X_BANK_ACCT_NAME value) (set! AuthorizeNetData.jcell_X_BANK_ACCT_NAME value))

(define AuthorizeNetData.jcell_X_ECHECK_TYPE 'jnone)
(define (AuthorizeNetData.jstatic_X_ECHECK_TYPE)
  (when (eq? AuthorizeNetData.jcell_X_ECHECK_TYPE 'jnone) (set! AuthorizeNetData.jcell_X_ECHECK_TYPE "x_echeck_type"))
  AuthorizeNetData.jcell_X_ECHECK_TYPE)
(define (AuthorizeNetData.jsetstatic_X_ECHECK_TYPE value) (set! AuthorizeNetData.jcell_X_ECHECK_TYPE value))

(define AuthorizeNetData.jcell_X_CARD_NUM 'jnone)
(define (AuthorizeNetData.jstatic_X_CARD_NUM)
  (when (eq? AuthorizeNetData.jcell_X_CARD_NUM 'jnone) (set! AuthorizeNetData.jcell_X_CARD_NUM "x_card_num"))
  AuthorizeNetData.jcell_X_CARD_NUM)
(define (AuthorizeNetData.jsetstatic_X_CARD_NUM value) (set! AuthorizeNetData.jcell_X_CARD_NUM value))

(define AuthorizeNetData.jcell_X_EXP_DATE 'jnone)
(define (AuthorizeNetData.jstatic_X_EXP_DATE)
  (when (eq? AuthorizeNetData.jcell_X_EXP_DATE 'jnone) (set! AuthorizeNetData.jcell_X_EXP_DATE "x_exp_date"))
  AuthorizeNetData.jcell_X_EXP_DATE)
(define (AuthorizeNetData.jsetstatic_X_EXP_DATE value) (set! AuthorizeNetData.jcell_X_EXP_DATE value))

(define AuthorizeNetData.jcell_X_CARD_CODE 'jnone)
(define (AuthorizeNetData.jstatic_X_CARD_CODE)
  (when (eq? AuthorizeNetData.jcell_X_CARD_CODE 'jnone) (set! AuthorizeNetData.jcell_X_CARD_CODE "x_card_code"))
  AuthorizeNetData.jcell_X_CARD_CODE)
(define (AuthorizeNetData.jsetstatic_X_CARD_CODE value) (set! AuthorizeNetData.jcell_X_CARD_CODE value))

(define AuthorizeNetData.jcell_X_TRANS_ID 'jnone)
(define (AuthorizeNetData.jstatic_X_TRANS_ID)
  (when (eq? AuthorizeNetData.jcell_X_TRANS_ID 'jnone) (set! AuthorizeNetData.jcell_X_TRANS_ID "x_trans_id"))
  AuthorizeNetData.jcell_X_TRANS_ID)
(define (AuthorizeNetData.jsetstatic_X_TRANS_ID value) (set! AuthorizeNetData.jcell_X_TRANS_ID value))

(define AuthorizeNetData.jcell_X_AUTH_CODE 'jnone)
(define (AuthorizeNetData.jstatic_X_AUTH_CODE)
  (when (eq? AuthorizeNetData.jcell_X_AUTH_CODE 'jnone) (set! AuthorizeNetData.jcell_X_AUTH_CODE "x_auth_code"))
  AuthorizeNetData.jcell_X_AUTH_CODE)
(define (AuthorizeNetData.jsetstatic_X_AUTH_CODE value) (set! AuthorizeNetData.jcell_X_AUTH_CODE value))

(define AuthorizeNetData.jcell_X_PO_NUM 'jnone)
(define (AuthorizeNetData.jstatic_X_PO_NUM)
  (when (eq? AuthorizeNetData.jcell_X_PO_NUM 'jnone) (set! AuthorizeNetData.jcell_X_PO_NUM "x_po_num"))
  AuthorizeNetData.jcell_X_PO_NUM)
(define (AuthorizeNetData.jsetstatic_X_PO_NUM value) (set! AuthorizeNetData.jcell_X_PO_NUM value))

(define AuthorizeNetData.jcell_X_TAX 'jnone)
(define (AuthorizeNetData.jstatic_X_TAX)
  (when (eq? AuthorizeNetData.jcell_X_TAX 'jnone) (set! AuthorizeNetData.jcell_X_TAX "x_tax"))
  AuthorizeNetData.jcell_X_TAX)
(define (AuthorizeNetData.jsetstatic_X_TAX value) (set! AuthorizeNetData.jcell_X_TAX value))

(define AuthorizeNetData.jcell_X_TAX_EXEMPT 'jnone)
(define (AuthorizeNetData.jstatic_X_TAX_EXEMPT)
  (when (eq? AuthorizeNetData.jcell_X_TAX_EXEMPT 'jnone) (set! AuthorizeNetData.jcell_X_TAX_EXEMPT "x_tax_exempt"))
  AuthorizeNetData.jcell_X_TAX_EXEMPT)
(define (AuthorizeNetData.jsetstatic_X_TAX_EXEMPT value) (set! AuthorizeNetData.jcell_X_TAX_EXEMPT value))

(define AuthorizeNetData.jcell_X_FREIGHT 'jnone)
(define (AuthorizeNetData.jstatic_X_FREIGHT)
  (when (eq? AuthorizeNetData.jcell_X_FREIGHT 'jnone) (set! AuthorizeNetData.jcell_X_FREIGHT "x_freight"))
  AuthorizeNetData.jcell_X_FREIGHT)
(define (AuthorizeNetData.jsetstatic_X_FREIGHT value) (set! AuthorizeNetData.jcell_X_FREIGHT value))

(define AuthorizeNetData.jcell_X_DUTY 'jnone)
(define (AuthorizeNetData.jstatic_X_DUTY)
  (when (eq? AuthorizeNetData.jcell_X_DUTY 'jnone) (set! AuthorizeNetData.jcell_X_DUTY "x_duty"))
  AuthorizeNetData.jcell_X_DUTY)
(define (AuthorizeNetData.jsetstatic_X_DUTY value) (set! AuthorizeNetData.jcell_X_DUTY value))

(define (AuthorizeNetData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AuthorizeNetData.jnew_0)
  (define this (new AuthorizeNetData% [jclass "AuthorizeNetData"]))
  (AuthorizeNetData.jinit_0 this)
  this)



