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
;; package org.allbinary.input.automation.module.generic.configuration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericModuleConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface")
    (define/public (jm_getSelectedGenericProfile_0)
      (raise (JR.newException "AbstractMethodError" "getSelectedGenericProfile")))
    (define/public (jm_setSelectedGenericProfile_1 _selectedGenericProfile)
      (raise (JR.newException "AbstractMethodError" "setSelectedGenericProfile")))))
(define (GenericModuleConfigurationInterface.jclassValue) GenericModuleConfigurationInterface%)
(JR.registerType "GenericModuleConfigurationInterface" GenericModuleConfigurationInterface%)

(define (GenericModuleConfigurationInterface.jinit_0 this)
  (void))
(define (GenericModuleConfigurationInterface.jnew_0)
  (define this (new GenericModuleConfigurationInterface% [jclass "GenericModuleConfigurationInterface"]))
  (GenericModuleConfigurationInterface.jinit_0 this)
  this)



