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
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../java/util/Iterator.rkt"
  "../../../../../../../../../java/util/Set.rkt"
  "../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/BasicProfileActionScriptProcessor.rkt"
  "../../../../../../../../../java/lang/Integer.rkt"
  "./ProfileActionScriptInputInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2 DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./GenericProfileActionScriptInputData.rkt" (GenericProfileActionScriptInputData.jstatic_TYPE GenericProfileActionScriptInputData.jstatic_DELAY GenericProfileActionScriptInputData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/BasicProfileActionScriptProcessor.rkt"))
(provide (all-from-out "./ProfileActionScriptInputInterface.rkt"))

(define BasicProfileActionScriptInput%
  (class BasicProfileActionScriptProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput")
    (field [f_inputRobotInterface JR.null])
    (field [f_time 0])
    (define/public (jm_getTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_time this)))))
    (define/public (jm_setTime_1 _time)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_time this _time))))
    (define/public (jm_BasicProfileActionScriptInput_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (GenericProfileActionScriptInputData.jstatic_TYPE) (JR.send (JR.send this jm_getInputRobotInterface_0) jm_getName_0))
        (JR.send _hashMap jm_put_2 (GenericProfileActionScriptInputData.jstatic_DELAY) (JR.str (JR.send this jm_getTime_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNodeWithValueNodes_3 _document (GenericProfileActionScriptInputData.jstatic_NAME) (JR.send this jm_BasicProfileActionScriptInput_toHashMap_0)))
        (jreturn _node))))
    (define/public (jm_setInputRobotInterface_1 _inputRobotInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputRobotInterface this _inputRobotInterface))))
    (define/public (jm_getInputRobotInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputRobotInterface this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 " Input Type: ")
        (if (not (JR.null? (JR.send this jm_getInputRobotInterface_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getInputRobotInterface_0) jm_getName_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
        (JR.send _stringBuffer jm_append_1 " Time: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send this jm_getTime_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BasicProfileActionScriptInput.jclassValue) BasicProfileActionScriptInput%)
(JR.registerType "BasicProfileActionScriptInput" BasicProfileActionScriptInput%)

(JR.registerClass! BasicProfileActionScriptInput% BasicProfileActionScriptProcessor% #f)

(define (BasicProfileActionScriptInput.jinit_2 this _label _node)
  (BasicProfileActionScriptProcessor.jinit_2 this _label _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_actionNode JR.null][_inputTypeString JR.null][_timeNode JR.null][_delayString JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (JR.get-field f_commonStrings this)) _label) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionScriptInputData.jstatic_TYPE) (JR.send _node jm_getChildNodes_0)))
        (set! _inputTypeString (DomNodeHelper.jm_getTextNodeValue_1 _actionNode))
        (set! _timeNode (DomSearchHelper.jm_getNodeNoThrow_2 (GenericProfileActionScriptInputData.jstatic_DELAY) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _timeNode))
            (begin
            (set! _delayString (DomNodeHelper.jm_getTextNodeValue_1 _timeNode))
            (JR.send this jm_setTime_1 (JR.valueCall (Integer.jm_valueOf_1 _delayString) 'jm_intValue_0)))
            (begin
            (JR.send this jm_setTime_1 0)))
        (JR.send this jm_setInputRobotInterface_1 (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_1 _inputTypeString)))))
(define (BasicProfileActionScriptInput.jnew_2 _label _node)
  (JR.clinitChain BasicProfileActionScriptProcessor%)
  (define this (new BasicProfileActionScriptInput% [jclass "BasicProfileActionScriptInput"]))
  (BasicProfileActionScriptInput.jinit_2 this _label _node)
  this)

(define (BasicProfileActionScriptInput.jinit_1 this _label)
  (BasicProfileActionScriptProcessor.jinit_1 this _label)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_inputRobotFactory JR.null][_hashtable JR.null][_set JR.null][_iterator JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (JR.get-field f_commonStrings this)) _label) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _inputRobotFactory (InputRobotFactory.jm_getInstance_0))
        (set! _hashtable (JR.send _inputRobotFactory jm_get_0))
        (set! _set (JR.send _hashtable jm_keySet_0))
        (set! _iterator (JR.send _set jm_iterator_0))
        (JR.send this jm_setInputRobotInterface_1 (JR.send _inputRobotFactory jm_get_1 (JR.send _iterator jm_next_0)))
        (JR.send this jm_setTime_1 0))))
(define (BasicProfileActionScriptInput.jnew_1 _label)
  (JR.clinitChain BasicProfileActionScriptProcessor%)
  (define this (new BasicProfileActionScriptInput% [jclass "BasicProfileActionScriptInput"]))
  (BasicProfileActionScriptInput.jinit_1 this _label)
  this)



