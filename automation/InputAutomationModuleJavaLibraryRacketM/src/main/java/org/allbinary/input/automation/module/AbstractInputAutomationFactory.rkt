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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/net/URL.rkt"
  "./InputAutomationModuleFactoryInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/java/help/JavaHelpUtil.rkt" (JavaHelpUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./InputAutomationModuleFactoryInterface.rkt"))

(define AbstractInputAutomationFactory%
  (class InputAutomationModuleFactoryInterface%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.AbstractInputAutomationFactory")
    (field [f_name JR.null])
    (field [f_jPanel JR.null])
    (field [f_helpSet JR.null])
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/override (jm_getConfigurationJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jPanel this)))))
    (define/override (jm_getHelpSet_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_helpSet this)))))))
(define (AbstractInputAutomationFactory.jclassValue) AbstractInputAutomationFactory%)
(JR.registerType "AbstractInputAutomationFactory" AbstractInputAutomationFactory%)

(JR.registerClass! AbstractInputAutomationFactory% InputAutomationModuleFactoryInterface% #f)

(define (AbstractInputAutomationFactory.jinit_3 this _name _jPanel _helpSet)
  (InputAutomationModuleFactoryInterface.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_jPanel this _jPanel)
        (JR.set-field! f_helpSet this _helpSet))))
(define (AbstractInputAutomationFactory.jnew_3 _name _jPanel _helpSet)
  (JR.clinitChain InputAutomationModuleFactoryInterface%)
  (define this (new AbstractInputAutomationFactory% [jclass "AbstractInputAutomationFactory"]))
  (AbstractInputAutomationFactory.jinit_3 this _name _jPanel _helpSet)
  this)

(define (AbstractInputAutomationFactory.jinit_2 this _name _jPanel)
  (InputAutomationModuleFactoryInterface.jinit_0 this)
    
    
    
    (let ([_url JR.null])
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_jPanel this _jPanel)
        (set! _url (JR.classCall (JR.javaClass this) 'jm_getResource_1 "/help/Help.hs"))
        (JR.set-field! f_helpSet this (JR.send (JavaHelpUtil.jm_getInstance_0) jm_getHelpSet_1 _url)))))
(define (AbstractInputAutomationFactory.jnew_2 _name _jPanel)
  (JR.clinitChain InputAutomationModuleFactoryInterface%)
  (define this (new AbstractInputAutomationFactory% [jclass "AbstractInputAutomationFactory"]))
  (AbstractInputAutomationFactory.jinit_2 this _name _jPanel)
  this)



