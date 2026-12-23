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
;; package org.allbinary.game.score.displayable

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas.rkt"
  "../../../../../org/allbinary/game/score/HighScoresResultsListener.rkt")
(lazy-require ["../../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/paint/ColorFillPaintableFactory.rkt" (ColorFillPaintableFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/score/HighScoreCommandsFactory.rkt" (HighScoreCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/score/HighScoresHelperBase.rkt" (HighScoresHelperBase.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/score/NoHighScoresFactory.rkt" (NoHighScoresFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory.rkt" (NullHighScoresSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/SimpleTextPaintable.rkt" (SimpleTextPaintable.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/thread/SecondaryThreadPool.rkt" (SecondaryThreadPool.jm_getInstance_0)])
(lazy-require ["./HighScoreRunnable.rkt" (HighScoreRunnable.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/score/HighScoresResultsListener.rkt"))

(define HighScoresCanvas%
  (class GameCommandCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.displayable.HighScoresCanvas")
    (inherit/super jm_initMenu_0)
    (field [f_paintable JR.null])
    (field [f_highScoreCommandsFactory JR.null])
    (field [f_waitPaintable JR.null])
    (field [f_highScoresPaintable JR.null])
    (field [f_highScoresFactoryInterface JR.null])
    (field [f_colorFillPaintable JR.null])
    (field [f_highScoresHelper JR.null])
    (field [f_gameInfo JR.null])
    (field [f_highScoresCanvasInputProcessor JR.null])
    (field [f_currentCommand JR.null])
    (field [f_hasPainted #f])
    (define/override (jm_initCommands_1 _cmdListener)
    (let ()
      (let/ec jreturn
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS (GameCommandsFactory.jm_getInstance_0)))
        (JR.send this jm_setCommandListener_1 _cmdListener))))
    (define/override (jm_open_0)
    (let ()
      (let/ec jreturn
        (super jm_open_0)
        (JR.send (JR.get-field f_highScoresCanvasInputProcessor this) jm_open_0))))
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (super jm_close_0)
        (JR.send (JR.get-field f_highScoresCanvasInputProcessor this) jm_close_0))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_colorFillPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_paintable this) jm_paint_1 _graphics)
        (when (not (eq? (JR.get-field f_waitPaintable this) (JR.get-field f_paintable this)))
            (begin
            (JR.send (JR.get-field f_highScoresCanvasInputProcessor this) jm_paint_1 _graphics)))
        (super jm_paint_1 _graphics)
        (JR.set-field! f_hasPainted this #t))))
    (define/public (jm_executeUpdate_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_highScoresFactoryInterface this) jm_fetchHighScores_2 (JR.send this jm_getGameInfo_0) this)))))
    (define/public (jm_getHighScoresPaintable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_highScoresPaintable this)))))
    (define/public (jm_setHighScoresArray_1 _highScoresArray)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)) _e)))])
            (if (not (JR.null? _highScoresArray))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START (JR.get-field f_commonStrings this))) jm_appendint_1 (JR.length _highScoresArray)) jm_toString_0) this "setHighScoresArray"))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "setHighScoresArray")))
            (JR.send (JR.get-field f_highScoresHelper this) jm_setHighScoresArray_1 _highScoresArray)
            (JR.send this jm_updateCommand_1 (JR.get-field f_currentCommand this))
            (JR.send this jm_setPaintable_1 (JR.send this jm_getHighScoresPaintable_0))))))
    (define/public (jm_updateCommand_1 _command)
    (let ([_gameCommandsFactory JR.null][_index JR.null][_nextIndex JR.null][_highScoresArray JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START (JR.get-field f_commonStrings this))) jm_append_1 (JR.toString (JR.get-field f_stringUtil this))) jm_toString_0) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)))
        (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (when (JR.send (JR.get-field f_highScoreCommandsFactory this) jm_isHighScoreCommand_1 _command)
            (begin
            (set! _index (JR.send (JR.get-field f_highScoreCommandsFactory this) jm_getIndex_1 _command))
            (set! _nextIndex (JR.i32 (+ _index 1)))
            (set! _highScoresArray (JR.send (JR.get-field f_highScoresHelper this) jm_getHighScoresArray_0))
            (when (>= _nextIndex (JR.length _highScoresArray))
                (begin
                (set! _nextIndex 0)))
            (if (> (JR.length _highScoresArray) 0)
                (begin
                (JR.send (JR.send this jm_getHighScoresPaintable_0) jm_setHighScores_1 (vector-ref _highScoresArray _index)))
                (begin
                (JR.send (JR.send this jm_getHighScoresPaintable_0) jm_setHighScores_1 (NullHighScoresSingletonFactory.jm_getInstance_0))))
            (when (not (= _index _nextIndex))
                (begin
                (JR.send this jm_removeAllCommands_0)
                (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS _gameCommandsFactory))
                (JR.send this jm_addCommand_1 (vector-ref (JR.get-field f_HIGH_SCORE_COMMANDS (JR.get-field f_highScoreCommandsFactory this)) _nextIndex))))))
        (JR.set-field! f_currentCommand this _command)
        (JR.send this jm_close_0)
        (super jm_initMenu_0)
        (JR.send this jm_open_0)
        (JR.send (JR.get-field f_repaintBehavior this) jm_onChangeRepaint_1 this))))
    (define/public (jm_getGameInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gameInfo this)))))
    (define/public (jm_setPaintable_1 _paintable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paintable this _paintable)
        (JR.send (JR.get-field f_repaintBehavior this) jm_onChangeRepaint_1 this))))))
(define (HighScoresCanvas.jclassValue) HighScoresCanvas%)
(JR.registerType "HighScoresCanvas" HighScoresCanvas%)

(JR.registerClass! HighScoresCanvas% GameCommandCanvas% #f)

(define HighScoresCanvas.jcell_NAME 'jnone)
(define (HighScoresCanvas.jstatic_NAME)
  (when (eq? HighScoresCanvas.jcell_NAME 'jnone) (set! HighScoresCanvas.jcell_NAME "HighScoresCanvas"))
  HighScoresCanvas.jcell_NAME)
(define (HighScoresCanvas.jsetstatic_NAME value)
  (JR.clinitChain GameCommandCanvas%) (set! HighScoresCanvas.jcell_NAME value))

(define (HighScoresCanvas.jinit_6 this _commandListener _allBinaryGameLayerManager _gameInfo _paintable _highScoresFactoryInterface _highScoresCanvasInputProcessorFactoryInterface)
  (GameCommandCanvas.jinit_4 this _commandListener (HighScoresCanvas.jstatic_NAME) (JR.send _allBinaryGameLayerManager jm_getBackgroundBasicColor_0) (JR.send _allBinaryGameLayerManager jm_getForegroundBasicColor_0))
    (set-field! f_paintable this (NullPaintable.jm_getInstance_0))
    (set-field! f_highScoreCommandsFactory this (HighScoreCommandsFactory.jm_getInstance_0))
    (set-field! f_waitPaintable this (SimpleTextPaintable.jnew_2 (JR.get-field f_PLEASE_WAIT_FOR_SERVER (JR.get-field f_commonStrings this)) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))
    
    
    
    (set-field! f_highScoresHelper this (HighScoresHelperBase.jnew_0))
    
    
    (set-field! f_currentCommand this (vector-ref (JR.get-field f_HIGH_SCORE_COMMANDS (JR.get-field f_highScoreCommandsFactory this)) 0))
    (set-field! f_hasPainted this #f)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_highScoresPaintable this _paintable)
        (JR.set-field! f_highScoresFactoryInterface this _highScoresFactoryInterface)
        (JR.set-field! f_highScoresCanvasInputProcessor this (JR.send _highScoresCanvasInputProcessorFactoryInterface jm_getInstance_1 this))
        (JR.set-field! f_gameInfo this _gameInfo)
        (JR.send (JR.get-field f_waitPaintable this) jm_setBasicColorP_1 (JR.send _allBinaryGameLayerManager jm_getForegroundBasicColor_0))
        (JR.send (JR.send this jm_getHighScoresPaintable_0) jm_setBasicColorP_1 (JR.send _allBinaryGameLayerManager jm_getForegroundBasicColor_0))
        (JR.set-field! f_colorFillPaintable this (JR.send (ColorFillPaintableFactory.jm_getInstance_0) jm_getInstance_2 (JR.send _allBinaryGameLayerManager jm_getBackgroundBasicColor_0) #f))
        (if (= (JR.length (JR.send (JR.get-field f_highScoresHelper this) jm_getHighScoresArray_0)) (JR.length (JR.get-field f_NO_HIGH_SCORES (NoHighScoresFactory.jm_getInstance_0))))
            (begin
            (JR.send this jm_setPaintable_1 (JR.get-field f_waitPaintable this)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Show HighScores that are already loaded" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send this jm_updateCommand_1 (JR.get-field f_currentCommand this))
            (JR.send this jm_setPaintable_1 (JR.send this jm_getHighScoresPaintable_0))))
        (JR.send (SecondaryThreadPool.jm_getInstance_0) jm_runTask_1 (HighScoreRunnable.jnew_1 this)))))
(define (HighScoresCanvas.jnew_6 _commandListener _allBinaryGameLayerManager _gameInfo _paintable _highScoresFactoryInterface _highScoresCanvasInputProcessorFactoryInterface)
  (JR.clinitChain GameCommandCanvas%)
  (define this (new HighScoresCanvas% [jclass "HighScoresCanvas"]))
  (HighScoresCanvas.jinit_6 this _commandListener _allBinaryGameLayerManager _gameInfo _paintable _highScoresFactoryInterface _highScoresCanvasInputProcessorFactoryInterface)
  this)



