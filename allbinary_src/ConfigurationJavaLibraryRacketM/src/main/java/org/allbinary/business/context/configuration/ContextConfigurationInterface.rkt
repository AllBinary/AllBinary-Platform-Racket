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
;; package org.allbinary.business.context.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ContextConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationInterface")
    (define/public (jm_getEmailServerConfigurationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getEmailServerConfigurationInterface")))
    (define/public (jm_setEmailServerConfigurationInterface_1 _emailServerConfigurationInterface)
      (raise (JR.newException "AbstractMethodError" "setEmailServerConfigurationInterface")))))
(define (ContextConfigurationInterface.jclassValue) ContextConfigurationInterface%)
(JR.registerType "ContextConfigurationInterface" ContextConfigurationInterface%)

(define (ContextConfigurationInterface.jinit_0 this)
  (void))
(define (ContextConfigurationInterface.jnew_0)
  (define this (new ContextConfigurationInterface% [jclass "ContextConfigurationInterface"]))
  (ContextConfigurationInterface.jinit_0 this)
  this)



