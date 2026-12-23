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
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "./TransactionResultInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/tokens/Tokenizer.rkt" (Tokenizer.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./PaymentTransactionKeysFactory.rkt" (PaymentTransactionKeysFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransactionResultInterface.rkt"))

(define TransactionResult%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_keyValuePairs JR.null])
    (field [f_result JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_result this)))))
    (define/public (jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_keyValuePairs this)))))
    (define/public (jm_getAllPossibleKeys_0)
    (let ([_paymentTransactionKeysFactory JR.null][_verisignResponseKeys JR.null])
      (let/ec jreturn
        (set! _paymentTransactionKeysFactory (PaymentTransactionKeysFactory.jm_getInstance_0))
        (set! _verisignResponseKeys (BasicArrayListD.jnew_0))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_RESULT _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_PNREF _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_RESPMSG _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_AUTHCODE _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_AVSADDR _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_AVSZIP _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_ORIGRESULT _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_STATUS _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_FRAUDCODE _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_FRAUDMSG _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_ERRCODE _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_SCORE _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_REASON1 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_REASON2 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_REASON3 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION1 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION2 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION3 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION4 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION5 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION6 _paymentTransactionKeysFactory)))
        (JR.send _verisignResponseKeys jm_add_1 (JR.toString (JR.get-field f_EXCEPTION7 _paymentTransactionKeysFactory)))
        (jreturn _verisignResponseKeys))))
    (define/public (jm_getValues_0)
    (let ([_keyVector JR.null][_valueVector JR.null][_size JR.null][_key JR.null][_stringUtil JR.null][_i JR.null])
      (let/ec jreturn
        (set! _keyVector (JR.send this jm_getAllPossibleKeys_0))
        (set! _valueVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send _keyVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _key (JR.send _keyVector jm_get_1 _i))
            (if (JR.send (JR.get-field f_keyValuePairs this) jm_containsKey_1 _key)
                (begin
                (JR.send _valueVector jm_add_1 (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 _key)))
                (begin
                (set! _stringUtil (StringUtil.jm_getInstance_0))
                (JR.send _valueVector jm_add_1 (JR.get-field f_EMPTY_STRING _stringUtil)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _valueVector))))
    (define/public (jm_getPnRef_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_PNREF (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getRespMsg_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_RESPMSG (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_RESULT (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getScore_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_SCORE (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getStatus_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_STATUS (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getFraudCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_FRAUDCODE (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getFraudMsg_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_FRAUDMSG (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getOrigResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_ORIGRESULT (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getAvsAddr_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_AVSADDR (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getAvsZip_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_AVSZIP (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getErrCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_ERRCODE (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException1_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION1 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION2 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException3_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION3 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException4_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION4 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException5_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION5 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException6_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION6 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getException7_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_EXCEPTION7 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getReason1_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_REASON1 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getReason2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_REASON2 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))
    (define/public (jm_getReason3_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_keyValuePairs this) jm_get_1 (JR.toString (JR.get-field f_REASON3 (PaymentTransactionKeysFactory.jm_getInstance_0))))))))))
(define (TransactionResult.jclassValue) TransactionResult%)
(JR.registerType "TransactionResult" TransactionResult%)

(define (TransactionResult.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_result)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ([_tokenizer JR.null][_tokens JR.null][_tokenizer2 JR.null][_hashtable JR.null][_exceptionMessage JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _exceptionMessage "TransactionResult Constructor Failed")
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _exceptionMessage this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))])
            (JR.set-field! f_result this _result)
            (set! _tokenizer (Tokenizer.jnew_1 (JR.get-field f_AMPERSAND (CommonSeps.jm_getInstance_0))))
            (set! _tokens (JR.send _tokenizer jm_getTokensFromString_2 _result (BasicArrayListD.jnew_0)))
            (set! _tokenizer2 (Tokenizer.jnew_1 (JR.get-field f_EQUALS (CommonSeps.jm_getInstance_0))))
            (set! _hashtable (JR.send _tokenizer2 jm_getTokens_1 _tokens))
            (JR.send (JR.get-field f_keyValuePairs this) jm_putAll_1 _hashtable))))) jp1)]
        [else
         ((lambda (_keyValuePairs)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (set! _keyValuePairs _keyValuePairs)
        (JR.set-field! f_result this "Needs to have the hashmap converted to string for other constructor")))) jp1)]))

(define (TransactionResult.jnew_1 jp1)
  (define this (new TransactionResult% [jclass "TransactionResult"]))
  (TransactionResult.jinit_1 this jp1)
  this)



