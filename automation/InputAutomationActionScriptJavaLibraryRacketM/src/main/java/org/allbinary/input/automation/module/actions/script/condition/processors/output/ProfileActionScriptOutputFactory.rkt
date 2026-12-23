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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["./ImageActionScriptOutputData.rkt" (ImageActionScriptOutputData.jstatic_NAME)])
(lazy-require ["./ImageActionScriptOutput.rkt" (ImageActionScriptOutput.jnew_1)])
(provide (all-defined-out))

(define ProfileActionScriptOutputFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory")))
(define (ProfileActionScriptOutputFactory.jclassValue) ProfileActionScriptOutputFactory%)
(JR.registerType "ProfileActionScriptOutputFactory" ProfileActionScriptOutputFactory%)

(define (ProfileActionScriptOutputFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ProfileActionScriptOutputFactory.jnew_0)
  (define this (new ProfileActionScriptOutputFactory% [jclass "ProfileActionScriptOutputFactory"]))
  (ProfileActionScriptOutputFactory.jinit_0 this)
  this)

(define (ProfileActionScriptOutputFactory.jm_getInstance_1 _node)
    (let ([_profileActionScriptOutputInterface JR.null])
      (let/ec jreturn
        (set! _profileActionScriptOutputInterface JR.null)
        (if (not (JR.null? (DomSearchHelper.jm_getNodeNoThrow_2 (ImageActionScriptOutputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0))))
            (begin
            (set! _profileActionScriptOutputInterface (ImageActionScriptOutput.jnew_1 _node)))
            (begin
            (raise (JR.newException "Exception" "No Such ActionScript Output"))))
        (jreturn _profileActionScriptOutputInterface))))



