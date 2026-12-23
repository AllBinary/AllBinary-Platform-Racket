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
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "./BasicProfileActionScriptCondition.rkt"
  "./TimeIntervalActionScriptConditionInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./TimeIntervalActionScriptConditionJPanel.rkt" (TimeIntervalActionScriptConditionJPanel.jnew_1)])
(lazy-require ["./TimeIntervalActionScriptConditionData.rkt" (TimeIntervalActionScriptConditionData.jstatic_TIME TimeIntervalActionScriptConditionData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./BasicProfileActionScriptCondition.rkt"))
(provide (all-from-out "./TimeIntervalActionScriptConditionInterface.rkt"))

(define TimeIntervalActionScriptCondition%
  (class BasicProfileActionScriptCondition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition")
    (field [f_timeIntervalActionScriptConditionJPanel JR.null])
    (field [f_timeHelper JR.null])
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeIntervalActionScriptConditionJPanel this (TimeIntervalActionScriptConditionJPanel.jnew_1 this)))))
    (define/override (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_timeIntervalActionScriptConditionJPanel this) jm_getTimeIntervalActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (TimeIntervalActionScriptConditionData.jstatic_TIME) (JR.str (JR.get-field f_delay (JR.get-field f_timeHelper this))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNodeWithValueNodes_3 _document (TimeIntervalActionScriptConditionData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (jreturn _node))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Time Interval: " (JR.str (JR.get-field f_delay (JR.get-field f_timeHelper this)))) this "log"))))
    (define/public (jm_getTimeDelayHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeHelper this)))))
    (define/public (jm_setTimeDelayHelper_1 _timeHelper)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeHelper this _timeHelper))))
    (define/override (jm_shouldProcess_1 _frame)
    (let ([_timeHelper JR.null])
      (let/ec jreturn
        (set! _timeHelper (JR.send this jm_getTimeDelayHelper_0))
        (when (JR.send _timeHelper jm_isTimeTNT_0)
            (begin
            (JR.send _timeHelper jm_setStartTimeTNT_0)
            (jreturn (super jm_shouldProcess_1 _frame))))
        (jreturn #f))))))
(define (TimeIntervalActionScriptCondition.jclassValue) TimeIntervalActionScriptCondition%)
(JR.registerType "TimeIntervalActionScriptCondition" TimeIntervalActionScriptCondition%)

(JR.registerClass! TimeIntervalActionScriptCondition% BasicProfileActionScriptCondition% #f)

(define TimeIntervalActionScriptCondition.jcell_NAME 'jnone)
(define (TimeIntervalActionScriptCondition.jstatic_NAME)
  (when (eq? TimeIntervalActionScriptCondition.jcell_NAME 'jnone) (set! TimeIntervalActionScriptCondition.jcell_NAME "Time Interval"))
  TimeIntervalActionScriptCondition.jcell_NAME)
(define (TimeIntervalActionScriptCondition.jsetstatic_NAME value)
  (JR.clinitChain BasicProfileActionScriptCondition%) (set! TimeIntervalActionScriptCondition.jcell_NAME value))

(define (TimeIntervalActionScriptCondition.jinit_1 this _node)
  (BasicProfileActionScriptCondition.jinit_2 this (TimeIntervalActionScriptCondition.jstatic_NAME) _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_actionNode JR.null][_nodeList JR.null][_childNode JR.null][_interval JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (TimeIntervalActionScriptConditionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNode))
            (begin
            (set! _nodeList (JR.send _actionNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _childNode (JR.send _nodeList jm_item_1 _index))
                (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (TimeIntervalActionScriptConditionData.jstatic_TIME)) 0)
                    (begin
                    (set! _interval (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setTimeDelayHelper_1 (TimeDelayHelper.jnew_1 (Integer.jm_valueOf_1 _interval))))
                    (begin
                    (raise (JR.newException "Exception" "Time Interval Action Script Condition Unknown Node")))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (raise (JR.newException "Exception" "Time Interval Action Script Condition Node Null"))))
        (JR.send this jm_init_0))))
(define (TimeIntervalActionScriptCondition.jnew_1 _node)
  (JR.clinitChain BasicProfileActionScriptCondition%)
  (define this (new TimeIntervalActionScriptCondition% [jclass "TimeIntervalActionScriptCondition"]))
  (TimeIntervalActionScriptCondition.jinit_1 this _node)
  this)

(define (TimeIntervalActionScriptCondition.jinit_0 this)
  (BasicProfileActionScriptCondition.jinit_1 this (TimeIntervalActionScriptCondition.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTimeDelayHelper_1 (TimeDelayHelper.jnew_1 0))
        (JR.send this jm_init_0))))
(define (TimeIntervalActionScriptCondition.jnew_0)
  (JR.clinitChain BasicProfileActionScriptCondition%)
  (define this (new TimeIntervalActionScriptCondition% [jclass "TimeIntervalActionScriptCondition"]))
  (TimeIntervalActionScriptCondition.jinit_0 this)
  this)



