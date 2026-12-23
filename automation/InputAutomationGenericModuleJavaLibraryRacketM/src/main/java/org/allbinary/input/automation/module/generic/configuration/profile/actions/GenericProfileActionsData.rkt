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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericProfileActionsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData")))
(define (GenericProfileActionsData.jclassValue) GenericProfileActionsData%)
(JR.registerType "GenericProfileActionsData" GenericProfileActionsData%)

(define GenericProfileActionsData.jcell_NAME 'jnone)
(define (GenericProfileActionsData.jstatic_NAME)
  (when (eq? GenericProfileActionsData.jcell_NAME 'jnone) (set! GenericProfileActionsData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"))
  GenericProfileActionsData.jcell_NAME)
(define (GenericProfileActionsData.jsetstatic_NAME value) (set! GenericProfileActionsData.jcell_NAME value))

(define (GenericProfileActionsData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileActionsData.jnew_0)
  (define this (new GenericProfileActionsData% [jclass "GenericProfileActionsData"]))
  (GenericProfileActionsData.jinit_0 this)
  this)



