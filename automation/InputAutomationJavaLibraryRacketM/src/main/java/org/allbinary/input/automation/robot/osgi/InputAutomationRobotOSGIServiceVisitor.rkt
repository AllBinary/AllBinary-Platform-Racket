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
;; package org.allbinary.input.automation.robot.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/osgi/OSGIServiceVisitorInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/osgi/OSGIServiceVisitorInterface.rkt"))

(define InputAutomationRobotOSGIServiceVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.osgi.InputAutomationRobotOSGIServiceVisitor")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_visit_1 jp1)
      (cond
        [(and #t)
         ((lambda (_anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_visit_1 _anyType))))) jp1)]
        [else
         ((lambda (_osgiServiceInterface)
    (let ([_inputAutomationRobotServiceInterface JR.null][_inputRobotInterfaceArray JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "visit" _e)
            (jreturn #f)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "visit")
            (set! _inputAutomationRobotServiceInterface _osgiServiceInterface)
            (set! _inputRobotInterfaceArray (JR.send _inputAutomationRobotServiceInterface jm_getInputRobotInterfaceArray_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _inputRobotInterfaceArray))
                    (let/ec jcontinue
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Adding: " (JR.send (vector-ref _inputRobotInterfaceArray _index) jm_getName_0)) this "visit")
                (JR.send (InputRobotFactory.jm_getInstance_0) jm_add_1 (vector-ref _inputRobotInterfaceArray _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #t))))) jp1)]))))
(define (InputAutomationRobotOSGIServiceVisitor.jclassValue) InputAutomationRobotOSGIServiceVisitor%)
(JR.registerType "InputAutomationRobotOSGIServiceVisitor" InputAutomationRobotOSGIServiceVisitor%)

(define (InputAutomationRobotOSGIServiceVisitor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationRobotOSGIServiceVisitor.jnew_0)
  (define this (new InputAutomationRobotOSGIServiceVisitor% [jclass "InputAutomationRobotOSGIServiceVisitor"]))
  (InputAutomationRobotOSGIServiceVisitor.jinit_0 this)
  this)



