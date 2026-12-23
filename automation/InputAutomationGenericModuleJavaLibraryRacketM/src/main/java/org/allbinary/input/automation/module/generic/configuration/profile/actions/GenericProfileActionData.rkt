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

(define GenericProfileActionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData")))
(define (GenericProfileActionData.jclassValue) GenericProfileActionData%)
(JR.registerType "GenericProfileActionData" GenericProfileActionData%)

(define GenericProfileActionData.jcell_NAME 'jnone)
(define (GenericProfileActionData.jstatic_NAME)
  (when (eq? GenericProfileActionData.jcell_NAME 'jnone) (set! GenericProfileActionData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"))
  GenericProfileActionData.jcell_NAME)
(define (GenericProfileActionData.jsetstatic_NAME value) (set! GenericProfileActionData.jcell_NAME value))

(define GenericProfileActionData.jcell_SCRIPT 'jnone)
(define (GenericProfileActionData.jstatic_SCRIPT)
  (when (eq? GenericProfileActionData.jcell_SCRIPT 'jnone) (set! GenericProfileActionData.jcell_SCRIPT "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"))
  GenericProfileActionData.jcell_SCRIPT)
(define (GenericProfileActionData.jsetstatic_SCRIPT value) (set! GenericProfileActionData.jcell_SCRIPT value))

(define (GenericProfileActionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileActionData.jnew_0)
  (define this (new GenericProfileActionData% [jclass "GenericProfileActionData"]))
  (GenericProfileActionData.jinit_0 this)
  this)



