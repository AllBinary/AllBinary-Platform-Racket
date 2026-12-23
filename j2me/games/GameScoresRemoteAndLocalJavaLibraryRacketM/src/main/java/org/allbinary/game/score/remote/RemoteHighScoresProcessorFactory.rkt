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
;; package org.allbinary.game.score.remote

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./RemoteHighScoresProcessor.rkt" (RemoteHighScoresProcessor.jnew_0)])
(provide (all-defined-out))

(define RemoteHighScoresProcessorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScoresProcessorFactory")))
(define (RemoteHighScoresProcessorFactory.jclassValue) RemoteHighScoresProcessorFactory%)
(JR.registerType "RemoteHighScoresProcessorFactory" RemoteHighScoresProcessorFactory%)

(define RemoteHighScoresProcessorFactory.jcell_SINGLETON 'jnone)
(define (RemoteHighScoresProcessorFactory.jstatic_SINGLETON)
  (when (eq? RemoteHighScoresProcessorFactory.jcell_SINGLETON 'jnone) (set! RemoteHighScoresProcessorFactory.jcell_SINGLETON (RemoteHighScoresProcessor.jnew_0)))
  RemoteHighScoresProcessorFactory.jcell_SINGLETON)
(define (RemoteHighScoresProcessorFactory.jsetstatic_SINGLETON value) (set! RemoteHighScoresProcessorFactory.jcell_SINGLETON value))

(define (RemoteHighScoresProcessorFactory.jinit_0 this)
  (void))
(define (RemoteHighScoresProcessorFactory.jnew_0)
  (define this (new RemoteHighScoresProcessorFactory% [jclass "RemoteHighScoresProcessorFactory"]))
  (RemoteHighScoresProcessorFactory.jinit_0 this)
  this)

(define (RemoteHighScoresProcessorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RemoteHighScoresProcessorFactory.jstatic_SINGLETON)))))



