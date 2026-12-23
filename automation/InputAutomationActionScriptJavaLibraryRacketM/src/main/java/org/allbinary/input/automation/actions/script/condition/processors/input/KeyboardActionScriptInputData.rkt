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
(provide (all-defined-out))

(define KeyboardActionScriptInputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData")))
(define (KeyboardActionScriptInputData.jclassValue) KeyboardActionScriptInputData%)
(JR.registerType "KeyboardActionScriptInputData" KeyboardActionScriptInputData%)

(define KeyboardActionScriptInputData.jcell_NAME 'jnone)
(define (KeyboardActionScriptInputData.jstatic_NAME)
  (when (eq? KeyboardActionScriptInputData.jcell_NAME 'jnone) (set! KeyboardActionScriptInputData.jcell_NAME "KEY_ACTION_INPUT_NAME"))
  KeyboardActionScriptInputData.jcell_NAME)
(define (KeyboardActionScriptInputData.jsetstatic_NAME value) (set! KeyboardActionScriptInputData.jcell_NAME value))

(define KeyboardActionScriptInputData.jcell_KEY 'jnone)
(define (KeyboardActionScriptInputData.jstatic_KEY)
  (when (eq? KeyboardActionScriptInputData.jcell_KEY 'jnone) (set! KeyboardActionScriptInputData.jcell_KEY "KEY_ACTION_INPUT_KEY"))
  KeyboardActionScriptInputData.jcell_KEY)
(define (KeyboardActionScriptInputData.jsetstatic_KEY value) (set! KeyboardActionScriptInputData.jcell_KEY value))

(define KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS 'jnone)
(define (KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS)
  (when (eq? KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS 'jnone) (set! KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"))
  KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS)
(define (KeyboardActionScriptInputData.jsetstatic_DELAY_BETWEEN_KEYS value) (set! KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS value))

(define KeyboardActionScriptInputData.jcell_PRESS 'jnone)
(define (KeyboardActionScriptInputData.jstatic_PRESS)
  (when (eq? KeyboardActionScriptInputData.jcell_PRESS 'jnone) (set! KeyboardActionScriptInputData.jcell_PRESS "KEY_ACTION_INPUT_PRESS"))
  KeyboardActionScriptInputData.jcell_PRESS)
(define (KeyboardActionScriptInputData.jsetstatic_PRESS value) (set! KeyboardActionScriptInputData.jcell_PRESS value))

(define KeyboardActionScriptInputData.jcell_RELEASE 'jnone)
(define (KeyboardActionScriptInputData.jstatic_RELEASE)
  (when (eq? KeyboardActionScriptInputData.jcell_RELEASE 'jnone) (set! KeyboardActionScriptInputData.jcell_RELEASE "KEY_ACTION_INPUT_RELEASE"))
  KeyboardActionScriptInputData.jcell_RELEASE)
(define (KeyboardActionScriptInputData.jsetstatic_RELEASE value) (set! KeyboardActionScriptInputData.jcell_RELEASE value))

(define (KeyboardActionScriptInputData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (KeyboardActionScriptInputData.jnew_0)
  (define this (new KeyboardActionScriptInputData% [jclass "KeyboardActionScriptInputData"]))
  (KeyboardActionScriptInputData.jinit_0 this)
  this)



