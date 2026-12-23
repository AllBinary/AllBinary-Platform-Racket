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
;; package org.allbinary.business.user.modules.admin.configuration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdminConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface")
    (define/public (jm_write_0)
      (raise (JR.newException "AbstractMethodError" "write")))
    (define/public (jm_getContextConfigurationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getContextConfigurationInterface")))
    (define/public (jm_setContextConfigurationInterface_1 _contextConfigurationInterface)
      (raise (JR.newException "AbstractMethodError" "setContextConfigurationInterface")))))
(define (AdminConfigurationInterface.jclassValue) AdminConfigurationInterface%)
(JR.registerType "AdminConfigurationInterface" AdminConfigurationInterface%)

(define (AdminConfigurationInterface.jinit_0 this)
  (void))
(define (AdminConfigurationInterface.jnew_0)
  (define this (new AdminConfigurationInterface% [jclass "AdminConfigurationInterface"]))
  (AdminConfigurationInterface.jinit_0 this)
  this)



