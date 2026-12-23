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
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["./UserConfigurationData.rkt" (UserConfigurationData.jstatic_NAME UserConfigurationData.jstatic_UNCRYPTED_EXTENSION UserConfigurationData.jstatic_ENCRYPTED_EXTENSION)])
(lazy-require ["./UserConfigurationView.rkt" (UserConfigurationView.jnew_1)])
(lazy-require ["./UserConfiguration.rkt" (UserConfiguration.jnew_0)])
(provide (all-defined-out))

(define UserConfigurationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory")))
(define (UserConfigurationInterfaceFactory.jclassValue) UserConfigurationInterfaceFactory%)
(JR.registerType "UserConfigurationInterfaceFactory" UserConfigurationInterfaceFactory%)

(define UserConfigurationInterfaceFactory.jcell_configurationName 'jnone)
(define (UserConfigurationInterfaceFactory.jstatic_configurationName)
  (when (eq? UserConfigurationInterfaceFactory.jcell_configurationName 'jnone) (set! UserConfigurationInterfaceFactory.jcell_configurationName "DefaultUserConfiguration"))
  UserConfigurationInterfaceFactory.jcell_configurationName)
(define (UserConfigurationInterfaceFactory.jsetstatic_configurationName value) (set! UserConfigurationInterfaceFactory.jcell_configurationName value))

(define (UserConfigurationInterfaceFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UserConfigurationInterfaceFactory.jnew_0)
  (define this (new UserConfigurationInterfaceFactory% [jclass "UserConfigurationInterfaceFactory"]))
  (UserConfigurationInterfaceFactory.jinit_0 this)
  this)

(define (UserConfigurationInterfaceFactory.jm_getInstance_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Document"))
         ((lambda (_document)
    (let ([_configurationNode JR.null])
      (let/ec jreturn
        (set! _configurationNode (DomSearchHelper.jm_getNode_2 (UserConfigurationData.jstatic_NAME) (JR.send _document jm_getChildNodes_0)))
        (jreturn (JR.send (UserConfigurationView.jnew_1 _configurationNode) jm_getUserConfigurationInterface_0))))) jp1)]
        [else
         ((lambda (_userRole)
    (let ([_abPath JR.null][_documentString JR.null][_document JR.null])
      (let/ec jreturn
        (set! _abPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_USERCONFIGURATIONPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.concat (JR.concat (JR.concat (UserConfigurationInterfaceFactory.jstatic_configurationName) (JR.send _userRole jm_toString_0)) (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))) (UserConfigurationData.jstatic_UNCRYPTED_EXTENSION))))
        (set! _documentString (JR.send (CryptFileReader.jnew_2 (UserConfigurationData.jstatic_UNCRYPTED_EXTENSION) (UserConfigurationData.jstatic_ENCRYPTED_EXTENSION)) jm_get_1 _abPath))
        (set! _document (DomDocumentHelper.jm_create_1 _documentString))
        (jreturn (UserConfigurationInterfaceFactory.jm_getInstance_1 _document))))) jp1)]))

(define (UserConfigurationInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (UserConfiguration.jnew_0)))))



