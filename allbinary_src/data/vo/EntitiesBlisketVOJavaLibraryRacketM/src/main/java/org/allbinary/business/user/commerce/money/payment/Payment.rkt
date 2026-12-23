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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Boolean.rkt"
  "./PaymentInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/control/crypt/SuperCrypt.rkt" (SuperCrypt.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/payment/types/CreditCardType.rkt" (CreditCardType.jstatic_MAXLEN)])
(lazy-require ["./PaymentData.rkt" (PaymentData.jstatic_ID PaymentData.jstatic_CHECKTYPE PaymentData.jstatic_MIN PaymentData.jstatic_MAX PaymentData.jstatic_NAME PaymentData.jstatic_TYPE PaymentData.jstatic_EXPIRATION PaymentData.jstatic_NUMBER PaymentData.jstatic_TENDERTYPE PaymentData.jstatic_TRANSACTIONTYPE PaymentData.jstatic_ABA PaymentData.jstatic_ACCOUNT PaymentData.jstatic_ACCOUNTTYPE PaymentData.jstatic_AUTHORIZATIONCODE PaymentData.jstatic_CHECKNUMBER PaymentData.jstatic_DRIVERSLICENSE PaymentData.jstatic_MAGNETICINKCHECKREADER PaymentData.jstatic_PAYMENT)])
(provide (all-defined-out))
(provide (all-from-out "./PaymentInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define Payment%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.Payment")
    (field [f_name JR.null])
    (field [f_expiration JR.null])
    (field [f_encryption JR.null])
    (field [f_number JR.null])
    (field [f_id JR.null])
    (field [f_type JR.null])
    (field [f_tenderType JR.null])
    (field [f_transactionType JR.null])
    (field [f_aba JR.null])
    (field [f_account JR.null])
    (field [f_accountType JR.null])
    (field [f_authorizationCode JR.null])
    (field [f_checkNumber JR.null])
    (field [f_checkType JR.null])
    (field [f_driversLicense JR.null])
    (field [f_magneticInkCheckReader JR.null])
    (field [f_isDefault #f])
    (define/public (jm_isValid_0)
    (let ([_stringUtil JR.null][_aFalse JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _aFalse #f)
        (when (or (JR.null? (JR.get-field f_name this)) (eq? (JR.compareTo (JR.get-field f_name this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0))
            (begin
            (jreturn _aFalse)))
        (when (or (JR.null? (JR.get-field f_type this)) (eq? (JR.compareTo (JR.get-field f_type this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0))
            (begin
            (jreturn _aFalse)))
        (when (or (JR.null? (JR.get-field f_expiration this)) (eq? (JR.compareTo (JR.get-field f_expiration this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0))
            (begin
            (jreturn _aFalse)))
        (when (or (JR.null? (JR.get-field f_number this)) (eq? (JR.compareTo (JR.get-field f_number this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0))
            (begin
            (jreturn _aFalse)))
        (when (> (string-length (JR.get-field f_number this)) (CreditCardType.jstatic_MAXLEN))
            (begin
            (jreturn _aFalse)))
        (jreturn #t))))
    (define/public (jm_setTenderType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tenderType this _value))))
    (define/public (jm_setTransactionType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transactionType this _value))))
    (define/public (jm_setAuthorizationCode_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_authorizationCode this _value))))
    (define/public (jm_setCheckType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_checkType this _value))))
    (define/public (jm_setCheckNumber_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_checkNumber this _value))))
    (define/public (jm_setDriversLicense_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_driversLicense this _value))))
    (define/public (jm_setMagneticInkCheckReader_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_magneticInkCheckReader this _value))))
    (define/public (jm_setAba_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_aba this _value))))
    (define/public (jm_setAccountType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_accountType this _value))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _value))))
    (define/public (jm_setExpiration_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_expiration this _value))))
    (define/public (jm_setNumber_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_number this _value))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/public (jm_getExpiration_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_expiration this)))))
    (define/public (jm_getEncryption_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_encryption this)))))
    (define/public (jm_getNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_number this)))))
    (define/public (jm_getTenderType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tenderType this)))))
    (define/public (jm_getTransactionType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transactionType this)))))
    (define/public (jm_getAba_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_aba this)))))
    (define/public (jm_getAccount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_account this)))))
    (define/public (jm_getAccountType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_accountType this)))))
    (define/public (jm_getAuthorizationCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_authorizationCode this)))))
    (define/public (jm_getCheckNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_checkNumber this)))))
    (define/public (jm_getCheckType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_checkType this)))))
    (define/public (jm_getDriversLicense_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_driversLicense this)))))
    (define/public (jm_getMagneticInkCheckReader_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_magneticInkCheckReader this)))))
    (define/public (jm_getLastFour_0)
    (let ()
      (let/ec jreturn
        (if (and (> (string-length (JR.get-field f_number this)) (PaymentData.jstatic_MIN)) (<= (string-length (JR.get-field f_number this)) (PaymentData.jstatic_MAX)))
            (begin
            (jreturn (JR.substring (JR.get-field f_number this) (JR.i32 (- (string-length (JR.get-field f_number this)) 4)))))
            (begin
            (jreturn "Invalid #"))))))
    (define/public (jm_isDefault_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isDefault this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_NAME) (JR.get-field f_name this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_TYPE) (JR.get-field f_type this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_EXPIRATION) (JR.get-field f_expiration this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_NUMBER) (JR.send this jm_getLastFour_0))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_TENDERTYPE) (JR.get-field f_tenderType this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_TRANSACTIONTYPE) (JR.get-field f_transactionType this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_ABA) (JR.get-field f_aba this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_ACCOUNT) (JR.get-field f_account this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_ACCOUNTTYPE) (JR.get-field f_accountType this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_AUTHORIZATIONCODE) (JR.get-field f_authorizationCode this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_CHECKNUMBER) (JR.get-field f_checkNumber this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_DRIVERSLICENSE) (JR.get-field f_driversLicense this))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_MAGNETICINKCHECKREADER) (JR.get-field f_magneticInkCheckReader this))
        (if (JR.get-field f_isDefault this)
            (begin
            (JR.send _hashMap jm_put_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0))))
            (begin
            (JR.send _hashMap jm_put_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (PaymentData.jstatic_PAYMENT) _hashMap))
        (jreturn _node))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (Payment.jclassValue) Payment%)
(JR.registerType "Payment" Payment%)

(define (Payment.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap"))
         ((lambda (_payment)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ([_def JR.null])
      (let/ec jreturn
        (JR.set-field! f_name this (JR.send _payment jm_get_1 (PaymentData.jstatic_NAME)))
        (JR.set-field! f_type this (JR.send _payment jm_get_1 (PaymentData.jstatic_TYPE)))
        (JR.set-field! f_expiration this (JR.send _payment jm_get_1 (PaymentData.jstatic_EXPIRATION)))
        (JR.set-field! f_encryption this (JR.send _payment jm_get_1 (JR.get-field f_ENCRYPTION (EntryData.jm_getInstance_0))))
        (JR.set-field! f_number this (JR.send (SuperCrypt.jnew_1 (JR.i32 (JR.toIntegral (JR.get-field f_encryption this)))) jm_decrypt_1 (JR.send _payment jm_get_1 (PaymentData.jstatic_NUMBER))))
        (JR.set-field! f_id this (JR.send _payment jm_get_1 (PaymentData.jstatic_ID)))
        (set! _def (JR.send _payment jm_get_1 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0))))
        (if (and (not (JR.null? _def)) (eq? (JR.compareTo _def (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0))) 0))
            (begin
            (JR.set-field! f_isDefault this #t))
            (begin
            (JR.set-field! f_isDefault this #f)))
        (JR.set-field! f_tenderType this (JR.send _payment jm_get_1 (PaymentData.jstatic_TENDERTYPE)))
        (JR.set-field! f_transactionType this (JR.send _payment jm_get_1 (PaymentData.jstatic_TRANSACTIONTYPE)))
        (JR.set-field! f_aba this (JR.send _payment jm_get_1 (PaymentData.jstatic_ABA)))
        (JR.set-field! f_account this (JR.send _payment jm_get_1 (PaymentData.jstatic_ACCOUNT)))
        (JR.set-field! f_accountType this (JR.send _payment jm_get_1 (PaymentData.jstatic_ACCOUNTTYPE)))
        (JR.set-field! f_authorizationCode this (JR.send _payment jm_get_1 (PaymentData.jstatic_AUTHORIZATIONCODE)))
        (JR.set-field! f_checkNumber this (JR.send _payment jm_get_1 (PaymentData.jstatic_CHECKNUMBER)))
        (JR.set-field! f_checkType this (JR.send _payment jm_get_1 (PaymentData.jstatic_CHECKTYPE)))
        (JR.set-field! f_driversLicense this (JR.send _payment jm_get_1 (PaymentData.jstatic_DRIVERSLICENSE)))
        (JR.set-field! f_magneticInkCheckReader this (JR.send _payment jm_get_1 (PaymentData.jstatic_MAGNETICINKCHECKREADER)))))) jp1)]
        [else
         ((lambda (_request)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_NAME)))
        (JR.set-field! f_type this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_TYPE)))
        (JR.set-field! f_expiration this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_EXPIRATION)))
        (JR.set-field! f_number this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_NUMBER)))
        (JR.set-field! f_tenderType this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_TENDERTYPE)))
        (JR.set-field! f_transactionType this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_TRANSACTIONTYPE)))
        (JR.set-field! f_aba this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_ABA)))
        (JR.set-field! f_account this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_ACCOUNT)))
        (JR.set-field! f_accountType this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_ACCOUNTTYPE)))
        (JR.set-field! f_authorizationCode this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_AUTHORIZATIONCODE)))
        (JR.set-field! f_checkNumber this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_CHECKNUMBER)))
        (JR.set-field! f_checkType this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_CHECKTYPE)))
        (JR.set-field! f_driversLicense this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_DRIVERSLICENSE)))
        (JR.set-field! f_magneticInkCheckReader this (JR.send _request jm_getParameter_1 (PaymentData.jstatic_MAGNETICINKCHECKREADER)))))) jp1)]))

(define (Payment.jnew_1 jp1)
  (define this (new Payment% [jclass "Payment"]))
  (Payment.jinit_1 this jp1)
  this)

(define (Payment.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_isDefault this #f)
    (let ()
      (let/ec jreturn (void))))
(define (Payment.jnew_0)
  (define this (new Payment% [jclass "Payment"]))
  (Payment.jinit_0 this)
  this)



