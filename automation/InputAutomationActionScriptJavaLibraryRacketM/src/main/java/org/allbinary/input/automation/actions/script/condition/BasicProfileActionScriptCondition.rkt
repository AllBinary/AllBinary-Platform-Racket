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
  "../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItem.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "./ProfileActionScriptConditionInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/actions/script/JTreeInterfaceFactory.rkt" (JTreeInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface.rkt" (ProfileActionScriptNodeInterface.jclassValue)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/input/GenericProfileActionScriptInputData.rkt" (GenericProfileActionScriptInputData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInput.rkt" (KeyboardActionScriptInput.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInput.rkt" (MouseActionScriptInput.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputFactory.rkt" (ProfileActionScriptInputFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/actions/script/condition/processors/output/GenericProfileActionScriptOutputData.rkt" (GenericProfileActionScriptOutputData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutput.rkt" (ImageActionScriptOutput.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/actions/script/condition/processors/output/ProfileActionScriptOutputFactory.rkt" (ProfileActionScriptOutputFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/w3c/dom/Node.rkt" (Node.jstatic_ELEMENT_NODE)])
(lazy-require ["./GenericProfileActionScriptConditionData.rkt" (GenericProfileActionScriptConditionData.jstatic_NAME)])
(lazy-require ["./ProfileActionScriptConditionFactory.rkt" (ProfileActionScriptConditionFactory.jm_getInstance_1)])
(lazy-require ["./TimeIntervalActionScriptCondition.rkt" (TimeIntervalActionScriptCondition.jnew_0)])
(lazy-require ["./AlwaysActionScriptCondition.rkt" (AlwaysActionScriptCondition.jnew_0)])
(lazy-require ["./ColorAtActionScriptCondition.rkt" (ColorAtActionScriptCondition.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItem.rkt"))
(provide (all-from-out "./ProfileActionScriptConditionInterface.rkt"))

(define BasicProfileActionScriptCondition%
  (class ProfileActionScriptItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition")
    (field [f_profileActionProcessorInterfaceVector JR.null])
    (field [f_profileActionConditionInterfaceVector JR.null])
    (define/public (jm_addProcessorNodes_1 _node)
    (let ([_nodeList JR.null][_processorActionItemNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _processorActionItemNode (JR.send _nodeList jm_item_1 _index))
            (if (eq? (JR.send (JR.send _processorActionItemNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileActionScriptInputData.jstatic_NAME)) 0)
                (begin
                (JR.send this jm_addProcessor_1 (ProfileActionScriptInputFactory.jm_getInstance_1 _processorActionItemNode)))
                (when (eq? (JR.send (JR.send _processorActionItemNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileActionScriptOutputData.jstatic_NAME)) 0)
                (begin
                (JR.send this jm_addProcessor_1 (ProfileActionScriptOutputFactory.jm_getInstance_1 _processorActionItemNode))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setProfileActionProcessorInterfaceVector_1 (BasicArrayListD.jnew_0))
        (JR.send this jm_setProfileActionConditionInterfaceVector_1 (BasicArrayListD.jnew_0))
        (JR.send (JR.send this jm_getJPopupMenu_0) jm_add_1 (JR.send this jm_getConditionJPopupMenu_0))
        (JR.send (JR.send this jm_getJPopupMenu_0) jm_add_1 (JR.send this jm_getInputJPopupMenu_0))
        (JR.send (JR.send this jm_getJPopupMenu_0) jm_add_1 (JR.send this jm_getOutputJPopupMenu_0)))))
    (define/public (jm_getConditionJPopupMenu_0)
    (let ([_jMenu JR.null][_jMenuItemColorAt JR.null][_jMenuItemAlways JR.null][_jMenuItemTimeInterval JR.null])
      (let/ec jreturn
        (set! _jMenu (JMenu.jnew_1 (ProfileActionScriptItem.jstatic_NEW_CONDITION)))
        (set! _jMenuItemColorAt (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_COLOR_AT)))
        (set! _jMenuItemAlways (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_ALWAYS)))
        (set! _jMenuItemTimeInterval (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL)))
        (JR.send _jMenuItemColorAt jm_addActionListener_1 this)
        (JR.send _jMenuItemAlways jm_addActionListener_1 this)
        (JR.send _jMenuItemTimeInterval jm_addActionListener_1 this)
        (JR.send _jMenu jm_add_1 _jMenuItemColorAt)
        (JR.send _jMenu jm_add_1 _jMenuItemAlways)
        (JR.send _jMenu jm_add_1 _jMenuItemTimeInterval)
        (jreturn _jMenu))))
    (define/public (jm_getInputJPopupMenu_0)
    (let ([_jMenu JR.null][_jMenuItemKey JR.null][_jMenuItemMouse JR.null][_jMenuItemJoystick JR.null])
      (let/ec jreturn
        (set! _jMenu (JMenu.jnew_1 (ProfileActionScriptItem.jstatic_NEW_INPUT)))
        (set! _jMenuItemKey (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_KEY_INPUT)))
        (set! _jMenuItemMouse (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT)))
        (set! _jMenuItemJoystick (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT)))
        (JR.send _jMenuItemKey jm_addActionListener_1 this)
        (JR.send _jMenuItemMouse jm_addActionListener_1 this)
        (JR.send _jMenuItemJoystick jm_addActionListener_1 this)
        (JR.send _jMenu jm_add_1 _jMenuItemKey)
        (JR.send _jMenu jm_add_1 _jMenuItemMouse)
        (JR.send _jMenu jm_add_1 _jMenuItemJoystick)
        (jreturn _jMenu))))
    (define/public (jm_getOutputJPopupMenu_0)
    (let ([_jMenu JR.null][_jMenuItemImage JR.null])
      (let/ec jreturn
        (set! _jMenu (JMenu.jnew_1 (ProfileActionScriptItem.jstatic_NEW_OUTPUT)))
        (set! _jMenuItemImage (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT)))
        (JR.send _jMenuItemImage jm_addActionListener_1 this)
        (JR.send _jMenu jm_add_1 _jMenuItemImage)
        (jreturn _jMenu))))
    (define/public (jm_addProcessor_1 _profileActionProcessorInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "addInput")
        (JR.send (JR.send this jm_getProfileActionProcessorInterfaceVector_0) jm_add_1 _profileActionProcessorInterface)
        (JR.send this jm_add_1 _profileActionProcessorInterface))))
    (define/public (jm_removeProcessor_1 _profileActionProcessorInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "removeInput")
        (JR.send (JR.send this jm_getProfileActionProcessorInterfaceVector_0) jm_remove_1 _profileActionProcessorInterface)
        (JR.send this jm_remove_1 _profileActionProcessorInterface))))
    (define/public (jm_removeCondition_1 _profileActionScriptNodeInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "removeCondition")
        (JR.send (JR.send this jm_getProfileActionConditionInterfaceVector_0) jm_remove_1 _profileActionScriptNodeInterface)
        (JR.send this jm_remove_1 _profileActionScriptNodeInterface))))
    (define/public (jm_addCondition_1 _profileActionScriptNodeInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "addCondition")
        (JR.send (JR.send this jm_getProfileActionConditionInterfaceVector_0) jm_add_1 _profileActionScriptNodeInterface)
        (JR.send this jm_add_1 _profileActionScriptNodeInterface))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_profileActionConditionInterfaceVector JR.null][_size JR.null][_profileActionConditionInterface JR.null][_index JR.null][_profileActionProcessorInterfaceVector JR.null][_size2 JR.null][_profileActionProcessorInterface JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionScriptConditionData.jstatic_NAME)))
        (set! _profileActionConditionInterfaceVector (JR.send this jm_getProfileActionConditionInterfaceVector_0))
        (set! _size (JR.send _profileActionConditionInterfaceVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _profileActionConditionInterface (JR.send _profileActionConditionInterfaceVector jm_get_1 _index))
            (JR.send _node jm_appendChild_1 (JR.send _profileActionConditionInterface jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _profileActionProcessorInterfaceVector (JR.send this jm_getProfileActionProcessorInterfaceVector_0))
        (set! _size2 (JR.send _profileActionProcessorInterfaceVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _profileActionProcessorInterface (JR.send _profileActionProcessorInterfaceVector jm_get_1 _index))
            (JR.send _node jm_appendChild_1 (JR.send _profileActionProcessorInterface jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_getProfileActionConditionInterfaceVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_profileActionConditionInterfaceVector this)))))
    (define/public (jm_setProfileActionConditionInterfaceVector_1 _profileActionConditionInterfaceVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_profileActionConditionInterfaceVector this _profileActionConditionInterfaceVector))))
    (define/override (jm_actionPerformed_1 _actionEvent)
    (let ([_profileActionScriptNodeInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Error" this "actionPerformed" _e)))])
            (super jm_actionPerformed_1 _actionEvent)
            (if (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_DELETE)) 0)
                (begin
                (when (is-a? (JR.send this jm_getParent_0) (ProfileActionScriptNodeInterface.jclassValue))
                    (begin
                    (set! _profileActionScriptNodeInterface (JR.send this jm_getParent_0))
                    (JR.send _profileActionScriptNodeInterface jm_removeCondition_1 this)
                    (JR.send (JR.send (JTreeInterfaceFactory.jm_getInstance_0) jm_getJTreeInterface_0) jm_updateJTree_0))))
                (if (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_NEW_COLOR_AT)) 0)
                (begin
                (JR.send this jm_addCondition_1 (ColorAtActionScriptCondition.jnew_0))
                (JR.send this jm_updateTree_0))
                (if (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_NEW_ALWAYS)) 0)
                (begin
                (JR.send this jm_addCondition_1 (AlwaysActionScriptCondition.jnew_0))
                (JR.send this jm_updateTree_0))
                (if (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL)) 0)
                (begin
                (JR.send this jm_addCondition_1 (TimeIntervalActionScriptCondition.jnew_0))
                (JR.send this jm_updateTree_0))
                (if (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_NEW_KEY_INPUT)) 0)
                (begin
                (JR.send this jm_addProcessor_1 (KeyboardActionScriptInput.jnew_0))
                (JR.send this jm_updateTree_0))
                (if (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT)) 0)
                (begin
                (JR.send this jm_addProcessor_1 (MouseActionScriptInput.jnew_0))
                (JR.send this jm_updateTree_0))
                (when (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT)) 0)
                (begin
                (JR.send this jm_addProcessor_1 (ImageActionScriptOutput.jnew_0))
                (JR.send this jm_updateTree_0)))))))))))))
    (define/public (jm_getProfileActionProcessorInterfaceVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_profileActionProcessorInterfaceVector this)))))
    (define/public (jm_setProfileActionProcessorInterfaceVector_1 _profileActionProcessorInterfaceVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_profileActionProcessorInterfaceVector this _profileActionProcessorInterfaceVector))))
    (define/public (jm_updateTree_0)
    (let ([_treePath JR.null])
      (let/ec jreturn
        (JR.send (JR.send (JTreeInterfaceFactory.jm_getInstance_0) jm_getJTreeInterface_0) jm_updateJTree_0)
        (set! _treePath (TreePath.jnew_1 this))
        (JR.send (JR.send (JR.send (JTreeInterfaceFactory.jm_getInstance_0) jm_getJTreeInterface_0) jm_getActionScriptJTree_0) jm_expandPath_1 _treePath))))
    (define/public (jm_shouldProcess_1 _frame)
    (let ([_profileActionConditionInterfaceVector JR.null][_size JR.null][_profileActionScriptConditionInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _profileActionConditionInterfaceVector (JR.send this jm_getProfileActionConditionInterfaceVector_0))
        (set! _size (JR.send _profileActionConditionInterfaceVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _profileActionScriptConditionInterface (JR.send _profileActionConditionInterfaceVector jm_get_1 _index))
            (when (not (JR.send _profileActionScriptConditionInterface jm_shouldProcess_1 _frame))
                (begin
                (jreturn #f))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #t))))
    (define/override (jm_process_1 _frame)
    (let ([_profileActionProcessorInterfaceVector JR.null][_size JR.null][_profileActionScriptProcessorInterface JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Start - Processing ") jm_appendint_1 (JR.send (JR.send this jm_getProfileActionProcessorInterfaceVector_0) jm_size_0)) jm_append_1 " inputs") jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (set! _profileActionProcessorInterfaceVector (JR.send this jm_getProfileActionProcessorInterfaceVector_0))
        (set! _size (JR.send _profileActionProcessorInterfaceVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _profileActionScriptProcessorInterface (JR.send _profileActionProcessorInterfaceVector jm_get_1 _index))
            (JR.send _profileActionScriptProcessorInterface jm_process_1 _frame))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (BasicProfileActionScriptCondition.jclassValue) BasicProfileActionScriptCondition%)
(JR.registerType "BasicProfileActionScriptCondition" BasicProfileActionScriptCondition%)

(JR.registerClass! BasicProfileActionScriptCondition% ProfileActionScriptItem% #f)

(define (BasicProfileActionScriptCondition.jinit_2 this _label _node)
  (ProfileActionScriptItem.jinit_2 this _label _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_nodeList JR.null][_actionItemNode JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0)
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _actionItemNode (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send _actionItemNode jm_getNodeType_0) (Node.jstatic_ELEMENT_NODE))
                (begin
                (if (eq? (JR.send (JR.send _actionItemNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileActionScriptConditionData.jstatic_NAME)) 0)
                    (begin
                    (JR.send this jm_addCondition_1 (ProfileActionScriptConditionFactory.jm_getInstance_1 _actionItemNode)))
                    (if (eq? (JR.send (JR.send _actionItemNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileActionScriptInputData.jstatic_NAME)) 0)
                    (begin
                    (JR.send this jm_addProcessor_1 (ProfileActionScriptInputFactory.jm_getInstance_1 _actionItemNode)))
                    (when (eq? (JR.send (JR.send _actionItemNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileActionScriptOutputData.jstatic_NAME)) 0)
                    (begin
                    (JR.send this jm_addProcessor_1 (ProfileActionScriptOutputFactory.jm_getInstance_1 _actionItemNode)))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (BasicProfileActionScriptCondition.jnew_2 _label _node)
  (JR.clinitChain ProfileActionScriptItem%)
  (define this (new BasicProfileActionScriptCondition% [jclass "BasicProfileActionScriptCondition"]))
  (BasicProfileActionScriptCondition.jinit_2 this _label _node)
  this)

(define (BasicProfileActionScriptCondition.jinit_1 this _label)
  (ProfileActionScriptItem.jinit_1 this _label)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0))))
(define (BasicProfileActionScriptCondition.jnew_1 _label)
  (JR.clinitChain ProfileActionScriptItem%)
  (define this (new BasicProfileActionScriptCondition% [jclass "BasicProfileActionScriptCondition"]))
  (BasicProfileActionScriptCondition.jinit_1 this _label)
  this)



