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
;; package org.allbinary.input.automation.osgi

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/osgi/framework/ServiceFactory.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/InputAutomationJFrame.rkt" (InputAutomationJFrame.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/osgi/framework/ServiceFactory.rkt"))

(define InputAutomationServiceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.osgi.InputAutomationServiceFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getService_2 _bundle _registration)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getService")
        (jreturn (InputAutomationJFrame.jm_getInstance_0)))))
    (define/public (jm_ungetService_3 _bundle _registration _service)
    (let ()
      (let/ec jreturn (void))))))
(define (InputAutomationServiceFactory.jclassValue) InputAutomationServiceFactory%)
(JR.registerType "InputAutomationServiceFactory" InputAutomationServiceFactory%)

(define InputAutomationServiceFactory.jcell_inputAutomationServiceFactory 'jnone)
(define (InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory)
  (when (eq? InputAutomationServiceFactory.jcell_inputAutomationServiceFactory 'jnone) (set! InputAutomationServiceFactory.jcell_inputAutomationServiceFactory (InputAutomationServiceFactory.jnew_0)))
  InputAutomationServiceFactory.jcell_inputAutomationServiceFactory)
(define (InputAutomationServiceFactory.jsetstatic_inputAutomationServiceFactory value) (set! InputAutomationServiceFactory.jcell_inputAutomationServiceFactory value))

(define (InputAutomationServiceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationServiceFactory.jnew_0)
  (define this (new InputAutomationServiceFactory% [jclass "InputAutomationServiceFactory"]))
  (InputAutomationServiceFactory.jinit_0 this)
  this)

(define (InputAutomationServiceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory)))))



