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
;; package org.allbinary.business.user.modules.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define UserConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.configuration.UserConfigurationData")))
(define (UserConfigurationData.jclassValue) UserConfigurationData%)
(JR.registerType "UserConfigurationData" UserConfigurationData%)

(define UserConfigurationData.jcell_NAME 'jnone)
(define (UserConfigurationData.jstatic_NAME)
  (when (eq? UserConfigurationData.jcell_NAME 'jnone) (set! UserConfigurationData.jcell_NAME "USER_CONFIGURATION_NAME"))
  UserConfigurationData.jcell_NAME)
(define (UserConfigurationData.jsetstatic_NAME value) (set! UserConfigurationData.jcell_NAME value))

(define UserConfigurationData.jcell_UNCRYPTED_EXTENSION 'jnone)
(define (UserConfigurationData.jstatic_UNCRYPTED_EXTENSION)
  (when (eq? UserConfigurationData.jcell_UNCRYPTED_EXTENSION 'jnone) (set! UserConfigurationData.jcell_UNCRYPTED_EXTENSION (JR.get-field f_UNCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0))))
  UserConfigurationData.jcell_UNCRYPTED_EXTENSION)
(define (UserConfigurationData.jsetstatic_UNCRYPTED_EXTENSION value) (set! UserConfigurationData.jcell_UNCRYPTED_EXTENSION value))

(define UserConfigurationData.jcell_ENCRYPTED_EXTENSION 'jnone)
(define (UserConfigurationData.jstatic_ENCRYPTED_EXTENSION)
  (when (eq? UserConfigurationData.jcell_ENCRYPTED_EXTENSION 'jnone) (set! UserConfigurationData.jcell_ENCRYPTED_EXTENSION (JR.get-field f_ENCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0))))
  UserConfigurationData.jcell_ENCRYPTED_EXTENSION)
(define (UserConfigurationData.jsetstatic_ENCRYPTED_EXTENSION value) (set! UserConfigurationData.jcell_ENCRYPTED_EXTENSION value))

(define (UserConfigurationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserConfigurationData.jnew_0)
  (define this (new UserConfigurationData% [jclass "UserConfigurationData"]))
  (UserConfigurationData.jinit_0 this)
  this)



