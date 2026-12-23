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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "../../../../../../../java/lang/Boolean.rkt"
  "./BasicProfileActionScriptCondition.rkt"
  "./AlwaysActionScriptConditionInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./AlwaysActionScriptConditionJPanel.rkt" (AlwaysActionScriptConditionJPanel.jnew_1)])
(lazy-require ["./AlwaysActionScriptConditionData.rkt" (AlwaysActionScriptConditionData.jstatic_IS_ON AlwaysActionScriptConditionData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./BasicProfileActionScriptCondition.rkt"))
(provide (all-from-out "./AlwaysActionScriptConditionInterface.rkt"))

(define AlwaysActionScriptCondition%
  (class BasicProfileActionScriptCondition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition")
    (field [f_alwaysActionScriptConditionJPanel JR.null])
    (field [f_isOn #f])
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_alwaysActionScriptConditionJPanel this (AlwaysActionScriptConditionJPanel.jnew_1 this)))))
    (define/public (jm_isIsOn_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isOn this)))))
    (define/public (jm_setIsOn_1 _isOn)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isOn this _isOn))))
    (define/override (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_alwaysActionScriptConditionJPanel this) jm_getAlwaysActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (AlwaysActionScriptConditionData.jstatic_IS_ON) (JR.boolean (JR.send this jm_isIsOn_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNodeWithValueNodes_3 _document (AlwaysActionScriptConditionData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (jreturn _node))))
    (define/override (jm_shouldProcess_1 _frame)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isIsOn_0)
            (begin
            (jreturn (super jm_shouldProcess_1 _frame))))
        (jreturn #f))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Is On: " (JR.boolean (JR.send this jm_isIsOn_0))) this "log"))))))
(define (AlwaysActionScriptCondition.jclassValue) AlwaysActionScriptCondition%)
(JR.registerType "AlwaysActionScriptCondition" AlwaysActionScriptCondition%)

(JR.registerClass! AlwaysActionScriptCondition% BasicProfileActionScriptCondition% #f)

(define AlwaysActionScriptCondition.jcell_NAME 'jnone)
(define (AlwaysActionScriptCondition.jstatic_NAME)
  (when (eq? AlwaysActionScriptCondition.jcell_NAME 'jnone) (set! AlwaysActionScriptCondition.jcell_NAME "Always On/Off"))
  AlwaysActionScriptCondition.jcell_NAME)
(define (AlwaysActionScriptCondition.jsetstatic_NAME value)
  (JR.clinitChain BasicProfileActionScriptCondition%) (set! AlwaysActionScriptCondition.jcell_NAME value))

(define (AlwaysActionScriptCondition.jinit_1 this _node)
  (BasicProfileActionScriptCondition.jinit_2 this (AlwaysActionScriptCondition.jstatic_NAME) _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_actionNode JR.null][_nodeList JR.null][_childNode JR.null][_booleanString JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (AlwaysActionScriptConditionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNode))
            (begin
            (set! _nodeList (JR.send _actionNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _childNode (JR.send _nodeList jm_item_1 _index))
                (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (AlwaysActionScriptConditionData.jstatic_IS_ON)) 0)
                    (begin
                    (set! _booleanString (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setIsOn_1 _booleanString))
                    (begin
                    (raise (JR.newException "Exception" "Action Script Condition Unknown Node")))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (raise (JR.newException "Exception" "Action Script Condition Node Null"))))
        (JR.send this jm_init_0))))
(define (AlwaysActionScriptCondition.jnew_1 _node)
  (JR.clinitChain BasicProfileActionScriptCondition%)
  (define this (new AlwaysActionScriptCondition% [jclass "AlwaysActionScriptCondition"]))
  (AlwaysActionScriptCondition.jinit_1 this _node)
  this)

(define (AlwaysActionScriptCondition.jinit_0 this)
  (BasicProfileActionScriptCondition.jinit_1 this (AlwaysActionScriptCondition.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0))))
(define (AlwaysActionScriptCondition.jnew_0)
  (JR.clinitChain BasicProfileActionScriptCondition%)
  (define this (new AlwaysActionScriptCondition% [jclass "AlwaysActionScriptCondition"]))
  (AlwaysActionScriptCondition.jinit_0 this)
  this)



