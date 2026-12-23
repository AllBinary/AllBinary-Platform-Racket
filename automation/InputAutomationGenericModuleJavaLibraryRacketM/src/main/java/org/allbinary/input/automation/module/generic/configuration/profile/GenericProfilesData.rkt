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
;; package org.allbinary.input.automation.module.generic.configuration.profile

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericProfilesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfilesData")))
(define (GenericProfilesData.jclassValue) GenericProfilesData%)
(JR.registerType "GenericProfilesData" GenericProfilesData%)

(define GenericProfilesData.jcell_NAME 'jnone)
(define (GenericProfilesData.jstatic_NAME)
  (when (eq? GenericProfilesData.jcell_NAME 'jnone) (set! GenericProfilesData.jcell_NAME "GENERIC_PROFILES_NAME"))
  GenericProfilesData.jcell_NAME)
(define (GenericProfilesData.jsetstatic_NAME value) (set! GenericProfilesData.jcell_NAME value))

(define (GenericProfilesData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfilesData.jnew_0)
  (define this (new GenericProfilesData% [jclass "GenericProfilesData"]))
  (GenericProfilesData.jinit_0 this)
  this)



