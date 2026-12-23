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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./TestClientInformation.rkt" (TestClientInformation.jnew_0)])
(provide (all-defined-out))

(define ServiceClientInformationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory")))
(define (ServiceClientInformationInterfaceFactory.jclassValue) ServiceClientInformationInterfaceFactory%)
(JR.registerType "ServiceClientInformationInterfaceFactory" ServiceClientInformationInterfaceFactory%)

(define ServiceClientInformationInterfaceFactory.jcell_instance 'jnone)
(define (ServiceClientInformationInterfaceFactory.jstatic_instance)
  (when (eq? ServiceClientInformationInterfaceFactory.jcell_instance 'jnone) (set! ServiceClientInformationInterfaceFactory.jcell_instance (TestClientInformation.jnew_0)))
  ServiceClientInformationInterfaceFactory.jcell_instance)
(define (ServiceClientInformationInterfaceFactory.jsetstatic_instance value) (set! ServiceClientInformationInterfaceFactory.jcell_instance value))

(define (ServiceClientInformationInterfaceFactory.jinit_0 this)
  (void))
(define (ServiceClientInformationInterfaceFactory.jnew_0)
  (define this (new ServiceClientInformationInterfaceFactory% [jclass "ServiceClientInformationInterfaceFactory"]))
  (ServiceClientInformationInterfaceFactory.jinit_0 this)
  this)

(define (ServiceClientInformationInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ServiceClientInformationInterfaceFactory.jstatic_instance)))))



