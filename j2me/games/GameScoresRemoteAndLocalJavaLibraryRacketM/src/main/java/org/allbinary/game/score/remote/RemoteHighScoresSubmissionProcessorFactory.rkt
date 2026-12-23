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
(lazy-require ["./RemoteHighScoresSubmissionProcessor.rkt" (RemoteHighScoresSubmissionProcessor.jnew_0)])
(provide (all-defined-out))

(define RemoteHighScoresSubmissionProcessorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory")))
(define (RemoteHighScoresSubmissionProcessorFactory.jclassValue) RemoteHighScoresSubmissionProcessorFactory%)
(JR.registerType "RemoteHighScoresSubmissionProcessorFactory" RemoteHighScoresSubmissionProcessorFactory%)

(define RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON 'jnone)
(define (RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON)
  (when (eq? RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON 'jnone) (set! RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON (RemoteHighScoresSubmissionProcessor.jnew_0)))
  RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON)
(define (RemoteHighScoresSubmissionProcessorFactory.jsetstatic_SINGLETON value) (set! RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON value))

(define (RemoteHighScoresSubmissionProcessorFactory.jinit_0 this)
  (void))
(define (RemoteHighScoresSubmissionProcessorFactory.jnew_0)
  (define this (new RemoteHighScoresSubmissionProcessorFactory% [jclass "RemoteHighScoresSubmissionProcessorFactory"]))
  (RemoteHighScoresSubmissionProcessorFactory.jinit_0 this)
  this)

(define (RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON)))))



