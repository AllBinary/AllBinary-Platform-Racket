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
;; package org.allbinary.logic.system.security.licensing.registration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/io/IOException.rkt"
  "../../../../../../../org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/apache/xmlrpc/XmlRpcClient.rkt" (XmlRpcClient.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/java/exception/ExceptionUtil.rkt" (ExceptionUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient.rkt"))

(define XmlRpcRemoteLicenseRegistrationClient%
  (class XmlRpcAbeClient%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient")
    (field [f_PAGE JR.null])
    (define/public (jm_get_2 _anyType _cryptInterface)
    (let ([_server JR.null][_stringBuffer JR.null][_param JR.null][_serverUrl JR.null][_index JR.null][_xmlRpcClient JR.null][_hashtable JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_TRYING_OTHER_SERVERS this)) (JR.send (ExceptionUtil.jm_getInstance_0) jm_getStackTrace_1 _e)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (if (not (JR.send (JR.send _e jm_getMessage_0) jm_startsWith_1 (JR.get-field f_HOST_NOT_RESOLVED this)))
                (begin
                (jreturn (JR.send this jm_tryAnother_1 _anyType)))
                (begin
                (raise (JR.newException "Exception" (JR.get-field f_HOST_NOT_RESOLVED_MSG this)))))))][(lambda (jerror) (JR.catches? jerror "XmlRpcException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_SERVER_REPORTED_ERROR this) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send this jm_tryAnother_1 _anyType))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_UNKNOWN_ERROR this) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send this jm_tryAnother_1 _anyType))))])
            (set! _server (JR.send (JR.send this jm_getClientInfo_0) jm_getLicenseServer_1 (JR.send this jm_getServer_0)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_TRYING this))
            (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getServer_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEP this))
            (JR.send _stringBuffer jm_append_1 _server)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0)) (JR.send _stringBuffer jm_toString_0)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (set! _param (BasicArrayListD.jnew_0))
            (set! _serverUrl (JR.send (JR.send this jm_getClientInfo_0) jm_getLicenseServer_1 (JR.send this jm_getServer_0)))
            (set! _index (JR.lastIndexOf _serverUrl "/"))
            (set! _serverUrl (JR.concat (JR.substring _serverUrl 0 (JR.i32 (+ _index 1))) (JR.get-field f_PAGE this)))
            (set! _xmlRpcClient (XmlRpcClient.jnew_1 _serverUrl))
            (JR.send this jm_setClient_1 _xmlRpcClient)
            (JR.send _xmlRpcClient jm_setBasicAuthentication_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (set! _hashtable _anyType)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_CLIENT_INFO this)) (JR.send _hashtable jm_toString_0)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (JR.send _param jm_add_1 _hashtable)
            (set! _result (JR.send _xmlRpcClient jm_executeWithCrypt_3 (JR.send this jm_getRemoteMethod_0) _param _cryptInterface))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_RESULT this)) (JR.toString _result)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
            (XmlRpcAbeClient.jsetstatic_isOnline #t)
            (jreturn _result)))))))
(define (XmlRpcRemoteLicenseRegistrationClient.jclassValue) XmlRpcRemoteLicenseRegistrationClient%)
(JR.registerType "XmlRpcRemoteLicenseRegistrationClient" XmlRpcRemoteLicenseRegistrationClient%)

(JR.registerClass! XmlRpcRemoteLicenseRegistrationClient% XmlRpcAbeClient% #f)

(define (XmlRpcRemoteLicenseRegistrationClient.jinit_1 this _clientInfo)
  (XmlRpcAbeClient.jinit_2 this _clientInfo "LicenseRegistrationServer.process")
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_PAGE this "licenseregistrationserverssl.php")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setServer_1 0))))
(define (XmlRpcRemoteLicenseRegistrationClient.jnew_1 _clientInfo)
  (JR.clinitChain XmlRpcAbeClient%)
  (define this (new XmlRpcRemoteLicenseRegistrationClient% [jclass "XmlRpcRemoteLicenseRegistrationClient"]))
  (XmlRpcRemoteLicenseRegistrationClient.jinit_1 this _clientInfo)
  this)



