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
(provide (all-defined-out))

(define RemoteHighScoresSubmissionProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface")
    (define/public (jm_process_3 _remoteHighScores _abeClientInformation _highScore)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (RemoteHighScoresSubmissionProcessorInterface.jclassValue) RemoteHighScoresSubmissionProcessorInterface%)
(JR.registerType "RemoteHighScoresSubmissionProcessorInterface" RemoteHighScoresSubmissionProcessorInterface%)

(define (RemoteHighScoresSubmissionProcessorInterface.jinit_0 this)
  (void))
(define (RemoteHighScoresSubmissionProcessorInterface.jnew_0)
  (define this (new RemoteHighScoresSubmissionProcessorInterface% [jclass "RemoteHighScoresSubmissionProcessorInterface"]))
  (RemoteHighScoresSubmissionProcessorInterface.jinit_0 this)
  this)



