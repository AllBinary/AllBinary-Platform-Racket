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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/canvas/Processor.rkt")
(lazy-require ["../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory.rkt" (NullHighScoresSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/state/GameStateFactory.rkt" (GameStateFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/canvas/Processor.rkt"))

(define EndGameProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.EndGameProcessor")
    (field [f_gameStateFactory JR.null])
    (field [f_gameCanvas JR.null])
    (field [f_WAIT 0])
    (define/override (jm_process_0)
    (let ([_highScoresBase JR.null][_highScores JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_gameCanvas this) jm_isHighScoreSubmitted_0)
            (begin
            (when (JR.send (JR.send (JR.get-field f_gameCanvas this) jm_getGameStateTimeHelper_0) jm_isElapsedTNT_1 (JR.get-field f_WAIT this))
                (begin
                (if (eq? (JR.send (JR.get-field f_gameCanvas this) jm_getGameState_0) (JR.get-field f_SHOW_END_RESULT_GAME_STATE (JR.get-field f_gameStateFactory this)))
                    (begin
                    (set! _highScoresBase (JR.get-field f_highScoresHelper (JR.get-field f_gameCanvas this)))
                    (set! _highScores (JR.send _highScoresBase jm_getSelectedHighScores_0))
                    (when (not (eq? _highScores (NullHighScoresSingletonFactory.jm_getInstance_0)))
                        (begin
                        (JR.send _highScoresBase jm_selectHighScores_0)
                        (JR.send (JR.send (JR.get-field f_gameCanvas this) jm_getRealHighScoresPaintable_0) jm_setHighScores_1 _highScores)
                        (JR.send (JR.get-field f_gameCanvas this) jm_setGameState_1 (JR.get-field f_SHOW_HIGH_SCORE_GAME_STATE (JR.get-field f_gameStateFactory this)))
                        (JR.send (JR.get-field f_gameCanvas this) jm_setHighScoresPaintable_1 (JR.send (JR.get-field f_gameCanvas this) jm_getRealHighScoresPaintable_0)))))
                    (when (eq? (JR.send (JR.get-field f_gameCanvas this) jm_getGameState_0) (JR.get-field f_SHOW_HIGH_SCORE_GAME_STATE (JR.get-field f_gameStateFactory this)))
                    (begin
                    (JR.send (JR.get-field f_gameCanvas this) jm_setGameState_1 (JR.get-field f_SHOW_END_RESULT_GAME_STATE (JR.get-field f_gameStateFactory this)))
                    (JR.send (JR.get-field f_gameCanvas this) jm_setHighScoresPaintable_1 (NullPaintable.jm_getInstance_0))))))))))))))
(define (EndGameProcessor.jclassValue) EndGameProcessor%)
(JR.registerType "EndGameProcessor" EndGameProcessor%)

(JR.registerClass! EndGameProcessor% Processor% #f)

(define (EndGameProcessor.jinit_1 this _gameCanvas)
  (Processor.jinit_0 this)
    (JR.set-field! f_gameStateFactory this (GameStateFactory.jm_getInstance_0))
    
    (JR.set-field! f_WAIT this 5000)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameCanvas this _gameCanvas))))
(define (EndGameProcessor.jnew_1 _gameCanvas)
  (JR.clinitChain Processor%)
  (define this (new EndGameProcessor% [jclass "EndGameProcessor"]))
  (EndGameProcessor.jinit_1 this _gameCanvas)
  this)



