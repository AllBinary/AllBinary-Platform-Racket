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
;; package org.allbinary.business.user.commerce.money.payment.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "./PaymentGatewayInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME UserData.jstatic_PASSWORD)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_METHOD)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/control/crypt/SuperCrypt.rkt" (SuperCrypt.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME PaymentGatewayData.jstatic_MODE PaymentGatewayData.jstatic_TESTPROTOCOL PaymentGatewayData.jstatic_TESTSERVER PaymentGatewayData.jstatic_TESTPORT PaymentGatewayData.jstatic_TESTPATH PaymentGatewayData.jstatic_SERVERPROTOCOL PaymentGatewayData.jstatic_SERVER PaymentGatewayData.jstatic_SERVERPORT PaymentGatewayData.jstatic_SERVERPATH PaymentGatewayData.jstatic_TIMEOUT PaymentGatewayData.jstatic_PROXYPROTOCOL PaymentGatewayData.jstatic_PROXYSERVER PaymentGatewayData.jstatic_PROXYPORT PaymentGatewayData.jstatic_PROXYPATH PaymentGatewayData.jstatic_PROXYUSERNAME PaymentGatewayData.jstatic_PROXYPASSWORD PaymentGatewayData.jstatic_PROXYTIMEOUT PaymentGatewayData.jstatic_SPECIAL9 PaymentGatewayData.jstatic_SPECIAL1 PaymentGatewayData.jstatic_SPECIAL2 PaymentGatewayData.jstatic_SPECIAL3 PaymentGatewayData.jstatic_SPECIAL4 PaymentGatewayData.jstatic_SPECIAL5 PaymentGatewayData.jstatic_SPECIAL6 PaymentGatewayData.jstatic_SPECIAL7 PaymentGatewayData.jstatic_SPECIAL8 PaymentGatewayData.jstatic_CRYPTNUM)])
(lazy-require ["./PaymentGatewayPrimaryKey.rkt" (PaymentGatewayPrimaryKey.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./PaymentGatewayInterface.rkt"))

(define PaymentGateway%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway")
    (field [f_storeName JR.null])
    (field [f_name JR.null])
    (field [f_enable JR.null])
    (field [f_paymentMethod JR.null])
    (field [f_mode JR.null])
    (field [f_testProtocol JR.null])
    (field [f_testServer JR.null])
    (field [f_testPort JR.null])
    (field [f_testPath JR.null])
    (field [f_serverProtocol JR.null])
    (field [f_server JR.null])
    (field [f_serverPort JR.null])
    (field [f_serverPath JR.null])
    (field [f_timeout JR.null])
    (field [f_userName JR.null])
    (field [f_password JR.null])
    (field [f_proxyProtocol JR.null])
    (field [f_proxyServer JR.null])
    (field [f_proxyPort JR.null])
    (field [f_proxyPath JR.null])
    (field [f_proxyUserName JR.null])
    (field [f_proxyPassword JR.null])
    (field [f_proxyTimeout JR.null])
    (field [f_special1 JR.null])
    (field [f_special2 JR.null])
    (field [f_special3 JR.null])
    (field [f_special4 JR.null])
    (field [f_special5 JR.null])
    (field [f_special6 JR.null])
    (field [f_special7 JR.null])
    (field [f_special8 JR.null])
    (field [f_special9 JR.null])
    (field [f_lastModified JR.null])
    (field [f_timeEntered JR.null])
    (define/public (jm_getFormData_1 _hashMap)
    (let ([_stringUtil JR.null][_empty JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _empty (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.set-field! f_storeName this (JR.send _hashMap jm_get_1 (JR.toString (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)))))
        (JR.set-field! f_name this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_NAME))))
        (JR.set-field! f_enable this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.toString (JR.get-field f_ENABLE (EntryData.jm_getInstance_0))))))
        (JR.set-field! f_paymentMethod this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.toString (PaymentData.jstatic_METHOD)))))
        (JR.set-field! f_mode this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_MODE)))))
        (JR.set-field! f_testProtocol this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_TESTPROTOCOL)))))
        (JR.set-field! f_testServer this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_TESTSERVER)))))
        (JR.set-field! f_testPort this (JR.send _stringUtil jm_getNonNull_1 (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_TESTPORT)))))
        (JR.set-field! f_testPath this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_TESTPATH))))
        (when (JR.null? (JR.get-field f_testPath this))
            (begin
            (JR.set-field! f_testPath this _empty)))
        (JR.set-field! f_serverProtocol this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SERVERPROTOCOL))))
        (when (JR.null? (JR.get-field f_serverProtocol this))
            (begin
            (JR.set-field! f_serverProtocol this _empty)))
        (JR.set-field! f_server this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SERVER))))
        (when (JR.null? (JR.get-field f_server this))
            (begin
            (JR.set-field! f_server this _empty)))
        (JR.set-field! f_serverPort this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SERVERPORT))))
        (when (JR.null? (JR.get-field f_serverPort this))
            (begin
            (JR.set-field! f_serverPort this _empty)))
        (JR.set-field! f_serverPath this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SERVERPATH))))
        (when (JR.null? (JR.get-field f_serverPath this))
            (begin
            (JR.set-field! f_serverPath this _empty)))
        (JR.set-field! f_userName this (JR.send _hashMap jm_get_1 (JR.toString (UserData.jstatic_USERNAME))))
        (when (JR.null? (JR.get-field f_userName this))
            (begin
            (JR.set-field! f_userName this _empty)))
        (JR.set-field! f_password this (JR.send _hashMap jm_get_1 (JR.toString (UserData.jstatic_PASSWORD))))
        (when (JR.null? (JR.get-field f_password this))
            (begin
            (JR.set-field! f_password this _empty)))
        (JR.set-field! f_timeout this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_TIMEOUT))))
        (when (JR.null? (JR.get-field f_timeout this))
            (begin
            (JR.set-field! f_timeout this _empty)))
        (JR.set-field! f_proxyProtocol this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPROTOCOL))))
        (when (JR.null? (JR.get-field f_proxyProtocol this))
            (begin
            (JR.set-field! f_proxyProtocol this _empty)))
        (JR.set-field! f_proxyServer this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYSERVER))))
        (when (JR.null? (JR.get-field f_proxyServer this))
            (begin
            (JR.set-field! f_proxyServer this _empty)))
        (JR.set-field! f_proxyPort this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPORT))))
        (when (JR.null? (JR.get-field f_proxyPort this))
            (begin
            (JR.set-field! f_proxyPort this _empty)))
        (JR.set-field! f_proxyPath this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPATH))))
        (when (JR.null? (JR.get-field f_proxyPath this))
            (begin
            (JR.set-field! f_proxyPath this _empty)))
        (JR.set-field! f_proxyUserName this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYUSERNAME))))
        (when (JR.null? (JR.get-field f_proxyUserName this))
            (begin
            (JR.set-field! f_proxyUserName this _empty)))
        (JR.set-field! f_proxyPassword this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPASSWORD))))
        (when (JR.null? (JR.get-field f_proxyPassword this))
            (begin
            (JR.set-field! f_proxyPassword this _empty)))
        (JR.set-field! f_proxyTimeout this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_PROXYTIMEOUT))))
        (when (JR.null? (JR.get-field f_proxyTimeout this))
            (begin
            (JR.set-field! f_proxyTimeout this _empty)))
        (JR.set-field! f_special1 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL1))))
        (when (JR.null? (JR.get-field f_special1 this))
            (begin
            (JR.set-field! f_special1 this _empty)))
        (JR.set-field! f_special2 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL2))))
        (when (JR.null? (JR.get-field f_special2 this))
            (begin
            (JR.set-field! f_special2 this _empty)))
        (JR.set-field! f_special3 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL3))))
        (when (JR.null? (JR.get-field f_special3 this))
            (begin
            (JR.set-field! f_special3 this _empty)))
        (JR.set-field! f_special4 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL4))))
        (when (JR.null? (JR.get-field f_special4 this))
            (begin
            (JR.set-field! f_special4 this _empty)))
        (JR.set-field! f_special5 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL5))))
        (when (JR.null? (JR.get-field f_special5 this))
            (begin
            (JR.set-field! f_special5 this _empty)))
        (JR.set-field! f_special6 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL6))))
        (when (JR.null? (JR.get-field f_special6 this))
            (begin
            (JR.set-field! f_special6 this _empty)))
        (JR.set-field! f_special7 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL7))))
        (when (JR.null? (JR.get-field f_special7 this))
            (begin
            (JR.set-field! f_special7 this _empty)))
        (JR.set-field! f_special8 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL8))))
        (when (JR.null? (JR.get-field f_special8 this))
            (begin
            (JR.set-field! f_special8 this _empty)))
        (JR.set-field! f_special9 this (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL9))))
        (when (JR.null? (JR.get-field f_special9 this))
            (begin
            (JR.set-field! f_special9 this _empty)))
        (JR.set-field! f_lastModified this (JR.send _hashMap jm_get_1 (JR.toString (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))))
        (when (JR.null? (JR.get-field f_lastModified this))
            (begin
            (JR.set-field! f_lastModified this _empty)))
        (JR.set-field! f_timeEntered this (JR.send _hashMap jm_get_1 (JR.toString (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))))
        (when (JR.null? (JR.get-field f_timeEntered this))
            (begin
            (JR.set-field! f_timeEntered this _empty))))))
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeName this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getEnable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_enable this)))))
    (define/public (jm_getPaymentMethod_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_paymentMethod this)))))
    (define/public (jm_getMode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mode this)))))
    (define/public (jm_getTestProtocol_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testProtocol this)))))
    (define/public (jm_getTestServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testServer this)))))
    (define/public (jm_getTestPort_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testPort this)))))
    (define/public (jm_getTestPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testPath this)))))
    (define/public (jm_getServerProtocol_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_serverProtocol this)))))
    (define/public (jm_getServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_server this)))))
    (define/public (jm_getServerPort_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_serverPort this)))))
    (define/public (jm_getServerPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_serverPath this)))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_password this)))))
    (define/public (jm_getProxyProtocol_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyProtocol this)))))
    (define/public (jm_getProxyServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyServer this)))))
    (define/public (jm_getProxyPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyPath this)))))
    (define/public (jm_getProxyPort_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyPort this)))))
    (define/public (jm_getProxyUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyUserName this)))))
    (define/public (jm_getProxyPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyPassword this)))))
    (define/public (jm_getTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeout this)))))
    (define/public (jm_getProxyTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_proxyTimeout this)))))
    (define/public (jm_getSpecial1_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special1 this)))))
    (define/public (jm_getSpecial2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special2 this)))))
    (define/public (jm_getSpecial3_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special3 this)))))
    (define/public (jm_getSpecial4_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special4 this)))))
    (define/public (jm_getSpecial5_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special5 this)))))
    (define/public (jm_getSpecial6_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special6 this)))))
    (define/public (jm_getSpecial7_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special7 this)))))
    (define/public (jm_getSpecial8_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special8 this)))))
    (define/public (jm_getSpecial9_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special9 this)))))
    (define/public (jm_getLastModified_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastModified this)))))
    (define/public (jm_getTimeEntered_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeEntered this)))))
    (define/public (jm_setEnable_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_enable this _value))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _value))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setPaymentMethod_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paymentMethod this _value))))
    (define/public (jm_setMode_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mode this _value))))
    (define/public (jm_setTestProtocol_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testProtocol this _value))))
    (define/public (jm_setTestServer_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testServer this _value))))
    (define/public (jm_setTestPort_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testPort this _value))))
    (define/public (jm_setTestPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testPath this _value))))
    (define/public (jm_setServerProtocol_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_serverProtocol this _value))))
    (define/public (jm_setServer_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_server this _value))))
    (define/public (jm_setServerPort_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_serverPort this _value))))
    (define/public (jm_setServerPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_serverPath this _value))))
    (define/public (jm_setTimeout_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeout this _value))))
    (define/public (jm_setUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this _value))))
    (define/public (jm_setPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_password this _value))))
    (define/public (jm_setProxyProtocol_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyProtocol this _value))))
    (define/public (jm_setProxyServer_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyServer this _value))))
    (define/public (jm_setProxyPort_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyPort this _value))))
    (define/public (jm_setProxyPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyPath this _value))))
    (define/public (jm_setProxyUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyUserName this _value))))
    (define/public (jm_setProxyPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyPassword this _value))))
    (define/public (jm_setProxyTimeout_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_proxyTimeout this _value))))
    (define/public (jm_setSpecial1_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special1 this _value))))
    (define/public (jm_setSpecial2_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special2 this _value))))
    (define/public (jm_setSpecial3_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special3 this _value))))
    (define/public (jm_setSpecial4_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special4 this _value))))
    (define/public (jm_setSpecial5_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special5 this _value))))
    (define/public (jm_setSpecial6_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special6 this _value))))
    (define/public (jm_setSpecial7_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special7 this _value))))
    (define/public (jm_setSpecial8_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special8 this _value))))
    (define/public (jm_setSpecial9_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special9 this _value))))
    (define/public (jm_setLastModified_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastModified this _value))))
    (define/public (jm_setTimeEntered_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeEntered this _value))))
    (define/public (jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_toHashMap_1 #t)))))
    (define/public (jm_toHashMap_1 _isEncrypted)
    (let ([_paymentGatewayHashMap JR.null][_superCrypt JR.null])
      (let/ec jreturn
        (set! _paymentGatewayHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)) (JR.get-field f_enable this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) (JR.get-field f_storeName this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.send this jm_getName_0))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentData.jstatic_METHOD)) (JR.get-field f_paymentMethod this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_MODE)) (JR.get-field f_mode this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_TESTPROTOCOL)) (JR.get-field f_testProtocol this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_TESTSERVER)) (JR.get-field f_testServer this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_TESTPORT)) (JR.get-field f_testPort this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_TESTPATH)) (JR.get-field f_testPath this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SERVERPROTOCOL)) (JR.get-field f_serverProtocol this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SERVER)) (JR.get-field f_server this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SERVERPORT)) (JR.get-field f_serverPort this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SERVERPATH)) (JR.get-field f_serverPath this))
        (if _isEncrypted
            (begin
            (set! _superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (UserData.jstatic_USERNAME)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_userName this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (UserData.jstatic_PASSWORD)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_password this))))
            (begin
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (UserData.jstatic_USERNAME)) (JR.get-field f_userName this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (UserData.jstatic_PASSWORD)) (JR.get-field f_password this))))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_TIMEOUT)) (JR.get-field f_timeout this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYPROTOCOL)) (JR.get-field f_proxyProtocol this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYSERVER)) (JR.get-field f_proxyServer this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYPORT)) (JR.get-field f_proxyPort this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYPATH)) (JR.get-field f_proxyPath this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYUSERNAME)) (JR.get-field f_proxyUserName this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYPASSWORD)) (JR.get-field f_proxyPassword this))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PROXYTIMEOUT)) (JR.get-field f_proxyTimeout this))
        (if _isEncrypted
            (begin
            (set! _superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special1 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special2 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special3 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special4 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special5 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special6 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special7 this)))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)) (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special8 this))))
            (begin
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)) (JR.get-field f_special1 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)) (JR.get-field f_special2 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)) (JR.get-field f_special3 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)) (JR.get-field f_special4 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)) (JR.get-field f_special5 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)) (JR.get-field f_special6 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)) (JR.get-field f_special7 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)) (JR.get-field f_special8 this))
            (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL9)) (JR.get-field f_special9 this))))
        (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0))) (JR.get-field f_lastModified this))
        (jreturn _paymentGatewayHashMap))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_toVector_1 #t)))))
    (define/public (jm_toVector_1 _isEncrypted)
    (let ([_updateVector JR.null][_superCrypt JR.null])
      (let/ec jreturn
        (set! _updateVector (BasicArrayListD.jnew_0))
        (JR.send _updateVector jm_add_1 (JR.get-field f_enable this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_storeName this))
        (JR.send _updateVector jm_add_1 (JR.send this jm_getName_0))
        (JR.send _updateVector jm_add_1 (JR.get-field f_paymentMethod this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_mode this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_testProtocol this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_testServer this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_testPort this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_testPath this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_serverProtocol this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_server this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_serverPort this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_serverPath this))
        (if _isEncrypted
            (begin
            (set! _superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_userName this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_password this))))
            (begin
            (JR.send _updateVector jm_add_1 (JR.get-field f_userName this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_password this))))
        (JR.send _updateVector jm_add_1 (JR.get-field f_timeout this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyProtocol this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyServer this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyPort this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyPath this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyUserName this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyPassword this))
        (JR.send _updateVector jm_add_1 (JR.get-field f_proxyTimeout this))
        (if _isEncrypted
            (begin
            (set! _superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special1 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special2 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special3 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special4 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special5 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special6 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special7 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special8 this)))
            (JR.send _updateVector jm_add_1 (JR.send _superCrypt jm_encrypt_1 (JR.get-field f_special9 this))))
            (begin
            (JR.send _updateVector jm_add_1 (JR.get-field f_special1 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special2 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special3 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special4 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special5 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special6 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special7 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special8 this))
            (JR.send _updateVector jm_add_1 (JR.get-field f_special9 this))))
        (jreturn _updateVector))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (PaymentGatewayPrimaryKey.jnew_2 (JR.send this jm_getStoreName_0) (JR.send this jm_getName_0))))))))
(define (PaymentGateway.jclassValue) PaymentGateway%)
(JR.registerType "PaymentGateway" PaymentGateway%)

(define (PaymentGateway.jinit_1 this _hashMap)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 _hashMap))))
(define (PaymentGateway.jnew_1 _hashMap)
  (define this (new PaymentGateway% [jclass "PaymentGateway"]))
  (PaymentGateway.jinit_1 this _hashMap)
  this)



