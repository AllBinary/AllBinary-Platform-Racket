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
(provide (all-defined-out))

(define ColorAtActionScriptConditionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData")))
(define (ColorAtActionScriptConditionData.jclassValue) ColorAtActionScriptConditionData%)
(JR.registerType "ColorAtActionScriptConditionData" ColorAtActionScriptConditionData%)

(define ColorAtActionScriptConditionData.jcell_NAME 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_NAME)
  (when (eq? ColorAtActionScriptConditionData.jcell_NAME 'jnone) (set! ColorAtActionScriptConditionData.jcell_NAME "COLOR_AT_ACTION_CONDITION_NAME"))
  ColorAtActionScriptConditionData.jcell_NAME)
(define (ColorAtActionScriptConditionData.jsetstatic_NAME value) (set! ColorAtActionScriptConditionData.jcell_NAME value))

(define ColorAtActionScriptConditionData.jcell_LOCATION_X 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_LOCATION_X)
  (when (eq? ColorAtActionScriptConditionData.jcell_LOCATION_X 'jnone) (set! ColorAtActionScriptConditionData.jcell_LOCATION_X "COLOR_AT_ACTION_CONDITION_LOCATION_X"))
  ColorAtActionScriptConditionData.jcell_LOCATION_X)
(define (ColorAtActionScriptConditionData.jsetstatic_LOCATION_X value) (set! ColorAtActionScriptConditionData.jcell_LOCATION_X value))

(define ColorAtActionScriptConditionData.jcell_LOCATION_Y 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_LOCATION_Y)
  (when (eq? ColorAtActionScriptConditionData.jcell_LOCATION_Y 'jnone) (set! ColorAtActionScriptConditionData.jcell_LOCATION_Y "COLOR_AT_ACTION_CONDITION_LOCATION_Y"))
  ColorAtActionScriptConditionData.jcell_LOCATION_Y)
(define (ColorAtActionScriptConditionData.jsetstatic_LOCATION_Y value) (set! ColorAtActionScriptConditionData.jcell_LOCATION_Y value))

(define ColorAtActionScriptConditionData.jcell_MIN_RED 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_MIN_RED)
  (when (eq? ColorAtActionScriptConditionData.jcell_MIN_RED 'jnone) (set! ColorAtActionScriptConditionData.jcell_MIN_RED "COLOR_AT_ACTION_CONDITION_MIN_RED"))
  ColorAtActionScriptConditionData.jcell_MIN_RED)
(define (ColorAtActionScriptConditionData.jsetstatic_MIN_RED value) (set! ColorAtActionScriptConditionData.jcell_MIN_RED value))

(define ColorAtActionScriptConditionData.jcell_MAX_RED 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_MAX_RED)
  (when (eq? ColorAtActionScriptConditionData.jcell_MAX_RED 'jnone) (set! ColorAtActionScriptConditionData.jcell_MAX_RED "COLOR_AT_ACTION_CONDITION_MAX_RED"))
  ColorAtActionScriptConditionData.jcell_MAX_RED)
(define (ColorAtActionScriptConditionData.jsetstatic_MAX_RED value) (set! ColorAtActionScriptConditionData.jcell_MAX_RED value))

(define ColorAtActionScriptConditionData.jcell_MIN_GREEN 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_MIN_GREEN)
  (when (eq? ColorAtActionScriptConditionData.jcell_MIN_GREEN 'jnone) (set! ColorAtActionScriptConditionData.jcell_MIN_GREEN "COLOR_AT_ACTION_CONDITION_MIN_GREEN"))
  ColorAtActionScriptConditionData.jcell_MIN_GREEN)
(define (ColorAtActionScriptConditionData.jsetstatic_MIN_GREEN value) (set! ColorAtActionScriptConditionData.jcell_MIN_GREEN value))

(define ColorAtActionScriptConditionData.jcell_MAX_GREEN 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_MAX_GREEN)
  (when (eq? ColorAtActionScriptConditionData.jcell_MAX_GREEN 'jnone) (set! ColorAtActionScriptConditionData.jcell_MAX_GREEN "COLOR_AT_ACTION_CONDITION_MAX_GREEN"))
  ColorAtActionScriptConditionData.jcell_MAX_GREEN)
(define (ColorAtActionScriptConditionData.jsetstatic_MAX_GREEN value) (set! ColorAtActionScriptConditionData.jcell_MAX_GREEN value))

(define ColorAtActionScriptConditionData.jcell_MIN_BLUE 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_MIN_BLUE)
  (when (eq? ColorAtActionScriptConditionData.jcell_MIN_BLUE 'jnone) (set! ColorAtActionScriptConditionData.jcell_MIN_BLUE "COLOR_AT_ACTION_CONDITION_MIN_BLUE"))
  ColorAtActionScriptConditionData.jcell_MIN_BLUE)
(define (ColorAtActionScriptConditionData.jsetstatic_MIN_BLUE value) (set! ColorAtActionScriptConditionData.jcell_MIN_BLUE value))

(define ColorAtActionScriptConditionData.jcell_MAX_BLUE 'jnone)
(define (ColorAtActionScriptConditionData.jstatic_MAX_BLUE)
  (when (eq? ColorAtActionScriptConditionData.jcell_MAX_BLUE 'jnone) (set! ColorAtActionScriptConditionData.jcell_MAX_BLUE "COLOR_AT_ACTION_CONDITION_MAX_BLUE"))
  ColorAtActionScriptConditionData.jcell_MAX_BLUE)
(define (ColorAtActionScriptConditionData.jsetstatic_MAX_BLUE value) (set! ColorAtActionScriptConditionData.jcell_MAX_BLUE value))

(define (ColorAtActionScriptConditionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorAtActionScriptConditionData.jnew_0)
  (define this (new ColorAtActionScriptConditionData% [jclass "ColorAtActionScriptConditionData"]))
  (ColorAtActionScriptConditionData.jinit_0 this)
  this)



