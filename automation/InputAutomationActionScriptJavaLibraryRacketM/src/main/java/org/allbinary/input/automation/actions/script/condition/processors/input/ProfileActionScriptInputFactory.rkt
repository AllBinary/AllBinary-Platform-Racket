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
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["./KeyboardActionScriptInputData.rkt" (KeyboardActionScriptInputData.jstatic_NAME)])
(lazy-require ["./MouseActionScriptInputData.rkt" (MouseActionScriptInputData.jstatic_NAME)])
(lazy-require ["./MouseActionScriptInput.rkt" (MouseActionScriptInput.jnew_1)])
(lazy-require ["./KeyboardActionScriptInput.rkt" (KeyboardActionScriptInput.jnew_1)])
(provide (all-defined-out))

(define ProfileActionScriptInputFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory")))
(define (ProfileActionScriptInputFactory.jclassValue) ProfileActionScriptInputFactory%)
(JR.registerType "ProfileActionScriptInputFactory" ProfileActionScriptInputFactory%)

(define (ProfileActionScriptInputFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ProfileActionScriptInputFactory.jnew_0)
  (define this (new ProfileActionScriptInputFactory% [jclass "ProfileActionScriptInputFactory"]))
  (ProfileActionScriptInputFactory.jinit_0 this)
  this)

(define (ProfileActionScriptInputFactory.jm_getInstance_1 _node)
    (let ([_profileActionScriptInputInterface JR.null])
      (let/ec jreturn
        (set! _profileActionScriptInputInterface JR.null)
        (if (not (JR.null? (DomSearchHelper.jm_getNodeNoThrow_2 (KeyboardActionScriptInputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))
            (begin
            (set! _profileActionScriptInputInterface (KeyboardActionScriptInput.jnew_1 _node)))
            (if (not (JR.null? (DomSearchHelper.jm_getNodeNoThrow_2 (MouseActionScriptInputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))
            (begin
            (set! _profileActionScriptInputInterface (MouseActionScriptInput.jnew_1 _node)))
            (begin
            (raise (JR.newException "Exception" "No Such ActionScript Input")))))
        (jreturn _profileActionScriptInputInterface))))



