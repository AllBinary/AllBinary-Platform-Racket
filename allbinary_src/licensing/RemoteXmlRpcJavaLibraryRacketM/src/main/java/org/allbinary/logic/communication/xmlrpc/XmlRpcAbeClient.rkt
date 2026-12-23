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
;; package org.allbinary.logic.communication.xmlrpc

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/apache/xmlrpc/NullXmlRpcHandler.rkt" (NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER)])
(provide (all-defined-out))

(define XmlRpcAbeClient%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_remoteMethod JR.null])
    (field [f_clientInfo JR.null])
    (field [f_client JR.null])
    (field [f_server 0])
    (field [f_start 0])
    (field [f_maxServers 0])
    (field [f_isDone #f])
    (field [f_START_SERVER JR.null])
    (field [f_TRYING JR.null])
    (field [f_SEP JR.null])
    (field [f_CLIENT_INFO JR.null])
    (field [f_RESULT JR.null])
    (field [f_INVALID JR.null])
    (field [f_EXCEPTION_IN_CLIENT JR.null])
    (field [f_SERVER_REPORTED_ERROR JR.null])
    (field [f_UNKNOWN_ERROR JR.null])
    (field [f_TRYING_OTHER_SERVERS JR.null])
    (field [f_HOST_NOT_RESOLVED_MSG JR.null])
    (field [f_HOST_NOT_RESOLVED JR.null])
    (field [f_myRandomFactory JR.null])
    (define/public (jm_get_1 _anyType)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)) this)
        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_tryAnother_1 _anyType)
    (let ()
      (let/ec jreturn
        (if (< (JR.send this jm_getServer_0) (JR.send this jm_getMaxServers_0))
            (begin
            (JR.send this jm_setServer_1 (JR.i32 (+ (JR.send this jm_getServer_0) 1))))
            (begin
            (JR.send this jm_setServer_1 0)))
        (if (and (not (= (JR.send this jm_getServer_0) (JR.send this jm_getStart_0))) (not (JR.send this jm_isIsDone_0)))
            (begin
            (jreturn (JR.send this jm_get_1 _anyType)))
            (begin
            (JR.send this jm_setIsDone_1 #t)))
        (raise (JR.newException "Exception" "Tried All Servers But Still Failed")))))
    (define/public (jm_getClientInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_clientInfo this)))))
    (define/public (jm_getClient_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_client this)))))
    (define/public (jm_setClient_1 _client)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_client this _client))))
    (define/public (jm_getServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_server this)))))
    (define/public (jm_setServer_1 _server)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_server this _server))))
    (define/public (jm_getStart_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_start this)))))
    (define/public (jm_setStart_1 _start)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_start this _start))))
    (define/public (jm_getMaxServers_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxServers this)))))
    (define/public (jm_setMaxServers_1 _maxServers)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxServers this _maxServers))))
    (define/public (jm_isIsDone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isDone this)))))
    (define/public (jm_setIsDone_1 _isDone)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isDone this _isDone))))
    (define/public (jm_getRemoteMethod_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_remoteMethod this)))))))
(define (XmlRpcAbeClient.jclassValue) XmlRpcAbeClient%)
(JR.registerType "XmlRpcAbeClient" XmlRpcAbeClient%)

(define XmlRpcAbeClient.jcell_isOnline 'jnone)
(define (XmlRpcAbeClient.jstatic_isOnline)
  (when (eq? XmlRpcAbeClient.jcell_isOnline 'jnone) (set! XmlRpcAbeClient.jcell_isOnline #t))
  XmlRpcAbeClient.jcell_isOnline)
(define (XmlRpcAbeClient.jsetstatic_isOnline value) (set! XmlRpcAbeClient.jcell_isOnline value))

(define (XmlRpcAbeClient.jinit_2 this _clientInfo _remoteMethod)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_client this (NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER))
    
    
    
    
    (set-field! f_START_SERVER this "Start With Server #")
    (set-field! f_TRYING this "Trying Server #")
    (set-field! f_SEP this (JR.get-field f_COLON_SEP (CommonLabels.jm_getInstance_0)))
    (set-field! f_CLIENT_INFO this "Client Info: \n")
    (set-field! f_RESULT this (JR.concat (JR.get-field f_RESULT_ (CommonLabels.jm_getInstance_0)) (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
    (set-field! f_INVALID this "License data is Invalid Trying Other Servers")
    (set-field! f_EXCEPTION_IN_CLIENT this "Exception in client")
    (set-field! f_SERVER_REPORTED_ERROR this "Server reported error")
    (set-field! f_UNKNOWN_ERROR this "Unknown License Retrieval Failure")
    (set-field! f_TRYING_OTHER_SERVERS this "IOException Trying Other Servers")
    (set-field! f_HOST_NOT_RESOLVED_MSG this "Not Trying Again Since Host Unresolved")
    (set-field! f_HOST_NOT_RESOLVED this "Host is unresolved")
    (set-field! f_myRandomFactory this (MyRandomFactory.jm_getInstance_0))
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_remoteMethod this _remoteMethod)
        (JR.set-field! f_clientInfo this _clientInfo)
        (if (> (JR.send _clientInfo jm_getNumberOfLicenseServers_0) 1)
            (begin
            (JR.set-field! f_maxServers this (JR.i32 (- (JR.send _clientInfo jm_getNumberOfLicenseServers_0) 2)))
            (JR.set-field! f_start this (JR.i32 (+ (JR.send (JR.get-field f_myRandomFactory this) jm_getAbsoluteNextInt_1 (JR.get-field f_maxServers this)) 1))))
            (when (= (JR.send _clientInfo jm_getNumberOfLicenseServers_0) 1)
            (begin
            (JR.set-field! f_maxServers this 0)
            (JR.set-field! f_start this 0))))
        (JR.set-field! f_isDone this #f)
        (JR.set-field! f_server this (JR.get-field f_start this))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START_SERVER this))
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getServer_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEP this))
        (JR.send _stringBuffer jm_append_1 (JR.send _clientInfo jm_getLicenseServer_1 (JR.send this jm_getServer_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (XmlRpcAbeClient.jnew_2 _clientInfo _remoteMethod)
  (define this (new XmlRpcAbeClient% [jclass "XmlRpcAbeClient"]))
  (XmlRpcAbeClient.jinit_2 this _clientInfo _remoteMethod)
  this)



