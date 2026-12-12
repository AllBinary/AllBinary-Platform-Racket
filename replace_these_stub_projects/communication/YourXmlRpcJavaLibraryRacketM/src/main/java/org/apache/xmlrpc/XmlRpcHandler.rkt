#lang racket/base
;; Generated Code Do Not Modify
;; package org.apache.xmlrpc

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define XmlRpcHandler%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.apache.xmlrpc.XmlRpcHandler")
    (define/public (jm_execute_2 _method _params)
      (raise (JR.newException "AbstractMethodError" "execute")))))
(define (XmlRpcHandler.jclassValue) XmlRpcHandler%)
(JR.registerType "XmlRpcHandler" XmlRpcHandler%)

(define (XmlRpcHandler.jinit_0 this)
  (void))
(define (XmlRpcHandler.jnew_0)
  (define this (new XmlRpcHandler% [jclass "XmlRpcHandler"]))
  (XmlRpcHandler.jinit_0 this)
  this)



