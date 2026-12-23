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
;; package bundle.input.automation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/osgi/framework/BundleActivator.rkt"
  "../../../java/lang/Thread.rkt"
  "./InputAutomationBundleActivatorListenerInterface.rkt")
(lazy-require ["../../../org/allbinary/input/automation/InputAutomationJFrame.rkt" (InputAutomationJFrame.jm_create_1 InputAutomationJFrame.jm_getInstance_0 InputAutomationJFrame.jm_destroy_0)])
(lazy-require ["../../../org/allbinary/input/automation/module/osgi/InputAutomationModuleServiceConsumer.rkt" (InputAutomationModuleServiceConsumer.jnew_1)])
(lazy-require ["../../../org/allbinary/input/automation/module/osgi/InputAutomationNewBundleRunnable.rkt" (InputAutomationNewBundleRunnable.jnew_1)])
(lazy-require ["../../../org/allbinary/input/automation/osgi/InputAutomationServiceFactory.rkt" (InputAutomationServiceFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/input/automation/robot/osgi/InputAutomationRobotServiceConsumer.rkt" (InputAutomationRobotServiceConsumer.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/osgi/OSGIActivatorUtil.rkt" (OSGIActivatorUtil.jm_registerAsService_3)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/osgi/framework/BundleActivator.rkt"))
(provide (all-from-out "./InputAutomationBundleActivatorListenerInterface.rkt"))

(define InputAutomationBundleActivator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.InputAutomationBundleActivator")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_start_1 _bundleContext)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_START (JR.get-field f_commonStrings this)) _e)
            (raise _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_START (JR.get-field f_commonStrings this)))
            (set! InputAutomationBundleActivator.jcell_bundleContext _bundleContext)
            (set! InputAutomationBundleActivator.jcell_moduleManagementThread (Thread.jnew_1 (InputAutomationNewBundleRunnable.jnew_1 this)))
            (JR.send (InputAutomationBundleActivator.jstatic_moduleManagementThread) jm_start_0)
            (InputAutomationJFrame.jm_create_1 this)))))
    (define/public (jm_registerAsService_0)
    (let ()
      (let/ec jreturn
        (OSGIActivatorUtil.jm_registerAsService_3 (JR.send this jm_getBundleContext_0) (InputAutomationServiceFactory.jm_getInstance_0) "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener")
        (OSGIActivatorUtil.jm_registerAsService_3 (JR.send this jm_getBundleContext_0) (InputAutomationServiceFactory.jm_getInstance_0) "bundle.input.automation.robot.InputAutomationRobotChangeListener"))))
    (define/public (jm_useServices_0)
    (let ()
      (let/ec jreturn
        (JR.send (InputAutomationRobotServiceConsumer.jnew_1 (JR.send this jm_getBundleContext_0)) jm_process_0)
        (JR.send (InputAutomationModuleServiceConsumer.jnew_1 (JR.send this jm_getBundleContext_0)) jm_process_0))))
    (define/public (jm_stop_1 _context)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "stop")
        (if (not (JR.null? (InputAutomationJFrame.jm_getInstance_0)))
            (begin
            (InputAutomationJFrame.jm_destroy_0))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Nothing to stop" this "stop"))))))))
(define (InputAutomationBundleActivator.jclassValue) InputAutomationBundleActivator%)
(JR.registerType "InputAutomationBundleActivator" InputAutomationBundleActivator%)

(define InputAutomationBundleActivator.jcell_moduleManagementThread 'jnone)
(define (InputAutomationBundleActivator.jstatic_moduleManagementThread)
  (when (eq? InputAutomationBundleActivator.jcell_moduleManagementThread 'jnone) (set! InputAutomationBundleActivator.jcell_moduleManagementThread JR.null))
  InputAutomationBundleActivator.jcell_moduleManagementThread)
(define (InputAutomationBundleActivator.jsetstatic_moduleManagementThread value) (set! InputAutomationBundleActivator.jcell_moduleManagementThread value))

(define InputAutomationBundleActivator.jcell_bundleContext 'jnone)
(define (InputAutomationBundleActivator.jstatic_bundleContext)
  (when (eq? InputAutomationBundleActivator.jcell_bundleContext 'jnone) (set! InputAutomationBundleActivator.jcell_bundleContext JR.null))
  InputAutomationBundleActivator.jcell_bundleContext)
(define (InputAutomationBundleActivator.jsetstatic_bundleContext value) (set! InputAutomationBundleActivator.jcell_bundleContext value))

(define (InputAutomationBundleActivator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (InputAutomationBundleActivator.jnew_0)
  (define this (new InputAutomationBundleActivator% [jclass "InputAutomationBundleActivator"]))
  (InputAutomationBundleActivator.jinit_0 this)
  this)

(define (InputAutomationBundleActivator.jm_getBundleContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputAutomationBundleActivator.jstatic_bundleContext)))))



