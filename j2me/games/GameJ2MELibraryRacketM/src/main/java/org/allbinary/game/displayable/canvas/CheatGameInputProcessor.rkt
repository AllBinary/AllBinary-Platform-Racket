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
  "../../../../../org/allbinary/game/input/PlayerGameInput.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEvent.rkt" (GameKeyEvent.jstatic_NONE)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEventUtil.rkt" (GameKeyEventUtil.jm_getKey_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/SpecialGameInputFactory.rkt" (SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/PlayerGameInput.rkt"))

(define CheatGameInputProcessor%
  (class PlayerGameInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.CheatGameInputProcessor")
    (field [f_PROCESS_GAME JR.null])
    (field [f_gameCanvas JR.null])
    (field [f_gameKeyFactory JR.null])
    (define/override (jm_update_0)
    (let ([_gameLayerManager JR.null][_list JR.null][_size JR.null][_anyType JR.null][_key JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)) _e)))])
            (set! _gameLayerManager (JR.send (JR.get-field f_gameCanvas this) jm_getLayerManager_0))
            (set! _list (JR.send this jm_getGameKeyEventList_0))
            (set! _size (JR.send _list jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _anyType (vector-ref (JR.get-field f_objectArray _list) _index))
                (set! _key (GameKeyEventUtil.jm_getKey_1 _anyType))
                (if (= _key (JR.send (JR.get-field f_LEVEL_DOWN (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_strafeLeft_0)
                    (jbreak (void)))
                    (when (= _key (JR.send (JR.get-field f_LEVEL_UP (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_strafeRight_0)
                    (jbreak (void)))))
                (if (= _key (JR.send (JR.get-field f_LEFT (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_left_0)
                    (jbreak (void)))
                    (if (= _key (JR.send (JR.get-field f_RIGHT (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_right_0)
                    (jbreak (void)))
                    (if (= _key (JR.send (JR.get-field f_UP (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_up_0)
                    (jbreak (void)))
                    (if (= _key (JR.send (JR.get-field f_DOWN (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_down_0)
                    (jbreak (void)))
                    (if (= _key (JR.send (JR.get-field f_KEY_NUM1 (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_special1_2 _gameLayerManager (GameKeyEvent.jstatic_NONE))
                    (jbreak (void)))
                    (when (= _key (JR.send (JR.get-field f_KEY_NUM3 (JR.get-field f_gameKeyFactory this)) jm_getId_0))
                    (begin
                    (JR.send (CheatGameInputProcessor.jstatic_inputProcessor) jm_special2_2 _gameLayerManager (GameKeyEvent.jstatic_NONE))
                    (jbreak (void))))))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _list jm_clear_0)))))))
(define (CheatGameInputProcessor.jclassValue) CheatGameInputProcessor%)
(JR.registerType "CheatGameInputProcessor" CheatGameInputProcessor%)

(JR.registerClass! CheatGameInputProcessor% PlayerGameInput% #f)

(define CheatGameInputProcessor.jcell_inputProcessor 'jnone)
(define (CheatGameInputProcessor.jstatic_inputProcessor)
  (JR.clinitChain PlayerGameInput%)
  (when (eq? CheatGameInputProcessor.jcell_inputProcessor 'jnone) (set! CheatGameInputProcessor.jcell_inputProcessor (SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT)))
  CheatGameInputProcessor.jcell_inputProcessor)
(define (CheatGameInputProcessor.jsetstatic_inputProcessor value)
  (JR.clinitChain PlayerGameInput%) (set! CheatGameInputProcessor.jcell_inputProcessor value))

(define (CheatGameInputProcessor.jinit_1 this _gameCanvas)
  (PlayerGameInput.jinit_3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1)))
    (set-field! f_PROCESS_GAME this "processGame")
    
    (set-field! f_gameKeyFactory this (GameKeyFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_gameCanvas this _gameCanvas))))
(define (CheatGameInputProcessor.jnew_1 _gameCanvas)
  (JR.clinitChain PlayerGameInput%)
  (define this (new CheatGameInputProcessor% [jclass "CheatGameInputProcessor"]))
  (CheatGameInputProcessor.jinit_1 this _gameCanvas)
  this)



