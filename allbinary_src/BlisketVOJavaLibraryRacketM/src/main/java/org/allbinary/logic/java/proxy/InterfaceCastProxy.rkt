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
;; package org.allbinary.logic.java.proxy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InterfaceCastProxy%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.proxy.InterfaceCastProxy")
    (field [f_anyType JR.null])
    (define/public (jm_invoke_3 _proxyObject _proxyMethod _proxyArgs)
    (let ([_methodName JR.null][_realMethod JR.null])
      (let/ec jreturn
        (set! _methodName (JR.send _proxyMethod jm_getName_0))
        (set! _realMethod (JR.send (JR.javaClass (JR.get-field f_anyType this)) jm_getMethod_2 _methodName (JR.send _proxyMethod jm_getParameterTypes_0)))
        (when (not (JR.send _realMethod jm_isAccessible_0))
            (begin
            (JR.send _realMethod jm_setAccessible_1 #t)))
        (jreturn (JR.send _proxyMethod jm_invoke_2 (JR.get-field f_anyType this) _proxyArgs)))))))
(define (InterfaceCastProxy.jclassValue) InterfaceCastProxy%)
(JR.registerType "InterfaceCastProxy" InterfaceCastProxy%)

(define (InterfaceCastProxy.jinit_1 this _anyType)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_anyType this _anyType))))
(define (InterfaceCastProxy.jnew_1 _anyType)
  (define this (new InterfaceCastProxy% [jclass "InterfaceCastProxy"]))
  (InterfaceCastProxy.jinit_1 this _anyType)
  this)

(define (InterfaceCastProxy.jm_newInstance_1 _anyType)
    (let ()
      (let/ec jreturn
        (jreturn (Proxy.jm_newProxyInstance_3 (JR.classCall (JR.javaClass _anyType) 'jm_getClassLoader_0) (JR.send (JR.javaClass _anyType) jm_getInterfaces_0) (InterfaceCastProxy.jnew_1 _anyType))))))



