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
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["./ContextConfigurationData.rkt" (ContextConfigurationData.jm_getInstance_0)])
(lazy-require ["./ContextConfigurationView.rkt" (ContextConfigurationView.jnew_1)])
(lazy-require ["./ContextConfigurationPathUtil.rkt" (ContextConfigurationPathUtil.jm_getAbPath_1)])
(provide (all-defined-out))

(define ContextConfigurationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory")
    (define/public (jm_getInstance_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_contextName)
    (let ([_abPath JR.null][_contextConfigurationData JR.null][_documentString JR.null][_document JR.null])
      (let/ec jreturn
        (set! _abPath (ContextConfigurationPathUtil.jm_getAbPath_1 _contextName))
        (set! _contextConfigurationData (ContextConfigurationData.jm_getInstance_0))
        (set! _documentString (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION _contextConfigurationData) (JR.get-field f_ENCRYPTED_EXTENSION _contextConfigurationData)) jm_get_1 _abPath))
        (set! _document (DomDocumentHelper.jm_create_1 _documentString))
        (jreturn (JR.send this jm_getInstance_1 _document))))) jp1)]
        [else
         ((lambda (_document)
    (let ([_contextConfigurationData JR.null][_contextConfigurationNode JR.null])
      (let/ec jreturn
        (set! _contextConfigurationData (ContextConfigurationData.jm_getInstance_0))
        (set! _contextConfigurationNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME _contextConfigurationData) (JR.send _document jm_getChildNodes_0)))
        (jreturn (JR.send (ContextConfigurationView.jnew_1 _contextConfigurationNode) jm_getContextConfigurationInterface_0))))) jp1)]))))
(define (ContextConfigurationInterfaceFactory.jclassValue) ContextConfigurationInterfaceFactory%)
(JR.registerType "ContextConfigurationInterfaceFactory" ContextConfigurationInterfaceFactory%)

(define ContextConfigurationInterfaceFactory.jcell_instance 'jnone)
(define (ContextConfigurationInterfaceFactory.jstatic_instance)
  (when (eq? ContextConfigurationInterfaceFactory.jcell_instance 'jnone) (set! ContextConfigurationInterfaceFactory.jcell_instance (ContextConfigurationInterfaceFactory.jnew_0)))
  ContextConfigurationInterfaceFactory.jcell_instance)
(define (ContextConfigurationInterfaceFactory.jsetstatic_instance value) (set! ContextConfigurationInterfaceFactory.jcell_instance value))

(define (ContextConfigurationInterfaceFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ContextConfigurationInterfaceFactory.jnew_0)
  (define this (new ContextConfigurationInterfaceFactory% [jclass "ContextConfigurationInterfaceFactory"]))
  (ContextConfigurationInterfaceFactory.jinit_0 this)
  this)

(define (ContextConfigurationInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ContextConfigurationInterfaceFactory.jstatic_instance)))))



