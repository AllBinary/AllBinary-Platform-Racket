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
(lazy-require ["../../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ContextConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationData")
    (field [f_NAME JR.null])
    (field [f_UNCRYPTED_EXTENSION JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])))
(define (ContextConfigurationData.jclassValue) ContextConfigurationData%)
(JR.registerType "ContextConfigurationData" ContextConfigurationData%)

(define ContextConfigurationData.jcell_instance 'jnone)
(define (ContextConfigurationData.jstatic_instance)
  (when (eq? ContextConfigurationData.jcell_instance 'jnone) (set! ContextConfigurationData.jcell_instance (ContextConfigurationData.jnew_0)))
  ContextConfigurationData.jcell_instance)
(define (ContextConfigurationData.jsetstatic_instance value) (set! ContextConfigurationData.jcell_instance value))

(define (ContextConfigurationData.jinit_0 this)
    (set-field! f_NAME this "CONTEXT_CONFIGURATION_NAME")
    (set-field! f_UNCRYPTED_EXTENSION this (JR.get-field f_UNCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (set-field! f_ENCRYPTED_EXTENSION this (JR.get-field f_ENCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (ContextConfigurationData.jnew_0)
  (define this (new ContextConfigurationData% [jclass "ContextConfigurationData"]))
  (ContextConfigurationData.jinit_0 this)
  this)

(define (ContextConfigurationData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ContextConfigurationData.jstatic_instance)))))



