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
;; package org.allbinary.game.ag.ai

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/visitor/Visitor.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_UP)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define ThrustAIVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.ThrustAIVisitor")
    (field [f_logUtil JR.null])
    (field [f_TRUE JR.null])
    (define/override (jm_visit_1 _anyType)
    (let ([_basicAI JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_VISIT _commonStrings) _e)))])
            (set! _basicAI _anyType)
            (JR.send _basicAI jm_processKeyAI_1 (Canvas.jstatic_UP)))
        (jreturn (JR.get-field f_TRUE this)))))))
(define (ThrustAIVisitor.jclassValue) ThrustAIVisitor%)
(JR.registerType "ThrustAIVisitor" ThrustAIVisitor%)

(JR.registerClass! ThrustAIVisitor% Visitor% #f)

(define (ThrustAIVisitor.jinit_0 this)
  (Visitor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_TRUE this (JR.get-field f_TRUE (BooleanFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (ThrustAIVisitor.jnew_0)
  (JR.clinitChain Visitor%)
  (define this (new ThrustAIVisitor% [jclass "ThrustAIVisitor"]))
  (ThrustAIVisitor.jinit_0 this)
  this)



