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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/IOException.rkt"
  "../../../../../org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/apache/xmlrpc/XmlRpcClient.rkt" (XmlRpcClient.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/crypt/jcehelper/NoCrypt.rkt" (NoCrypt.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient.rkt"))

(define XmlRpcRemoteLogClient%
  (class XmlRpcAbeClient%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.XmlRpcRemoteLogClient")
    (field [f_noCrypt JR.null])
    (define/override (jm_get_1 _anyType)
    (let ([_param JR.null][_serverUrl JR.null][_index JR.null][_xmlRpcClient JR.null][_hashtable JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.println "IOException Trying Other Servers")
            (if (not (JR.send (JR.send _e jm_getMessage_0) jm_startsWith_1 (JR.get-field f_HOST_NOT_RESOLVED this)))
                (begin
                (jreturn (JR.send this jm_tryAnother_1 _anyType)))
                (begin
                (raise (JR.newException "Exception" (JR.get-field f_HOST_NOT_RESOLVED_MSG this)))))))][(lambda (jerror) (JR.catches? jerror "XmlRpcException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn (JR.send this jm_tryAnother_1 _anyType))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn (JR.send this jm_tryAnother_1 _anyType))))])
            (set! _param (BasicArrayListD.jnew_0))
            (set! _serverUrl (JR.send (JR.send this jm_getClientInfo_0) jm_getLicenseServer_1 (JR.send this jm_getServer_0)))
            (set! _index (JR.lastIndexOf _serverUrl "/"))
            (set! _serverUrl (JR.concat (JR.substring _serverUrl 0 (JR.i32 (+ _index 1))) "logservssl.php"))
            (set! _xmlRpcClient (XmlRpcClient.jnew_1 _serverUrl))
            (JR.send this jm_setClient_1 _xmlRpcClient)
            (JR.send _xmlRpcClient jm_setBasicAuthentication_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (set! _hashtable _anyType)
            (JR.send _param jm_add_1 _hashtable)
            (set! _result (JR.send _xmlRpcClient jm_executeWithCrypt_3 (JR.send this jm_getRemoteMethod_0) _param (JR.get-field f_noCrypt this)))
            (JR.println (JR.concat (JR.concat (JR.get-field f_RESULT_ (CommonLabels.jm_getInstance_0)) (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))) (JR.toString _result)))
            (jreturn _result)))))))
(define (XmlRpcRemoteLogClient.jclassValue) XmlRpcRemoteLogClient%)
(JR.registerType "XmlRpcRemoteLogClient" XmlRpcRemoteLogClient%)

(JR.registerClass! XmlRpcRemoteLogClient% XmlRpcAbeClient% #f)

(define (XmlRpcRemoteLogClient.jinit_1 this _clientInfo)
  (XmlRpcAbeClient.jinit_2 this _clientInfo "SSLLogServ.logUtil")
    (set-field! f_noCrypt this (NoCrypt.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (XmlRpcRemoteLogClient.jnew_1 _clientInfo)
  (JR.clinitChain XmlRpcAbeClient%)
  (define this (new XmlRpcRemoteLogClient% [jclass "XmlRpcRemoteLogClient"]))
  (XmlRpcRemoteLogClient.jinit_1 this _clientInfo)
  this)



