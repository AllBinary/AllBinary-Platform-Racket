#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.apache.xmlrpc

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./XmlRpcHandler.rkt")
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./XmlRpcHandler.rkt"))

(define NullXmlRpcHandler%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.apache.xmlrpc.NullXmlRpcHandler")
    (define/public (jm_execute_2 _method _params)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))))
(define (NullXmlRpcHandler.jclassValue) NullXmlRpcHandler%)
(JR.registerType "NullXmlRpcHandler" NullXmlRpcHandler%)

(define NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER 'jnone)
(define (NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER)
  (when (eq? NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER 'jnone) (set! NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER (NullXmlRpcHandler.jnew_0)))
  NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER)
(define (NullXmlRpcHandler.jsetstatic_NULL_XML_RPC_HANDLER value) (set! NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER value))

(define (NullXmlRpcHandler.jinit_0 this)
  (void))
(define (NullXmlRpcHandler.jnew_0)
  (define this (new NullXmlRpcHandler% [jclass "NullXmlRpcHandler"]))
  (NullXmlRpcHandler.jinit_0 this)
  this)



