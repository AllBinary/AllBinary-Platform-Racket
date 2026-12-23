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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../../org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionFactory.rkt" (ProfileActionScriptConditionFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionData.rkt" (GenericProfileActionData.jstatic_SCRIPT)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/w3c/dom/Node.rkt" (Node.jstatic_ELEMENT_NODE)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface.rkt"))

(define GenericProfileActionScript%
  (class DefaultMutableTreeNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_genericProfileActionJPanel JR.null])
    (field [f_profileActionConditionInterfaceVector JR.null])
    (define/public (jm_addCondition_1 _profileActionScriptNodeInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "addCondition")
        (JR.send (JR.send this jm_getProfileActionConditionInterfaceVector_0) jm_add_1 _profileActionScriptNodeInterface)
        (JR.send this jm_add_1 _profileActionScriptNodeInterface))))
    (define/public (jm_removeCondition_1 _profileActionScriptNodeInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "removeCondition")
        (JR.send (JR.send this jm_getProfileActionConditionInterfaceVector_0) jm_remove_1 _profileActionScriptNodeInterface)
        (JR.send this jm_remove_1 _profileActionScriptNodeInterface))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/public (jm_getProfileActionConditionInterfaceVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_profileActionConditionInterfaceVector this)))))
    (define/public (jm_setProfileActionConditionInterfaceVector_1 _profileActionConditionInterfaceVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_profileActionConditionInterfaceVector this _profileActionConditionInterfaceVector))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_vector JR.null][_size JR.null][_profileActionConditionInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionData.jstatic_SCRIPT)))
        (set! _vector (JR.send this jm_getProfileActionConditionInterfaceVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _profileActionConditionInterface (JR.send _vector jm_get_1 _index))
            (JR.send _node jm_appendChild_1 (JR.send _profileActionConditionInterface jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))))
(define (GenericProfileActionScript.jclassValue) GenericProfileActionScript%)
(JR.registerType "GenericProfileActionScript" GenericProfileActionScript%)

(define GenericProfileActionScript.jcell_NAME 'jnone)
(define (GenericProfileActionScript.jstatic_NAME)
  (when (eq? GenericProfileActionScript.jcell_NAME 'jnone) (set! GenericProfileActionScript.jcell_NAME "Root"))
  GenericProfileActionScript.jcell_NAME)
(define (GenericProfileActionScript.jsetstatic_NAME value) (set! GenericProfileActionScript.jcell_NAME value))

(define (GenericProfileActionScript.jinit_2 this _genericProfileActionJPanel _node)
  (JR.superInit this 'jsuper_1 (GenericProfileActionScript.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ([_actionScriptNode JR.null][_nodeList JR.null][_actionConditionNode JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_genericProfileActionJPanel this _genericProfileActionJPanel)
        (JR.send this jm_setProfileActionConditionInterfaceVector_1 (BasicArrayListD.jnew_0))
        (set! _actionScriptNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionData.jstatic_SCRIPT) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionScriptNode))
            (begin
            (set! _nodeList (JR.send _actionScriptNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _actionConditionNode (JR.send _nodeList jm_item_1 _index))
                (when (eq? (JR.send _actionConditionNode jm_getNodeType_0) (Node.jstatic_ELEMENT_NODE))
                    (begin
                    (JR.send this jm_addCondition_1 (ProfileActionScriptConditionFactory.jm_getInstance_1 _actionConditionNode)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (raise (JR.newException "Exception" "Profile Action Script Node Null")))))))
(define (GenericProfileActionScript.jnew_2 _genericProfileActionJPanel _node)
  (define this (new GenericProfileActionScript% [jclass "GenericProfileActionScript"]))
  (GenericProfileActionScript.jinit_2 this _genericProfileActionJPanel _node)
  this)

(define (GenericProfileActionScript.jinit_1 this _genericProfileActionJPanel)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionJPanel this _genericProfileActionJPanel)
        (JR.send this jm_setProfileActionConditionInterfaceVector_1 (BasicArrayListD.jnew_0)))))
(define (GenericProfileActionScript.jnew_1 _genericProfileActionJPanel)
  (define this (new GenericProfileActionScript% [jclass "GenericProfileActionScript"]))
  (GenericProfileActionScript.jinit_1 this _genericProfileActionJPanel)
  this)



