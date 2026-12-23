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

(define GenericProfileDataWorkerData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData")))
(define (GenericProfileDataWorkerData.jclassValue) GenericProfileDataWorkerData%)
(JR.registerType "GenericProfileDataWorkerData" GenericProfileDataWorkerData%)

(define GenericProfileDataWorkerData.jcell_NAME 'jnone)
(define (GenericProfileDataWorkerData.jstatic_NAME)
  (when (eq? GenericProfileDataWorkerData.jcell_NAME 'jnone) (set! GenericProfileDataWorkerData.jcell_NAME "GENERIC_PROFILE_DATA_WORKER_NAME"))
  GenericProfileDataWorkerData.jcell_NAME)
(define (GenericProfileDataWorkerData.jsetstatic_NAME value) (set! GenericProfileDataWorkerData.jcell_NAME value))

(define (GenericProfileDataWorkerData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileDataWorkerData.jnew_0)
  (define this (new GenericProfileDataWorkerData% [jclass "GenericProfileDataWorkerData"]))
  (GenericProfileDataWorkerData.jinit_0 this)
  this)



