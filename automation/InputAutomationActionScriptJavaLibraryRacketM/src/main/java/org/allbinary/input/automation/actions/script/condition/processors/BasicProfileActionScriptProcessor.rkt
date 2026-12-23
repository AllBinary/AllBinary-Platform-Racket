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
;; package org.allbinary.input.automation.actions.script.condition.processors

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItem.rkt"
  "./ProfileActionScriptProcessorInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/input/automation/actions/script/JTreeInterfaceFactory.rkt" (JTreeInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface.rkt" (ProfileActionScriptConditionInterface.jclassValue)])
(lazy-require ["./GenericProfileActionScriptProcessorData.rkt" (GenericProfileActionScriptProcessorData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItem.rkt"))
(provide (all-from-out "./ProfileActionScriptProcessorInterface.rkt"))

(define BasicProfileActionScriptProcessor%
  (class ProfileActionScriptItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor")
    (define/override (jm_actionPerformed_1 _actionEvent)
    (let ([_profileActionScriptConditionInterface JR.null])
      (let/ec jreturn
        (super jm_actionPerformed_1 _actionEvent)
        (when (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_DELETE)) 0)
            (begin
            (when (is-a? (JR.send this jm_getParent_0) (ProfileActionScriptConditionInterface.jclassValue))
                (begin
                (set! _profileActionScriptConditionInterface (JR.send this jm_getParent_0))
                (JR.send _profileActionScriptConditionInterface jm_removeProcessor_1 this)
                (JR.send (JR.send (JTreeInterfaceFactory.jm_getInstance_0) jm_getJTreeInterface_0) jm_updateJTree_0))))))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionScriptProcessorData.jstatic_NAME)))
        (jreturn _node))))))
(define (BasicProfileActionScriptProcessor.jclassValue) BasicProfileActionScriptProcessor%)
(JR.registerType "BasicProfileActionScriptProcessor" BasicProfileActionScriptProcessor%)

(JR.registerClass! BasicProfileActionScriptProcessor% ProfileActionScriptItem% #f)

(define (BasicProfileActionScriptProcessor.jinit_2 this _label _node)
  (ProfileActionScriptItem.jinit_2 this _label _node)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicProfileActionScriptProcessor.jnew_2 _label _node)
  (JR.clinitChain ProfileActionScriptItem%)
  (define this (new BasicProfileActionScriptProcessor% [jclass "BasicProfileActionScriptProcessor"]))
  (BasicProfileActionScriptProcessor.jinit_2 this _label _node)
  this)

(define (BasicProfileActionScriptProcessor.jinit_1 this _label)
  (ProfileActionScriptItem.jinit_1 this _label)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicProfileActionScriptProcessor.jnew_1 _label)
  (JR.clinitChain ProfileActionScriptItem%)
  (define this (new BasicProfileActionScriptProcessor% [jclass "BasicProfileActionScriptProcessor"]))
  (BasicProfileActionScriptProcessor.jinit_1 this _label)
  this)



