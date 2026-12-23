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

(define GenericProfileData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData")))
(define (GenericProfileData.jclassValue) GenericProfileData%)
(JR.registerType "GenericProfileData" GenericProfileData%)

(define GenericProfileData.jcell_NAME 'jnone)
(define (GenericProfileData.jstatic_NAME)
  (when (eq? GenericProfileData.jcell_NAME 'jnone) (set! GenericProfileData.jcell_NAME "GENERIC_PROFILE_NAME"))
  GenericProfileData.jcell_NAME)
(define (GenericProfileData.jsetstatic_NAME value) (set! GenericProfileData.jcell_NAME value))

(define (GenericProfileData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileData.jnew_0)
  (define this (new GenericProfileData% [jclass "GenericProfileData"]))
  (GenericProfileData.jinit_0 this)
  this)



