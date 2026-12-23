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
;; package org.allbinary.input.automation.robot.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/osgi/framework/BundleActivator.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/osgi/OSGIActivatorUtil.rkt" (OSGIActivatorUtil.jm_registerAsService_3)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./InputAutomationRobotUtil.rkt" (InputAutomationRobotUtil.jm_getChangeEvent_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/osgi/framework/BundleActivator.rkt"))

(define InputAutomationRobotBundleActivator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_inputRobotInterface JR.null])
    (field [f_serviceFactory JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_registerAsService_1 _bundleContext)
    (let ()
      (let/ec jreturn
        (OSGIActivatorUtil.jm_registerAsService_3 _bundleContext (JR.send this jm_getServiceFactory_0) "bundle.input.automation.robot.InputAutomationRobotServiceInterface"))))
    (define/public (jm_getInputAutomationRobotChangeListener_1 _context)
    (let ([_serviceReference JR.null][_inputAutomationRobotChangeListener JR.null])
      (let/ec jreturn
        (set! _serviceReference (JR.send _context jm_getServiceReference_1 "bundle.input.automation.robot.InputAutomationRobotChangeListener"))
        (if (not (JR.null? _serviceReference))
            (begin
            (set! _inputAutomationRobotChangeListener (JR.send _context jm_getService_1 _serviceReference))
            (when (JR.null? _inputAutomationRobotChangeListener)
                (begin
                (raise (JR.newException "Exception" "No Service For ServiceReference"))))
            (jreturn _inputAutomationRobotChangeListener))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No ServiceReference: " "bundle.input.automation.robot.InputAutomationRobotChangeListener") this "getInputAutomationRobotChangeListener")
            (jreturn JR.null))))))
    (define/public (jm_addRobots_1 _context)
    (let ([_inputAutomationRobotChangeListener JR.null][_inputAutomationRobotChangeEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "addModules")))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "addRobots")
            (set! _inputAutomationRobotChangeListener (JR.send this jm_getInputAutomationRobotChangeListener_1 _context))
            (when (not (JR.null? _inputAutomationRobotChangeListener))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send this jm_getInputRobotInterface_0)))
                        (let/ec jcontinue
                    (set! _inputAutomationRobotChangeEvent (InputAutomationRobotUtil.jm_getChangeEvent_1 (vector-ref (JR.send this jm_getInputRobotInterface_0) _index)))
                    (JR.send _inputAutomationRobotChangeListener jm_onAdd_1 _inputAutomationRobotChangeEvent))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
    (define/public (jm_removeRobots_1 _context)
    (let ([_inputAutomationRobotChangeListener JR.null][_inputAutomationRobotChangeEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeRobots")))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "removeRobots")
            (set! _inputAutomationRobotChangeListener (JR.send this jm_getInputAutomationRobotChangeListener_1 _context))
            (when (not (JR.null? _inputAutomationRobotChangeListener))
                (begin
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send this jm_getInputRobotInterface_0)))
                        (let/ec jcontinue
                    (set! _inputAutomationRobotChangeEvent (InputAutomationRobotUtil.jm_getChangeEvent_1 (vector-ref (JR.send this jm_getInputRobotInterface_0) _index)))
                    (JR.send _inputAutomationRobotChangeListener jm_onRemove_1 _inputAutomationRobotChangeEvent))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
    (define/public (jm_start_1 _context)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_START (JR.get-field f_commonStrings this)))
        (JR.send this jm_addRobots_1 _context)
        (JR.send this jm_registerAsService_1 _context))))
    (define/public (jm_stop_1 _context)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Stop" this (JR.get-field f_START (JR.get-field f_commonStrings this)))
        (JR.send this jm_removeRobots_1 _context))))
    (define/public (jm_getServiceFactory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_serviceFactory this)))))
    (define/public (jm_setServiceFactory_1 _serviceObject)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_serviceFactory this _serviceObject))))
    (define/public (jm_getInputRobotInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputRobotInterface this)))))
    (define/public (jm_setInputRobotInterface_1 _inputRobotInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputRobotInterface this _inputRobotInterface))))))
(define (InputAutomationRobotBundleActivator.jclassValue) InputAutomationRobotBundleActivator%)
(JR.registerType "InputAutomationRobotBundleActivator" InputAutomationRobotBundleActivator%)

(define (InputAutomationRobotBundleActivator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_0))))
(define (InputAutomationRobotBundleActivator.jnew_0)
  (define this (new InputAutomationRobotBundleActivator% [jclass "InputAutomationRobotBundleActivator"]))
  (InputAutomationRobotBundleActivator.jinit_0 this)
  this)



