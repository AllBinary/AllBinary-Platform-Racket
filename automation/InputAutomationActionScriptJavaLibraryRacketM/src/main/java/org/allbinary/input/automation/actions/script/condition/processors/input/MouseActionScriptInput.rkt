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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/awt/Point.rkt"
  "../../../../../../../../../java/awt/event/InputEvent.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../../java/lang/Long.rkt"
  "./BasicProfileActionScriptInput.rkt"
  "./MouseActionScriptInputInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./MouseActionScriptInputJPanel.rkt" (MouseActionScriptInputJPanel.jnew_1)])
(lazy-require ["./MouseActionScriptInputData.rkt" (MouseActionScriptInputData.jstatic_BUTTONS MouseActionScriptInputData.jstatic_NAME MouseActionScriptInputData.jstatic_MOVE_X MouseActionScriptInputData.jstatic_MOVE_Y MouseActionScriptInputData.jstatic_MOVE)])
(lazy-require ["./MouseInputAutomationProcessor.rkt" (MouseInputAutomationProcessor.jm_process_1)])
(provide (all-defined-out))
(provide (all-from-out "./BasicProfileActionScriptInput.rkt"))
(provide (all-from-out "./MouseActionScriptInputInterface.rkt"))

(define MouseActionScriptInput%
  (class BasicProfileActionScriptInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput")
    (field [f_point JR.null])
    (field [f_buttons 0])
    (field [f_mouseActionScriptInputJPanel JR.null])
    (define/public (jm_setPoint_1 _point)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_point this _point))))
    (define/public (jm_getPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_point this)))))
    (define/public (jm_getButtonClicks_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_buttons this)))))
    (define/public (jm_setButtonClicks_1 _buttons)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_buttons this _buttons))))
    (define/override (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_mouseActionScriptInputJPanel this) jm_getMouseActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (MouseActionScriptInputData.jstatic_BUTTONS) (JR.str (JR.send this jm_getButtonClicks_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_mouseNode JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (set! _mouseNode (ModDomHelper.jm_createNodeWithValueNodes_3 _document (MouseActionScriptInputData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (JR.send _node jm_appendChild_1 _mouseNode)
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (MouseActionScriptInputData.jstatic_MOVE_X) (JR.str (JR.get-field f_x (JR.send this jm_getPoint_0))))
        (JR.send _hashMap jm_put_2 (MouseActionScriptInputData.jstatic_MOVE_Y) (JR.str (JR.get-field f_y (JR.send this jm_getPoint_0))))
        (JR.send _mouseNode jm_appendChild_1 (ModDomHelper.jm_createNodeWithValueNodes_3 _document (MouseActionScriptInputData.jstatic_MOVE) _hashMap))
        (jreturn _node))))
    (define/override (jm_process_1 _frame)
    (let ()
      (let/ec jreturn
        (MouseInputAutomationProcessor.jm_process_1 this))))
    (define/public (jm_log_0)
    (let ([_buttonStringBuffer JR.null][_booleanFactory JR.null])
      (let/ec jreturn
        (set! _buttonStringBuffer (StringMaker.jnew_0))
        (JR.send _buttonStringBuffer jm_append_1 "1: ")
        (set! _booleanFactory (BooleanFactory.jm_getInstance_0))
        (if (not (eq? (bitwise-and (JR.send this jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON1_MASK)) 0))
            (begin
            (JR.send _buttonStringBuffer jm_append_1 (JR.get-field f_TRUE_STRING _booleanFactory)))
            (begin
            (JR.send _buttonStringBuffer jm_append_1 (JR.get-field f_FALSE_STRING _booleanFactory))))
        (JR.send _buttonStringBuffer jm_append_1 " 2: ")
        (if (not (eq? (bitwise-and (JR.send this jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON2_MASK)) 0))
            (begin
            (JR.send _buttonStringBuffer jm_append_1 (JR.get-field f_TRUE_STRING _booleanFactory)))
            (begin
            (JR.send _buttonStringBuffer jm_append_1 (JR.get-field f_FALSE_STRING _booleanFactory))))
        (JR.send _buttonStringBuffer jm_append_1 " 3: ")
        (if (not (eq? (bitwise-and (JR.send this jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON3_MASK)) 0))
            (begin
            (JR.send _buttonStringBuffer jm_append_1 (JR.get-field f_TRUE_STRING _booleanFactory)))
            (begin
            (JR.send _buttonStringBuffer jm_append_1 (JR.get-field f_FALSE_STRING _booleanFactory))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Input Type: " (JR.send (JR.send this jm_getInputRobotInterface_0) jm_getName_0)) " Point: ") (JR.str (JR.send this jm_getPoint_0))) " Buttons Clicked: ") (JR.send _buttonStringBuffer jm_toString_0)) this "log"))))))
(define (MouseActionScriptInput.jclassValue) MouseActionScriptInput%)
(JR.registerType "MouseActionScriptInput" MouseActionScriptInput%)

(JR.registerClass! MouseActionScriptInput% BasicProfileActionScriptInput% #f)

(define MouseActionScriptInput.jcell_NAME 'jnone)
(define (MouseActionScriptInput.jstatic_NAME)
  (when (eq? MouseActionScriptInput.jcell_NAME 'jnone) (set! MouseActionScriptInput.jcell_NAME "Mouse"))
  MouseActionScriptInput.jcell_NAME)
(define (MouseActionScriptInput.jsetstatic_NAME value)
  (JR.clinitChain BasicProfileActionScriptInput%) (set! MouseActionScriptInput.jcell_NAME value))

(define (MouseActionScriptInput.jinit_1 this _node)
  (BasicProfileActionScriptInput.jinit_2 this (MouseActionScriptInput.jstatic_NAME) _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_actionNode JR.null][_nodeList JR.null][_childNode JR.null][_mouseXNode JR.null][_mouseXString JR.null][_mouseXInteger JR.null][_mouseYNode JR.null][_mouseYString JR.null][_mouseYInteger JR.null][_newPoint JR.null][_buttons JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_point this (Point.jnew_0))
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (MouseActionScriptInputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNode))
            (begin
            (set! _nodeList (JR.send _actionNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _childNode (JR.send _nodeList jm_item_1 _index))
                (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (MouseActionScriptInputData.jstatic_BUTTONS)) 0)
                    (begin
                    (set! _buttons (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setButtonClicks_1 (JR.valueCall (Integer.jm_valueOf_1 _buttons) 'jm_intValue_0)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (MouseActionScriptInputData.jstatic_MOVE)) 0)
                    (begin
                    (set! _mouseXNode (DomSearchHelper.jm_getNode_2 (MouseActionScriptInputData.jstatic_MOVE_X) (JR.send _childNode jm_getChildNodes_0)))
                    (set! _mouseXString (DomNodeHelper.jm_getTextNodeValue_1 _mouseXNode))
                    (set! _mouseXInteger (Integer.jm_valueOf_1 _mouseXString))
                    (set! _mouseYNode (DomSearchHelper.jm_getNode_2 (MouseActionScriptInputData.jstatic_MOVE_Y) (JR.send _childNode jm_getChildNodes_0)))
                    (set! _mouseYString (DomNodeHelper.jm_getTextNodeValue_1 _mouseYNode))
                    (set! _mouseYInteger (Integer.jm_valueOf_1 _mouseYString))
                    (set! _newPoint (Point.jnew_2 (JR.i32 (JR.toIntegral _mouseXInteger)) (JR.i32 (JR.toIntegral _mouseYInteger))))
                    (JR.send this jm_setPoint_1 _newPoint))
                    (begin
                    (raise (JR.newException "Exception" "Action Script Input Unknown Node"))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (raise (JR.newException "Exception" "Action Script Input Node Null"))))
        (JR.send this jm_setAllowsChildren_1 #f)
        (JR.set-field! f_mouseActionScriptInputJPanel this (MouseActionScriptInputJPanel.jnew_1 this)))))
(define (MouseActionScriptInput.jnew_1 _node)
  (JR.clinitChain BasicProfileActionScriptInput%)
  (define this (new MouseActionScriptInput% [jclass "MouseActionScriptInput"]))
  (MouseActionScriptInput.jinit_1 this _node)
  this)

(define (MouseActionScriptInput.jinit_0 this)
  (BasicProfileActionScriptInput.jinit_1 this (MouseActionScriptInput.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_point this (Point.jnew_0))
        (JR.send this jm_setAllowsChildren_1 #f)
        (JR.set-field! f_mouseActionScriptInputJPanel this (MouseActionScriptInputJPanel.jnew_1 this)))))
(define (MouseActionScriptInput.jnew_0)
  (JR.clinitChain BasicProfileActionScriptInput%)
  (define this (new MouseActionScriptInput% [jclass "MouseActionScriptInput"]))
  (MouseActionScriptInput.jinit_0 this)
  this)



