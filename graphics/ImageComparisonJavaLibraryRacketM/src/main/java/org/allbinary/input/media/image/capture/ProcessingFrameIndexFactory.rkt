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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ProcessingFrameIndexFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory")))
(define (ProcessingFrameIndexFactory.jclassValue) ProcessingFrameIndexFactory%)
(JR.registerType "ProcessingFrameIndexFactory" ProcessingFrameIndexFactory%)

(define ProcessingFrameIndexFactory.jcell_currentFrame 'jnone)
(define (ProcessingFrameIndexFactory.jstatic_currentFrame)
  (when (eq? ProcessingFrameIndexFactory.jcell_currentFrame 'jnone) (set! ProcessingFrameIndexFactory.jcell_currentFrame 0))
  ProcessingFrameIndexFactory.jcell_currentFrame)
(define (ProcessingFrameIndexFactory.jsetstatic_currentFrame value) (set! ProcessingFrameIndexFactory.jcell_currentFrame value))

(define (ProcessingFrameIndexFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ProcessingFrameIndexFactory.jnew_0)
  (define this (new ProcessingFrameIndexFactory% [jclass "ProcessingFrameIndexFactory"]))
  (ProcessingFrameIndexFactory.jinit_0 this)
  this)

(define (ProcessingFrameIndexFactory.jm_next_0)
    (let ()
      (let/ec jreturn
        (jreturn (let ([jvalue (ProcessingFrameIndexFactory.jstatic_currentFrame)]) (set! ProcessingFrameIndexFactory.jcell_currentFrame (JR.i64 (+ (ProcessingFrameIndexFactory.jstatic_currentFrame) 1))) jvalue)))))



