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

(define RemoteHighScoresProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScoresProcessorInterface")
    (define/public (jm_process_3 _remoteHighScores _abeClientInformation _gameInfo)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (RemoteHighScoresProcessorInterface.jclassValue) RemoteHighScoresProcessorInterface%)
(JR.registerType "RemoteHighScoresProcessorInterface" RemoteHighScoresProcessorInterface%)

(define (RemoteHighScoresProcessorInterface.jinit_0 this)
  (void))
(define (RemoteHighScoresProcessorInterface.jnew_0)
  (define this (new RemoteHighScoresProcessorInterface% [jclass "RemoteHighScoresProcessorInterface"]))
  (RemoteHighScoresProcessorInterface.jinit_0 this)
  this)



