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

(define TestRemoteHighScoresNotFinished%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.TestRemoteHighScoresNotFinished")))
(define (TestRemoteHighScoresNotFinished.jclassValue) TestRemoteHighScoresNotFinished%)
(JR.registerType "TestRemoteHighScoresNotFinished" TestRemoteHighScoresNotFinished%)

(define TestRemoteHighScoresNotFinished.jcell_PATH 'jnone)
(define (TestRemoteHighScoresNotFinished.jstatic_PATH)
  (when (eq? TestRemoteHighScoresNotFinished.jcell_PATH 'jnone) (set! TestRemoteHighScoresNotFinished.jcell_PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"))
  TestRemoteHighScoresNotFinished.jcell_PATH)
(define (TestRemoteHighScoresNotFinished.jsetstatic_PATH value) (set! TestRemoteHighScoresNotFinished.jcell_PATH value))

(define (TestRemoteHighScoresNotFinished.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TestRemoteHighScoresNotFinished.jnew_0)
  (define this (new TestRemoteHighScoresNotFinished% [jclass "TestRemoteHighScoresNotFinished"]))
  (TestRemoteHighScoresNotFinished.jinit_0 this)
  this)

(define (TestRemoteHighScoresNotFinished.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (TestRemoteHighScoresNotFinished.jnew_0))))



