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

(define RemoteHighScoresData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScoresData")
    (field [f_HIGH_SCORES JR.null])
    (field [f_CUSTOMER_USER_NAME JR.null])
    (field [f_DISPLAY_NAME JR.null])
    (field [f_SCORE JR.null])
    (field [f_GAME_INFO JR.null])
    (field [f_GAME_CONFIGURATION JR.null])))
(define (RemoteHighScoresData.jclassValue) RemoteHighScoresData%)
(JR.registerType "RemoteHighScoresData" RemoteHighScoresData%)

(define RemoteHighScoresData.jcell_SINGLETON 'jnone)
(define (RemoteHighScoresData.jstatic_SINGLETON)
  (when (eq? RemoteHighScoresData.jcell_SINGLETON 'jnone) (set! RemoteHighScoresData.jcell_SINGLETON (RemoteHighScoresData.jnew_0)))
  RemoteHighScoresData.jcell_SINGLETON)
(define (RemoteHighScoresData.jsetstatic_SINGLETON value) (set! RemoteHighScoresData.jcell_SINGLETON value))

(define (RemoteHighScoresData.jinit_0 this)
    (set-field! f_HIGH_SCORES this "HIGH_SCORES")
    (set-field! f_CUSTOMER_USER_NAME this "CUSTOMER_USER_NAME")
    (set-field! f_DISPLAY_NAME this "DISPLAY_NAME")
    (set-field! f_SCORE this "SCORE")
    (set-field! f_GAME_INFO this "GAME_INFO")
    (set-field! f_GAME_CONFIGURATION this "GAME_CONFIGURATION")
  (void))
(define (RemoteHighScoresData.jnew_0)
  (define this (new RemoteHighScoresData% [jclass "RemoteHighScoresData"]))
  (RemoteHighScoresData.jinit_0 this)
  this)

(define (RemoteHighScoresData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RemoteHighScoresData.jstatic_SINGLETON)))))



