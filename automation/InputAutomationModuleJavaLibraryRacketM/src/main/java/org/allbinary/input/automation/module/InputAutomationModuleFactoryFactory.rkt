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
  "../../../../../java/util/Collection.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Iterator.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/help/JavaHelpSetNotifier.rkt" (JavaHelpSetNotifier.jm_isNotified_1)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./DefaultListModelHelper.rkt" (DefaultListModelHelper.jnew_0)])
(provide (all-defined-out))

(define InputAutomationModuleFactoryFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory")
    (field [f_logUtil JR.null])
    (field [f_hashMap JR.null])
    (field [f_defaultListModelHelper JR.null])
    (field [f_helpSetListenerInterface JR.null])
    (define/public (jm_add_1 _inputAutomationModuleConfiguration)
    (let ([_inputAutomationModuleInterface JR.null][_helpSet JR.null][_helpSetEvent JR.null])
      (let/ec jreturn
        (set! _inputAutomationModuleInterface (JR.send _inputAutomationModuleConfiguration jm_getInputAutomationModuleInterface_0))
        (JR.send (JR.get-field f_hashMap this) jm_put_2 (JR.send _inputAutomationModuleConfiguration jm_getName_0) _inputAutomationModuleInterface)
        (JR.send (JR.get-field f_defaultListModelHelper this) jm_add_1 (JR.send _inputAutomationModuleConfiguration jm_getName_0))
        (set! _helpSet (JR.send _inputAutomationModuleInterface jm_getHelpSet_0))
        (when (not (JavaHelpSetNotifier.jm_isNotified_1 _helpSet))
            (begin
            (set! _helpSetEvent (HelpSetEvent.jnew_3 this _helpSet (HelpSetEvent.jstatic_HELPSET_ADDED)))
            (JR.send (JR.get-field f_helpSetListenerInterface this) jm_helpSetAdded_1 _helpSetEvent))))))
    (define/public (jm_getListModel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_defaultListModelHelper this) jm_getListModel_0)))))
    (define/public (jm_getInstance_1 _moduleName)
    (let ([_commonStrings JR.null][_inputAutomationModuleFactoryInterface JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Getting Module: " _moduleName) this (JR.get-field f_GET_INSTANCE _commonStrings))
        (set! _inputAutomationModuleFactoryInterface (JR.send (JR.get-field f_hashMap this) jm_get_1 _moduleName))
        (when (JR.null? _inputAutomationModuleFactoryInterface)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Module: " _moduleName) " was null") this (JR.get-field f_GET_INSTANCE _commonStrings))))
        (jreturn _inputAutomationModuleFactoryInterface))))))
(define (InputAutomationModuleFactoryFactory.jclassValue) InputAutomationModuleFactoryFactory%)
(JR.registerType "InputAutomationModuleFactoryFactory" InputAutomationModuleFactoryFactory%)

(define (InputAutomationModuleFactoryFactory.jinit_2 this _inputAutomationModuleConfigurations _helpSetListenerInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_collection JR.null][_iterator JR.null][_inputAutomationModuleConfiguration JR.null])
      (let/ec jreturn
        (JR.set-field! f_helpSetListenerInterface this _helpSetListenerInterface)
        (JR.set-field! f_defaultListModelHelper this (DefaultListModelHelper.jnew_0))
        (JR.set-field! f_hashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _collection (JR.send (JR.send _inputAutomationModuleConfigurations jm_getHashMap_0) jm_values_0))
        (set! _iterator (JR.send _collection jm_iterator_0))
        (set! _inputAutomationModuleConfiguration JR.null)
        (let/ec jbreak (let jloop () (when (JR.send _iterator jm_hasNext_0)
                (let/ec jcontinue
            (set! _inputAutomationModuleConfiguration (JR.send _iterator jm_next_0))
            (JR.send this jm_add_1 _inputAutomationModuleConfiguration)) (jloop))))
        (JR.send (JR.get-field f_defaultListModelHelper this) jm_initDefaultModelList_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat "Loaded " (JR.str (JR.send (JR.get-field f_hashMap this) jm_size_0))) "/") (JR.str (JR.send (JR.send (JR.get-field f_defaultListModelHelper this) jm_getListModel_0) jm_getSize_0))) " Input Automation Modules") this "Contructor"))))
(define (InputAutomationModuleFactoryFactory.jnew_2 _inputAutomationModuleConfigurations _helpSetListenerInterface)
  (define this (new InputAutomationModuleFactoryFactory% [jclass "InputAutomationModuleFactoryFactory"]))
  (InputAutomationModuleFactoryFactory.jinit_2 this _inputAutomationModuleConfigurations _helpSetListenerInterface)
  this)



