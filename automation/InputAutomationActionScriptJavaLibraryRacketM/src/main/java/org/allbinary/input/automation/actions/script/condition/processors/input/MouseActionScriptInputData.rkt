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

(define MouseActionScriptInputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData")))
(define (MouseActionScriptInputData.jclassValue) MouseActionScriptInputData%)
(JR.registerType "MouseActionScriptInputData" MouseActionScriptInputData%)

(define MouseActionScriptInputData.jcell_NAME 'jnone)
(define (MouseActionScriptInputData.jstatic_NAME)
  (when (eq? MouseActionScriptInputData.jcell_NAME 'jnone) (set! MouseActionScriptInputData.jcell_NAME "MOUSE_ACTION_INPUT_NAME"))
  MouseActionScriptInputData.jcell_NAME)
(define (MouseActionScriptInputData.jsetstatic_NAME value) (set! MouseActionScriptInputData.jcell_NAME value))

(define MouseActionScriptInputData.jcell_BUTTONS 'jnone)
(define (MouseActionScriptInputData.jstatic_BUTTONS)
  (when (eq? MouseActionScriptInputData.jcell_BUTTONS 'jnone) (set! MouseActionScriptInputData.jcell_BUTTONS "MOUSE_ACTION_INPUT_BUTTONS"))
  MouseActionScriptInputData.jcell_BUTTONS)
(define (MouseActionScriptInputData.jsetstatic_BUTTONS value) (set! MouseActionScriptInputData.jcell_BUTTONS value))

(define MouseActionScriptInputData.jcell_MOVE 'jnone)
(define (MouseActionScriptInputData.jstatic_MOVE)
  (when (eq? MouseActionScriptInputData.jcell_MOVE 'jnone) (set! MouseActionScriptInputData.jcell_MOVE "MOUSE_ACTION_INPUT_MOVE"))
  MouseActionScriptInputData.jcell_MOVE)
(define (MouseActionScriptInputData.jsetstatic_MOVE value) (set! MouseActionScriptInputData.jcell_MOVE value))

(define MouseActionScriptInputData.jcell_MOVE_X 'jnone)
(define (MouseActionScriptInputData.jstatic_MOVE_X)
  (when (eq? MouseActionScriptInputData.jcell_MOVE_X 'jnone) (set! MouseActionScriptInputData.jcell_MOVE_X "MOUSE_ACTION_INPUT_MOVE_X"))
  MouseActionScriptInputData.jcell_MOVE_X)
(define (MouseActionScriptInputData.jsetstatic_MOVE_X value) (set! MouseActionScriptInputData.jcell_MOVE_X value))

(define MouseActionScriptInputData.jcell_MOVE_Y 'jnone)
(define (MouseActionScriptInputData.jstatic_MOVE_Y)
  (when (eq? MouseActionScriptInputData.jcell_MOVE_Y 'jnone) (set! MouseActionScriptInputData.jcell_MOVE_Y "MOUSE_ACTION_INPUT_MOVE_Y"))
  MouseActionScriptInputData.jcell_MOVE_Y)
(define (MouseActionScriptInputData.jsetstatic_MOVE_Y value) (set! MouseActionScriptInputData.jcell_MOVE_Y value))

(define (MouseActionScriptInputData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MouseActionScriptInputData.jnew_0)
  (define this (new MouseActionScriptInputData% [jclass "MouseActionScriptInputData"]))
  (MouseActionScriptInputData.jinit_0 this)
  this)



