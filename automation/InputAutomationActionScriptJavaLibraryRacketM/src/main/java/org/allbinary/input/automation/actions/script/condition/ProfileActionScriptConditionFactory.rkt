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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["./ColorAtActionScriptConditionData.rkt" (ColorAtActionScriptConditionData.jstatic_NAME)])
(lazy-require ["./TimeIntervalActionScriptConditionData.rkt" (TimeIntervalActionScriptConditionData.jstatic_NAME)])
(lazy-require ["./AlwaysActionScriptConditionData.rkt" (AlwaysActionScriptConditionData.jstatic_NAME)])
(lazy-require ["./AlwaysActionScriptCondition.rkt" (AlwaysActionScriptCondition.jnew_1)])
(lazy-require ["./TimeIntervalActionScriptCondition.rkt" (TimeIntervalActionScriptCondition.jnew_1)])
(lazy-require ["./ColorAtActionScriptCondition.rkt" (ColorAtActionScriptCondition.jnew_1)])
(provide (all-defined-out))

(define ProfileActionScriptConditionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory")))
(define (ProfileActionScriptConditionFactory.jclassValue) ProfileActionScriptConditionFactory%)
(JR.registerType "ProfileActionScriptConditionFactory" ProfileActionScriptConditionFactory%)

(define (ProfileActionScriptConditionFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ProfileActionScriptConditionFactory.jnew_0)
  (define this (new ProfileActionScriptConditionFactory% [jclass "ProfileActionScriptConditionFactory"]))
  (ProfileActionScriptConditionFactory.jinit_0 this)
  this)

(define (ProfileActionScriptConditionFactory.jm_getInstance_1 _node)
    (let ([_profileActionScriptConditionInterface JR.null])
      (let/ec jreturn
        (set! _profileActionScriptConditionInterface JR.null)
        (if (not (JR.null? (DomSearchHelper.jm_getNodeNoThrow_2 (ColorAtActionScriptConditionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))
            (begin
            (set! _profileActionScriptConditionInterface (ColorAtActionScriptCondition.jnew_1 _node)))
            (if (not (JR.null? (DomSearchHelper.jm_getNodeNoThrow_2 (TimeIntervalActionScriptConditionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))
            (begin
            (set! _profileActionScriptConditionInterface (TimeIntervalActionScriptCondition.jnew_1 _node)))
            (when (not (JR.null? (DomSearchHelper.jm_getNodeNoThrow_2 (AlwaysActionScriptConditionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))
            (begin
            (set! _profileActionScriptConditionInterface (AlwaysActionScriptCondition.jnew_1 _node))))))
        (jreturn _profileActionScriptConditionInterface))))



