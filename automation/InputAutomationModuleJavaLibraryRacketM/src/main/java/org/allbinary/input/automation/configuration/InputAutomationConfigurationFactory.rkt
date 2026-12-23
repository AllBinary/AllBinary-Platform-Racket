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
  "../../../../../java/io/FileInputStream.rkt"
  "../../../../../java/util/List.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./InputAutomationConfiguration.rkt" (InputAutomationConfiguration.jnew_0 InputAutomationConfiguration.jm_getFile_0)])
(provide (all-defined-out))

(define InputAutomationConfigurationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory")
    (field [f_logUtil JR.null])
    (field [f_inputAutomationConfiguration JR.null])
    (define/public (jm_init_1 _abeClientInformation)
    (let ([_logUtil JR.null][_commonStrings JR.null][_INPUT_AUTOMATION_CONFIGURATION JR.null][_file JR.null][_jaxbContext JR.null][_unmarshaller JR.null][_root JR.null][_inputAutomationModuleConfigurationList JR.null][_size JR.null][_inputAutomationModuleConfiguration JR.null][_index JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _INPUT_AUTOMATION_CONFIGURATION "InputAutomationConfiguration")
        (set! _file (InputAutomationConfiguration.jm_getFile_0))
        (if (JR.send _file jm_isFile_0)
            (begin
            (JR.send _logUtil jm_putF_3 "LoadingConfiguration" _INPUT_AUTOMATION_CONFIGURATION (JR.get-field f_INIT _commonStrings))
            (set! _jaxbContext (JAXBContext.jm_newInstance_1 "InputAutomationConfiguration"))
            (set! _unmarshaller (JR.send _jaxbContext jm_createUnmarshaller_0))
            (set! _root (JR.send _unmarshaller jm_unmarshal_2 (StreamSource.jnew_1 (FileInputStream.jnew_1 _file)) "InputAutomationConfiguration"))
            (JR.set-field! f_inputAutomationConfiguration this (JR.send _root jm_getValue_0))
            (set! _inputAutomationModuleConfigurationList (JR.send (JR.get-field f_inputAutomationConfiguration this) jm_getInputAutomationModuleConfigurationList_0))
            (JR.send _logUtil jm_putF_3 (JR.concat (JR.concat (JR.concat "isInstalled: " (JR.boolean (JR.send (JR.get-field f_inputAutomationConfiguration this) jm_isInstalled_0))) " inputAutomationModuleConfigurationList: ") (JR.str _inputAutomationModuleConfigurationList)) _INPUT_AUTOMATION_CONFIGURATION (JR.get-field f_INIT _commonStrings))
            (when (not (JR.null? _inputAutomationModuleConfigurationList))
                (begin
                (set! _size (JR.send _inputAutomationModuleConfigurationList jm_size_0))
                (set! _inputAutomationModuleConfiguration JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _inputAutomationModuleConfiguration (JR.send _inputAutomationModuleConfigurationList jm_get_1 _index))
                    (JR.send _inputAutomationModuleConfiguration jm_init_1 _abeClientInformation))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.send _logUtil jm_putF_3 "LoadedConfiguration" _INPUT_AUTOMATION_CONFIGURATION (JR.get-field f_INIT _commonStrings)))
            (begin
            (JR.send _logUtil jm_putF_3 "New Configuration" _INPUT_AUTOMATION_CONFIGURATION (JR.get-field f_INIT _commonStrings))
            (JR.set-field! f_inputAutomationConfiguration this (InputAutomationConfiguration.jnew_0)))))))))
(define (InputAutomationConfigurationFactory.jclassValue) InputAutomationConfigurationFactory%)
(JR.registerType "InputAutomationConfigurationFactory" InputAutomationConfigurationFactory%)

(define InputAutomationConfigurationFactory.jcell_instance 'jnone)
(define (InputAutomationConfigurationFactory.jstatic_instance)
  (when (eq? InputAutomationConfigurationFactory.jcell_instance 'jnone) (set! InputAutomationConfigurationFactory.jcell_instance (InputAutomationConfigurationFactory.jnew_0)))
  InputAutomationConfigurationFactory.jcell_instance)
(define (InputAutomationConfigurationFactory.jsetstatic_instance value) (set! InputAutomationConfigurationFactory.jcell_instance value))

(define (InputAutomationConfigurationFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_inputAutomationConfiguration this JR.null)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationConfigurationFactory.jnew_0)
  (define this (new InputAutomationConfigurationFactory% [jclass "InputAutomationConfigurationFactory"]))
  (InputAutomationConfigurationFactory.jinit_0 this)
  this)

(define (InputAutomationConfigurationFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputAutomationConfigurationFactory.jstatic_instance)))))



