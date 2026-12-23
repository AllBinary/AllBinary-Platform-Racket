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

(define AdminConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.configuration.AdminConfigurationData")))
(define (AdminConfigurationData.jclassValue) AdminConfigurationData%)
(JR.registerType "AdminConfigurationData" AdminConfigurationData%)

(define AdminConfigurationData.jcell_CONTEXTNAME 'jnone)
(define (AdminConfigurationData.jstatic_CONTEXTNAME)
  (when (eq? AdminConfigurationData.jcell_CONTEXTNAME 'jnone) (set! AdminConfigurationData.jcell_CONTEXTNAME "Admin"))
  AdminConfigurationData.jcell_CONTEXTNAME)
(define (AdminConfigurationData.jsetstatic_CONTEXTNAME value) (set! AdminConfigurationData.jcell_CONTEXTNAME value))

(define (AdminConfigurationData.jinit_0 this)
  (void))
(define (AdminConfigurationData.jnew_0)
  (define this (new AdminConfigurationData% [jclass "AdminConfigurationData"]))
  (AdminConfigurationData.jinit_0 this)
  this)



