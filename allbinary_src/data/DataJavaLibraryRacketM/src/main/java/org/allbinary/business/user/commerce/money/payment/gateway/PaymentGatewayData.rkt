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
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentGatewayData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData")
    (field [f_key JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))))
(define (PaymentGatewayData.jclassValue) PaymentGatewayData%)
(JR.registerType "PaymentGatewayData" PaymentGatewayData%)

(define PaymentGatewayData.jcell_CRYPTNUM 'jnone)
(define (PaymentGatewayData.jstatic_CRYPTNUM)
  (when (eq? PaymentGatewayData.jcell_CRYPTNUM 'jnone) (set! PaymentGatewayData.jcell_CRYPTNUM 5))
  PaymentGatewayData.jcell_CRYPTNUM)
(define (PaymentGatewayData.jsetstatic_CRYPTNUM value) (set! PaymentGatewayData.jcell_CRYPTNUM value))

(define PaymentGatewayData.jcell_ID 'jnone)
(define (PaymentGatewayData.jstatic_ID)
  (when (eq? PaymentGatewayData.jcell_ID 'jnone) (set! PaymentGatewayData.jcell_ID (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_ID")))
  PaymentGatewayData.jcell_ID)
(define (PaymentGatewayData.jsetstatic_ID value) (set! PaymentGatewayData.jcell_ID value))

(define PaymentGatewayData.jcell_NAME 'jnone)
(define (PaymentGatewayData.jstatic_NAME)
  (when (eq? PaymentGatewayData.jcell_NAME 'jnone) (set! PaymentGatewayData.jcell_NAME (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_NAME")))
  PaymentGatewayData.jcell_NAME)
(define (PaymentGatewayData.jsetstatic_NAME value) (set! PaymentGatewayData.jcell_NAME value))

(define PaymentGatewayData.jcell_VALUE 'jnone)
(define (PaymentGatewayData.jstatic_VALUE)
  (when (eq? PaymentGatewayData.jcell_VALUE 'jnone) (set! PaymentGatewayData.jcell_VALUE (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_VALUE")))
  PaymentGatewayData.jcell_VALUE)
(define (PaymentGatewayData.jsetstatic_VALUE value) (set! PaymentGatewayData.jcell_VALUE value))

(define PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE 'jnone)
(define (PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)
  (when (eq? PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE 'jnone) (set! PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")))
  PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)
(define (PaymentGatewayData.jsetstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE value) (set! PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE value))

(define PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE 'jnone)
(define (PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)
  (when (eq? PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE 'jnone) (set! PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")))
  PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)
(define (PaymentGatewayData.jsetstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE value) (set! PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE value))

(define PaymentGatewayData.jcell_MODE 'jnone)
(define (PaymentGatewayData.jstatic_MODE)
  (when (eq? PaymentGatewayData.jcell_MODE 'jnone) (set! PaymentGatewayData.jcell_MODE (PaymentGatewayData.jnew_1 "MODE")))
  PaymentGatewayData.jcell_MODE)
(define (PaymentGatewayData.jsetstatic_MODE value) (set! PaymentGatewayData.jcell_MODE value))

(define PaymentGatewayData.jcell_SERVERPROTOCOL 'jnone)
(define (PaymentGatewayData.jstatic_SERVERPROTOCOL)
  (when (eq? PaymentGatewayData.jcell_SERVERPROTOCOL 'jnone) (set! PaymentGatewayData.jcell_SERVERPROTOCOL (PaymentGatewayData.jnew_1 "SERVERPROTOCOL")))
  PaymentGatewayData.jcell_SERVERPROTOCOL)
(define (PaymentGatewayData.jsetstatic_SERVERPROTOCOL value) (set! PaymentGatewayData.jcell_SERVERPROTOCOL value))

(define PaymentGatewayData.jcell_SERVER 'jnone)
(define (PaymentGatewayData.jstatic_SERVER)
  (when (eq? PaymentGatewayData.jcell_SERVER 'jnone) (set! PaymentGatewayData.jcell_SERVER (PaymentGatewayData.jnew_1 "SERVER")))
  PaymentGatewayData.jcell_SERVER)
(define (PaymentGatewayData.jsetstatic_SERVER value) (set! PaymentGatewayData.jcell_SERVER value))

(define PaymentGatewayData.jcell_SERVERPORT 'jnone)
(define (PaymentGatewayData.jstatic_SERVERPORT)
  (when (eq? PaymentGatewayData.jcell_SERVERPORT 'jnone) (set! PaymentGatewayData.jcell_SERVERPORT (PaymentGatewayData.jnew_1 "SERVERPORT")))
  PaymentGatewayData.jcell_SERVERPORT)
(define (PaymentGatewayData.jsetstatic_SERVERPORT value) (set! PaymentGatewayData.jcell_SERVERPORT value))

(define PaymentGatewayData.jcell_SERVERPATH 'jnone)
(define (PaymentGatewayData.jstatic_SERVERPATH)
  (when (eq? PaymentGatewayData.jcell_SERVERPATH 'jnone) (set! PaymentGatewayData.jcell_SERVERPATH (PaymentGatewayData.jnew_1 "SERVERPATH")))
  PaymentGatewayData.jcell_SERVERPATH)
(define (PaymentGatewayData.jsetstatic_SERVERPATH value) (set! PaymentGatewayData.jcell_SERVERPATH value))

(define PaymentGatewayData.jcell_TESTPROTOCOL 'jnone)
(define (PaymentGatewayData.jstatic_TESTPROTOCOL)
  (when (eq? PaymentGatewayData.jcell_TESTPROTOCOL 'jnone) (set! PaymentGatewayData.jcell_TESTPROTOCOL (PaymentGatewayData.jnew_1 "TESTSERVERPROTOCOL")))
  PaymentGatewayData.jcell_TESTPROTOCOL)
(define (PaymentGatewayData.jsetstatic_TESTPROTOCOL value) (set! PaymentGatewayData.jcell_TESTPROTOCOL value))

(define PaymentGatewayData.jcell_TESTSERVER 'jnone)
(define (PaymentGatewayData.jstatic_TESTSERVER)
  (when (eq? PaymentGatewayData.jcell_TESTSERVER 'jnone) (set! PaymentGatewayData.jcell_TESTSERVER (PaymentGatewayData.jnew_1 "TESTSERVER")))
  PaymentGatewayData.jcell_TESTSERVER)
(define (PaymentGatewayData.jsetstatic_TESTSERVER value) (set! PaymentGatewayData.jcell_TESTSERVER value))

(define PaymentGatewayData.jcell_TESTPORT 'jnone)
(define (PaymentGatewayData.jstatic_TESTPORT)
  (when (eq? PaymentGatewayData.jcell_TESTPORT 'jnone) (set! PaymentGatewayData.jcell_TESTPORT (PaymentGatewayData.jnew_1 "TESTPORT")))
  PaymentGatewayData.jcell_TESTPORT)
(define (PaymentGatewayData.jsetstatic_TESTPORT value) (set! PaymentGatewayData.jcell_TESTPORT value))

(define PaymentGatewayData.jcell_TESTPATH 'jnone)
(define (PaymentGatewayData.jstatic_TESTPATH)
  (when (eq? PaymentGatewayData.jcell_TESTPATH 'jnone) (set! PaymentGatewayData.jcell_TESTPATH (PaymentGatewayData.jnew_1 "TESTSERVERPATH")))
  PaymentGatewayData.jcell_TESTPATH)
(define (PaymentGatewayData.jsetstatic_TESTPATH value) (set! PaymentGatewayData.jcell_TESTPATH value))

(define PaymentGatewayData.jcell_TIMEOUT 'jnone)
(define (PaymentGatewayData.jstatic_TIMEOUT)
  (when (eq? PaymentGatewayData.jcell_TIMEOUT 'jnone) (set! PaymentGatewayData.jcell_TIMEOUT (PaymentGatewayData.jnew_1 "TIMEOUT")))
  PaymentGatewayData.jcell_TIMEOUT)
(define (PaymentGatewayData.jsetstatic_TIMEOUT value) (set! PaymentGatewayData.jcell_TIMEOUT value))

(define PaymentGatewayData.jcell_PROXYPROTOCOL 'jnone)
(define (PaymentGatewayData.jstatic_PROXYPROTOCOL)
  (when (eq? PaymentGatewayData.jcell_PROXYPROTOCOL 'jnone) (set! PaymentGatewayData.jcell_PROXYPROTOCOL (PaymentGatewayData.jnew_1 "PROXYPROTOCOL")))
  PaymentGatewayData.jcell_PROXYPROTOCOL)
(define (PaymentGatewayData.jsetstatic_PROXYPROTOCOL value) (set! PaymentGatewayData.jcell_PROXYPROTOCOL value))

(define PaymentGatewayData.jcell_PROXYSERVER 'jnone)
(define (PaymentGatewayData.jstatic_PROXYSERVER)
  (when (eq? PaymentGatewayData.jcell_PROXYSERVER 'jnone) (set! PaymentGatewayData.jcell_PROXYSERVER (PaymentGatewayData.jnew_1 "PROXYSERVER")))
  PaymentGatewayData.jcell_PROXYSERVER)
(define (PaymentGatewayData.jsetstatic_PROXYSERVER value) (set! PaymentGatewayData.jcell_PROXYSERVER value))

(define PaymentGatewayData.jcell_PROXYPATH 'jnone)
(define (PaymentGatewayData.jstatic_PROXYPATH)
  (when (eq? PaymentGatewayData.jcell_PROXYPATH 'jnone) (set! PaymentGatewayData.jcell_PROXYPATH (PaymentGatewayData.jnew_1 "PROXYPATH")))
  PaymentGatewayData.jcell_PROXYPATH)
(define (PaymentGatewayData.jsetstatic_PROXYPATH value) (set! PaymentGatewayData.jcell_PROXYPATH value))

(define PaymentGatewayData.jcell_PROXYUSERNAME 'jnone)
(define (PaymentGatewayData.jstatic_PROXYUSERNAME)
  (when (eq? PaymentGatewayData.jcell_PROXYUSERNAME 'jnone) (set! PaymentGatewayData.jcell_PROXYUSERNAME (PaymentGatewayData.jnew_1 "PROXYUSERNAME")))
  PaymentGatewayData.jcell_PROXYUSERNAME)
(define (PaymentGatewayData.jsetstatic_PROXYUSERNAME value) (set! PaymentGatewayData.jcell_PROXYUSERNAME value))

(define PaymentGatewayData.jcell_PROXYPASSWORD 'jnone)
(define (PaymentGatewayData.jstatic_PROXYPASSWORD)
  (when (eq? PaymentGatewayData.jcell_PROXYPASSWORD 'jnone) (set! PaymentGatewayData.jcell_PROXYPASSWORD (PaymentGatewayData.jnew_1 "PROXYPASSWORD")))
  PaymentGatewayData.jcell_PROXYPASSWORD)
(define (PaymentGatewayData.jsetstatic_PROXYPASSWORD value) (set! PaymentGatewayData.jcell_PROXYPASSWORD value))

(define PaymentGatewayData.jcell_PROXYPORT 'jnone)
(define (PaymentGatewayData.jstatic_PROXYPORT)
  (when (eq? PaymentGatewayData.jcell_PROXYPORT 'jnone) (set! PaymentGatewayData.jcell_PROXYPORT (PaymentGatewayData.jnew_1 "PROXYPORT")))
  PaymentGatewayData.jcell_PROXYPORT)
(define (PaymentGatewayData.jsetstatic_PROXYPORT value) (set! PaymentGatewayData.jcell_PROXYPORT value))

(define PaymentGatewayData.jcell_PROXYTIMEOUT 'jnone)
(define (PaymentGatewayData.jstatic_PROXYTIMEOUT)
  (when (eq? PaymentGatewayData.jcell_PROXYTIMEOUT 'jnone) (set! PaymentGatewayData.jcell_PROXYTIMEOUT (PaymentGatewayData.jnew_1 "PROXYTIMEOUT")))
  PaymentGatewayData.jcell_PROXYTIMEOUT)
(define (PaymentGatewayData.jsetstatic_PROXYTIMEOUT value) (set! PaymentGatewayData.jcell_PROXYTIMEOUT value))

(define PaymentGatewayData.jcell_SPECIAL1 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL1)
  (when (eq? PaymentGatewayData.jcell_SPECIAL1 'jnone) (set! PaymentGatewayData.jcell_SPECIAL1 (PaymentGatewayData.jnew_1 "SPECIAL1")))
  PaymentGatewayData.jcell_SPECIAL1)
(define (PaymentGatewayData.jsetstatic_SPECIAL1 value) (set! PaymentGatewayData.jcell_SPECIAL1 value))

(define PaymentGatewayData.jcell_SPECIAL2 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL2)
  (when (eq? PaymentGatewayData.jcell_SPECIAL2 'jnone) (set! PaymentGatewayData.jcell_SPECIAL2 (PaymentGatewayData.jnew_1 "SPECIAL2")))
  PaymentGatewayData.jcell_SPECIAL2)
(define (PaymentGatewayData.jsetstatic_SPECIAL2 value) (set! PaymentGatewayData.jcell_SPECIAL2 value))

(define PaymentGatewayData.jcell_SPECIAL3 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL3)
  (when (eq? PaymentGatewayData.jcell_SPECIAL3 'jnone) (set! PaymentGatewayData.jcell_SPECIAL3 (PaymentGatewayData.jnew_1 "SPECIAL3")))
  PaymentGatewayData.jcell_SPECIAL3)
(define (PaymentGatewayData.jsetstatic_SPECIAL3 value) (set! PaymentGatewayData.jcell_SPECIAL3 value))

(define PaymentGatewayData.jcell_SPECIAL4 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL4)
  (when (eq? PaymentGatewayData.jcell_SPECIAL4 'jnone) (set! PaymentGatewayData.jcell_SPECIAL4 (PaymentGatewayData.jnew_1 "SPECIAL4")))
  PaymentGatewayData.jcell_SPECIAL4)
(define (PaymentGatewayData.jsetstatic_SPECIAL4 value) (set! PaymentGatewayData.jcell_SPECIAL4 value))

(define PaymentGatewayData.jcell_SPECIAL5 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL5)
  (when (eq? PaymentGatewayData.jcell_SPECIAL5 'jnone) (set! PaymentGatewayData.jcell_SPECIAL5 (PaymentGatewayData.jnew_1 "SPECIAL5")))
  PaymentGatewayData.jcell_SPECIAL5)
(define (PaymentGatewayData.jsetstatic_SPECIAL5 value) (set! PaymentGatewayData.jcell_SPECIAL5 value))

(define PaymentGatewayData.jcell_SPECIAL6 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL6)
  (when (eq? PaymentGatewayData.jcell_SPECIAL6 'jnone) (set! PaymentGatewayData.jcell_SPECIAL6 (PaymentGatewayData.jnew_1 "SPECIAL6")))
  PaymentGatewayData.jcell_SPECIAL6)
(define (PaymentGatewayData.jsetstatic_SPECIAL6 value) (set! PaymentGatewayData.jcell_SPECIAL6 value))

(define PaymentGatewayData.jcell_SPECIAL7 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL7)
  (when (eq? PaymentGatewayData.jcell_SPECIAL7 'jnone) (set! PaymentGatewayData.jcell_SPECIAL7 (PaymentGatewayData.jnew_1 "SPECIAL7")))
  PaymentGatewayData.jcell_SPECIAL7)
(define (PaymentGatewayData.jsetstatic_SPECIAL7 value) (set! PaymentGatewayData.jcell_SPECIAL7 value))

(define PaymentGatewayData.jcell_SPECIAL8 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL8)
  (when (eq? PaymentGatewayData.jcell_SPECIAL8 'jnone) (set! PaymentGatewayData.jcell_SPECIAL8 (PaymentGatewayData.jnew_1 "SPECIAL8")))
  PaymentGatewayData.jcell_SPECIAL8)
(define (PaymentGatewayData.jsetstatic_SPECIAL8 value) (set! PaymentGatewayData.jcell_SPECIAL8 value))

(define PaymentGatewayData.jcell_SPECIAL9 'jnone)
(define (PaymentGatewayData.jstatic_SPECIAL9)
  (when (eq? PaymentGatewayData.jcell_SPECIAL9 'jnone) (set! PaymentGatewayData.jcell_SPECIAL9 (PaymentGatewayData.jnew_1 "SPECIAL9")))
  PaymentGatewayData.jcell_SPECIAL9)
(define (PaymentGatewayData.jsetstatic_SPECIAL9 value) (set! PaymentGatewayData.jcell_SPECIAL9 value))

(define (PaymentGatewayData.jinit_1 this _value)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_key this _value))))
(define (PaymentGatewayData.jnew_1 _value)
  (define this (new PaymentGatewayData% [jclass "PaymentGatewayData"]))
  (PaymentGatewayData.jinit_1 this _value)
  this)



