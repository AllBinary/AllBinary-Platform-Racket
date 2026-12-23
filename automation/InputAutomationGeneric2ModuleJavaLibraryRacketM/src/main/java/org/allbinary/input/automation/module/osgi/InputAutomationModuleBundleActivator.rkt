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
;; package org.allbinary.input.automation.module.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/osgi/framework/BundleActivator.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/configuration/InputAutomationConfigurationUtil.rkt" (InputAutomationConfigurationUtil.jm_getChangeEvent_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/osgi/OSGIActivatorUtil.rkt" (OSGIActivatorUtil.jm_registerAsService_3)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/osgi/framework/BundleActivator.rkt"))

(define InputAutomationModuleBundleActivator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_inputAutomationModuleInterface JR.null])
    (field [f_serviceFactory JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getInputAutomationConfigurationModuleChangeListener_1 _context)
    (let ([_serviceReference JR.null][_inputAutomationConfigurationModuleChangeListener JR.null])
      (let/ec jreturn
        (set! _serviceReference (JR.send _context jm_getServiceReference_1 "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener"))
        (if (not (JR.null? _serviceReference))
            (begin
            (set! _inputAutomationConfigurationModuleChangeListener (JR.send _context jm_getService_1 _serviceReference))
            (when (JR.null? _inputAutomationConfigurationModuleChangeListener)
                (begin
                (raise (JR.newException "Exception" "No Service For ServiceReference"))))
            (jreturn _inputAutomationConfigurationModuleChangeListener))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No ServiceReference: " "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener") this "addModules")
            (jreturn JR.null))))))
    (define/public (jm_addModules_1 _context)
    (let ([_inputAutomationConfigurationModuleChangeListener JR.null][_inputAutomationConfigurationModuleChangeEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "addModules")))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "addModules")
            (set! _inputAutomationConfigurationModuleChangeListener (JR.send this jm_getInputAutomationConfigurationModuleChangeListener_1 _context))
            (when (not (JR.null? _inputAutomationConfigurationModuleChangeListener))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send this jm_getInputAutomationModuleInterface_0)))
                        (let/ec jcontinue
                    (set! _inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.jm_getChangeEvent_1 (vector-ref (JR.send this jm_getInputAutomationModuleInterface_0) _index)))
                    (JR.send _inputAutomationConfigurationModuleChangeListener jm_onAdd_1 _inputAutomationConfigurationModuleChangeEvent))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
    (define/public (jm_registerAsService_1 _bundleContext)
    (let ()
      (let/ec jreturn
        (OSGIActivatorUtil.jm_registerAsService_3 _bundleContext (JR.send this jm_getServiceFactory_0) "bundle.input.automation.module.InputAutomationModuleServiceInterface"))))
    (define/public (jm_removeModules_1 _context)
    (let ([_inputAutomationConfigurationModuleChangeListener JR.null][_inputAutomationConfigurationModuleChangeEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeModules")))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "removeModules")
            (set! _inputAutomationConfigurationModuleChangeListener (JR.send this jm_getInputAutomationConfigurationModuleChangeListener_1 _context))
            (when (not (JR.null? _inputAutomationConfigurationModuleChangeListener))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send this jm_getInputAutomationModuleInterface_0)))
                        (let/ec jcontinue
                    (set! _inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.jm_getChangeEvent_1 (vector-ref (JR.send this jm_getInputAutomationModuleInterface_0) _index)))
                    (JR.send _inputAutomationConfigurationModuleChangeListener jm_onRemove_1 _inputAutomationConfigurationModuleChangeEvent))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
    (define/public (jm_start_1 _context)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_START (JR.get-field f_commonStrings this)))
        (JR.send this jm_addModules_1 _context)
        (JR.send this jm_registerAsService_1 _context))))
    (define/public (jm_stop_1 _context)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "stop")
        (JR.send this jm_removeModules_1 _context))))
    (define/public (jm_getInputAutomationModuleInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationModuleInterface this)))))
    (define/public (jm_setInputAutomationModuleInterface_1 _inputAutomationModuleInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationModuleInterface this _inputAutomationModuleInterface))))
    (define/public (jm_getServiceFactory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_serviceFactory this)))))
    (define/public (jm_setServiceFactory_1 _serviceObject)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_serviceFactory this _serviceObject))))))
(define (InputAutomationModuleBundleActivator.jclassValue) InputAutomationModuleBundleActivator%)
(JR.registerType "InputAutomationModuleBundleActivator" InputAutomationModuleBundleActivator%)

(define (InputAutomationModuleBundleActivator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_0))))
(define (InputAutomationModuleBundleActivator.jnew_0)
  (define this (new InputAutomationModuleBundleActivator% [jclass "InputAutomationModuleBundleActivator"]))
  (InputAutomationModuleBundleActivator.jinit_0 this)
  this)



