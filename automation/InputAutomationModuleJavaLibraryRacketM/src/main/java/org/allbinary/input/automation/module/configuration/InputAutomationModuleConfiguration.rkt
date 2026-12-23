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
;; package org.allbinary.input.automation.module.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createTextNode_3)])
(lazy-require ["../../../../../../org/allbinary/input/automation/InputAutomationData.rkt" (InputAutomationData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/input/automation/module/InputAutomationModuleData.rkt" (InputAutomationModuleData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define InputAutomationModuleConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_className JR.null])
    (field [f_name JR.null])
    (field [f_inputAutomationModuleInterface JR.null])
    (define/public (jm_init_2 _abeClientInformation _node)
    (let ([_nodeList JR.null][_classNameNode JR.null])
      (let/ec jreturn
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (if (not (JR.null? _nodeList))
            (begin
            (set! _classNameNode (DomSearchHelper.jm_getNode_2 (DynamicObjectData.jstatic_NAME) _nodeList))
            (if (not (JR.null? _classNameNode))
                (begin
                (JR.send this jm_setClassName_1 (DomNodeHelper.jm_getTextNodeValue_1 _classNameNode))
                (JR.send this jm_init_1 _abeClientInformation))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Class Node Null" this (JR.get-field f_INIT (JR.get-field f_commonStrings this))))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (InputAutomationData.jstatic_NAME) " Node Has No Children") this "Contructor"))))))
    (define/public (jm_init_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)
            (raise (JR.newException "RuntimeException"))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Name: " (JR.send this jm_getName_0)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "ClassName: " (JR.get-field f_className this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
            (JR.send this jm_setInputAutomationModuleInterface_1 (JR.send (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_0) jm_getInstance_2 _abeClientInformation (JR.send this jm_getClassName_0)))))))
    (define/public (jm_toDomNode_1 _document)
    (let ([_node JR.null][_classNameNode JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (InputAutomationModuleData.jstatic_NAME)))
        (set! _classNameNode (ModDomHelper.jm_createTextNode_3 _document (DynamicObjectData.jstatic_NAME) (JR.send this jm_getClassName_0)))
        (JR.send _node jm_appendChild_1 _classNameNode)
        (jreturn _node))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Name: " _name) this "setName")
        (JR.set-field! f_name this _name))))
    (define/public (jm_getClassName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_className this)))))
    (define/public (jm_setClassName_1 _className)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "ClassName : " _className) this "setClassName")
        (JR.set-field! f_className this _className))))
    (define/public (jm_getInputAutomationModuleInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationModuleInterface this)))))
    (define/public (jm_setInputAutomationModuleInterface_1 _inputAutomationModuleInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "InputAutomationModuleFactoryInterface : " (JR.str _inputAutomationModuleInterface)) this "setInputAutomationModuleInterface")
        (JR.set-field! f_inputAutomationModuleInterface this _inputAutomationModuleInterface)
        (JR.send this jm_setName_1 (JR.send (JR.get-field f_inputAutomationModuleInterface this) jm_getName_0)))))))
(define (InputAutomationModuleConfiguration.jclassValue) InputAutomationModuleConfiguration%)
(JR.registerType "InputAutomationModuleConfiguration" InputAutomationModuleConfiguration%)

(define (InputAutomationModuleConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationModuleConfiguration.jnew_0)
  (define this (new InputAutomationModuleConfiguration% [jclass "InputAutomationModuleConfiguration"]))
  (InputAutomationModuleConfiguration.jinit_0 this)
  this)

(define (InputAutomationModuleConfiguration.jinit_2 this _abeClientInformation _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 _abeClientInformation _node))))
(define (InputAutomationModuleConfiguration.jnew_2 _abeClientInformation _node)
  (define this (new InputAutomationModuleConfiguration% [jclass "InputAutomationModuleConfiguration"]))
  (InputAutomationModuleConfiguration.jinit_2 this _abeClientInformation _node)
  this)

(define (InputAutomationModuleConfiguration.jinit_3 this _abeClientInformation _name _className)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.send this jm_setClassName_1 _className)
        (JR.send this jm_init_1 _abeClientInformation))))
(define (InputAutomationModuleConfiguration.jnew_3 _abeClientInformation _name _className)
  (define this (new InputAutomationModuleConfiguration% [jclass "InputAutomationModuleConfiguration"]))
  (InputAutomationModuleConfiguration.jinit_3 this _abeClientInformation _name _className)
  this)

(define (InputAutomationModuleConfiguration.jinit_1 this _inputAutomationModuleInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputAutomationModuleInterface_1 _inputAutomationModuleInterface)
        (JR.send this jm_setClassName_1 (JR.javaClass (JR.get-field f_inputAutomationModuleInterface this))))))
(define (InputAutomationModuleConfiguration.jnew_1 _inputAutomationModuleInterface)
  (define this (new InputAutomationModuleConfiguration% [jclass "InputAutomationModuleConfiguration"]))
  (InputAutomationModuleConfiguration.jinit_1 this _inputAutomationModuleInterface)
  this)



