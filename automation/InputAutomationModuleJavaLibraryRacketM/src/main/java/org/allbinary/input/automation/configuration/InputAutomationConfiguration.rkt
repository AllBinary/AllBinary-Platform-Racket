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
;; package org.allbinary.input.automation.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/File.rkt"
  "../../../../../java/util/List.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentFileHelper.rkt" (DomDocumentFileHelper.jm_save_2)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFile_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

;name="inputAutomationConfiguration", 
(define InputAutomationConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.configuration.InputAutomationConfiguration")
    (field [f_logUtil JR.null])
    (field [f_installed #f])
    (field [f_inputAutomationModuleConfigurationList JR.null])
    (define/public (jm_isInstalled_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_installed this)))))
    (define/public (jm_setInstalled_1 _installed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_installed this _installed)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Installed: " (JR.boolean _installed)) this "setIntalled"))))
    (define/public (jm_getInputAutomationModuleConfigurationList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationModuleConfigurationList this)))))
    (define/public (jm_save_0)
    (let ([_document JR.null][_file JR.null][_jaxbContext JR.null][_marshaller JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_0))
        (set! _file (File.jnew_1 (InputAutomationConfiguration.jstatic_FILENAME)))
        (JR.send (FileUtil.jm_getInstance_0) jm_copy_2 (AbPath.jnew_2 (JR.send _file jm_getAbsolutePath_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) (AbPath.jnew_2 (JR.concat (JR.send _file jm_getAbsolutePath_0) ".bak.xml") (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _jaxbContext (JAXBContext.jm_newInstance_1 "org.allbinary.input.automation.configuration.InputAutomationConfiguration"))
        (set! _marshaller (JR.send _jaxbContext jm_createMarshaller_0))
        (JR.send _marshaller jm_setProperty_2 (Marshaller.jstatic_JAXB_FORMATTED_OUTPUT) #t)
        (JR.send _marshaller jm_marshal_2 this _document)
        (DomDocumentFileHelper.jm_save_2 (FileWrapperUtil.jm_wrapFile_1 _file) _document))))))
(define (InputAutomationConfiguration.jclassValue) InputAutomationConfiguration%)
(JR.registerType "InputAutomationConfiguration" InputAutomationConfiguration%)

(define InputAutomationConfiguration.jcell_FILENAME 'jnone)
(define (InputAutomationConfiguration.jstatic_FILENAME)
  (when (eq? InputAutomationConfiguration.jcell_FILENAME 'jnone) (set! InputAutomationConfiguration.jcell_FILENAME "InputAutomationConfig.xml"))
  InputAutomationConfiguration.jcell_FILENAME)
(define (InputAutomationConfiguration.jsetstatic_FILENAME value) (set! InputAutomationConfiguration.jcell_FILENAME value))

(define (InputAutomationConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationConfiguration.jnew_0)
  (define this (new InputAutomationConfiguration% [jclass "InputAutomationConfiguration"]))
  (InputAutomationConfiguration.jinit_0 this)
  this)

(define (InputAutomationConfiguration.jm_getFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (File.jnew_1 (InputAutomationConfiguration.jstatic_FILENAME))))))



