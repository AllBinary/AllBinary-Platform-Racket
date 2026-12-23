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
(provide (all-defined-out))

(define ImageActionScriptOutputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData")))
(define (ImageActionScriptOutputData.jclassValue) ImageActionScriptOutputData%)
(JR.registerType "ImageActionScriptOutputData" ImageActionScriptOutputData%)

(define ImageActionScriptOutputData.jcell_NAME 'jnone)
(define (ImageActionScriptOutputData.jstatic_NAME)
  (when (eq? ImageActionScriptOutputData.jcell_NAME 'jnone) (set! ImageActionScriptOutputData.jcell_NAME "IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_NAME)
(define (ImageActionScriptOutputData.jsetstatic_NAME value) (set! ImageActionScriptOutputData.jcell_NAME value))

(define ImageActionScriptOutputData.jcell_SAVE 'jnone)
(define (ImageActionScriptOutputData.jstatic_SAVE)
  (when (eq? ImageActionScriptOutputData.jcell_SAVE 'jnone) (set! ImageActionScriptOutputData.jcell_SAVE "SAVE_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_SAVE)
(define (ImageActionScriptOutputData.jsetstatic_SAVE value) (set! ImageActionScriptOutputData.jcell_SAVE value))

(define ImageActionScriptOutputData.jcell_DISPLAY 'jnone)
(define (ImageActionScriptOutputData.jstatic_DISPLAY)
  (when (eq? ImageActionScriptOutputData.jcell_DISPLAY 'jnone) (set! ImageActionScriptOutputData.jcell_DISPLAY "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_DISPLAY)
(define (ImageActionScriptOutputData.jsetstatic_DISPLAY value) (set! ImageActionScriptOutputData.jcell_DISPLAY value))

(define ImageActionScriptOutputData.jcell_TYPE 'jnone)
(define (ImageActionScriptOutputData.jstatic_TYPE)
  (when (eq? ImageActionScriptOutputData.jcell_TYPE 'jnone) (set! ImageActionScriptOutputData.jcell_TYPE "TYPE_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_TYPE)
(define (ImageActionScriptOutputData.jsetstatic_TYPE value) (set! ImageActionScriptOutputData.jcell_TYPE value))

(define ImageActionScriptOutputData.jcell_TYPES 'jnone)
(define (ImageActionScriptOutputData.jstatic_TYPES)
  (when (eq? ImageActionScriptOutputData.jcell_TYPES 'jnone) (set! ImageActionScriptOutputData.jcell_TYPES "TYPES_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_TYPES)
(define (ImageActionScriptOutputData.jsetstatic_TYPES value) (set! ImageActionScriptOutputData.jcell_TYPES value))

(define (ImageActionScriptOutputData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ImageActionScriptOutputData.jnew_0)
  (define this (new ImageActionScriptOutputData% [jclass "ImageActionScriptOutputData"]))
  (ImageActionScriptOutputData.jinit_0 this)
  this)



