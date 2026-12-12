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
;; package org.allbinary.game.score

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./HighScoresCanvasInputProcessorFactoryInterface.rkt")
(lazy-require ["./HighScoresCanvasInputProcessor.rkt" (HighScoresCanvasInputProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./HighScoresCanvasInputProcessorFactoryInterface.rkt"))

(define HighScoresCanvasNoInputProcessorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory")
    (define/public (jm_getInstance_1 _highScoresCanvas)
    (let ()
      (let/ec jreturn
        (jreturn (HighScoresCanvasInputProcessor.jnew_1 _highScoresCanvas)))))))
(define (HighScoresCanvasNoInputProcessorFactory.jclassValue) HighScoresCanvasNoInputProcessorFactory%)
(JR.registerType "HighScoresCanvasNoInputProcessorFactory" HighScoresCanvasNoInputProcessorFactory%)

(define (HighScoresCanvasNoInputProcessorFactory.jinit_0 this)
  (void))
(define (HighScoresCanvasNoInputProcessorFactory.jnew_0)
  (define this (new HighScoresCanvasNoInputProcessorFactory% [jclass "HighScoresCanvasNoInputProcessorFactory"]))
  (HighScoresCanvasNoInputProcessorFactory.jinit_0 this)
  this)



