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
  "../../../../../org/allbinary/game/input/mapping/InputMappingInterface.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./GameCommandCanvas.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Command.rkt" (Command.jnew_4 Command.jstatic_SCREEN)])
(lazy-require ["../../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/PlatformInputMappingFactory.rkt" (PlatformInputMappingFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/paint/ColorFillPaintableFactory.rkt" (ColorFillPaintableFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/ProcessPaintable.rkt" (ProcessPaintable.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./GameInputMappingInstructionsCanvas.rkt" (GameInputMappingInstructionsCanvas.jstatic_DISPLAY)])
(provide (all-defined-out))
(provide (all-from-out "./GameCommandCanvas.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/input/mapping/InputMappingInterface.rkt"))

(define GameInputMappingCanvas%
  (class GameCommandCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.GameInputMappingCanvas")
    (field [f_paintable JR.null])
    (field [f_helpPaintable JR.null])
    (field [f_colorFillPaintable JR.null])
    (field [f_inputMapping JR.null])
    (field [f_NONE JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_selectedGameKey JR.null])
    (field [f_selectedInput JR.null])
    (field [f_inputFactory JR.null])
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (super jm_close_0)
        (JR.send (JR.get-field f_paintable this) jm_process_0)
        (JR.set-field! f_selectedGameKey this (JR.get-field f_NONE this))
        (JR.set-field! f_selectedInput this (JR.get-field f_NONE this))
        (JR.send this jm_update_0))))
    (define/override (jm_initCommands_1 _cmdListener)
    (let ()
      (let/ec jreturn
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS (GameCommandsFactory.jm_getInstance_0)))
        (JR.send this jm_addCommand_1 (GameInputMappingCanvas.jstatic_DEFAULT))
        (JR.send this jm_addCommand_1 (GameInputMappingInstructionsCanvas.jstatic_DISPLAY))
        (JR.send this jm_setCommandListener_1 _cmdListener))))
    (define/override (jm_keyPressed_1 _keyCode)
    (let ()
      (let/ec jreturn
        (JR.send this jm_keyPressedByDevice_2 _keyCode 0))))
    (define/override (jm_keyReleased_1 _keyCode)
    (let ()
      (let/ec jreturn
        (JR.send this jm_keyReleasedByDevice_2 _keyCode 0))))
    (define/override (jm_keyRepeated_1 _keyCode)
    (let ()
      (let/ec jreturn
        (JR.send this jm_keyRepeatedByDevice_2 _keyCode 0))))
    (define/override (jm_keyPressedByDevice_2 _keyCode _deviceId)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addGameKey_2 _keyCode #f)
        (super jm_keyPressedByDevice_2 _keyCode 0))))
    (define/public (jm_addGameKey_2 _keyCode _repeated)
    (let ([_gameKey JR.null][_input JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Key Event Error" this (JR.get-field f_ADD_KEY_EVENT (JR.get-field f_gameInputStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Raw Device Key Code: ") jm_append_1 (Integer.jm_toHexString_1 _keyCode)) jm_toString_0) this (JR.get-field f_ADD_KEY_EVENT (JR.get-field f_gameInputStrings this)))
            (set! _gameKey (JR.send (JR.get-field f_inputToGameKeyMapping this) jm_getInstanceForCanvas_2 this _keyCode))
            (set! _input (JR.send (JR.get-field f_inputFactory this) jm_getInstanceById_1 _keyCode))
            (JR.send this jm_processInputMapping_2 _gameKey _input)))))
    (define/public (jm_processInputMapping_2 _gameKey _input)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Start Passed GameKey: ")
        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
        (JR.send _stringBuffer jm_append_1 " Input: ")
        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (if (not (eq? (JR.get-field f_selectedGameKey this) (JR.get-field f_NONE this)))
            (begin
            (JR.send this jm_gameActionCrud_2 _gameKey _input))
            (begin
            (JR.send this jm_setSelectedAction_1 _gameKey))))))
    (define/public (jm_setSelectedAction_1 _gameKey)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Selected GameKey: ") jm_append_1 (JR.toString (JR.get-field f_stringUtil this))) jm_toString_0) this "setSelectedAction")
        (JR.set-field! f_selectedGameKey this _gameKey)
        (JR.set-field! f_selectedInput this (JR.get-field f_NONE this))
        (JR.send (JR.get-field f_helpPaintable this) jm_update_2 (JR.get-field f_selectedGameKey this) (JR.get-field f_selectedInput this))
        (JR.send (JR.get-field f_repaintBehavior this) jm_onChangeRepaint_1 this))))
    (define/public (jm_gameActionCrud_2 _gameKey _input)
    (let ([_stringBuffer JR.null][_list JR.null][_isInputAlreadyMappedToSelectedAction JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Start GameKey: ")
        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
        (JR.send _stringBuffer jm_append_1 " Input: ")
        (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "gameActionCrud")
        (if (eq? (JR.get-field f_selectedInput this) (JR.get-field f_NONE this))
            (begin
            (set! _list (JR.send (JR.send (JR.get-field f_inputMapping this) jm_getInputMapping_0) jm_getMappedInput_1 (JR.get-field f_selectedGameKey this)))
            (set! _isInputAlreadyMappedToSelectedAction (JR.send _list jm_contains_1 _input))
            (if _isInputAlreadyMappedToSelectedAction
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Already Mapped Input: ") jm_append_1 (JR.toString (JR.get-field f_stringUtil this))) jm_toString_0) this "gameActionCrud")
                (JR.set-field! f_selectedInput this _input)
                (JR.send (JR.get-field f_helpPaintable this) jm_update_2 (JR.get-field f_selectedGameKey this) (JR.get-field f_selectedInput this))
                (JR.send (JR.get-field f_repaintBehavior this) jm_onChangeRepaint_1 this))
                (begin
                (JR.send this jm_addNewMapping_2 _gameKey _input))))
            (if (JR.send (JR.get-field f_inputMapping this) jm_isDelete_1 _input)
            (begin
            (JR.send this jm_deleteCurrentMapping_0))
            (begin
            (JR.send this jm_setSelectedAction_1 _gameKey)))))))
    (define/public (jm_addNewMapping_2 _gameKey _input)
    (let ([_METHOD_NAME JR.null][_isInputAlreadyMapped JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _METHOD_NAME "addNewMapping")
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this _METHOD_NAME)
        (set! _isInputAlreadyMapped (JR.send (JR.send (JR.get-field f_inputMapping this) jm_getInputMapping_0) jm_isMapped_1 _input))
        (if (and (not _isInputAlreadyMapped) (not (JR.send (JR.get-field f_inputMapping this) jm_isSystemInput_1 _input)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Add Key Mapping : GameKey: ")
            (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
            (JR.send _stringBuffer jm_append_1 " Input: ")
            (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this _METHOD_NAME)
            (JR.send (JR.send (JR.get-field f_inputMapping this) jm_getInputMapping_0) jm_add_2 (JR.get-field f_selectedGameKey this) _input)
            (JR.set-field! f_selectedInput this _input)
            (JR.send this jm_update_0))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to" this _METHOD_NAME)
            (JR.send this jm_setSelectedAction_1 _gameKey))))))
    (define/public (jm_deleteCurrentMapping_0)
    (let ([_METHOD_NAME JR.null][_list JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _METHOD_NAME "deleteCurrentMapping")
        (set! _list (JR.send (JR.send (JR.get-field f_inputMapping this) jm_getInputMapping_0) jm_getMappedInput_1 (JR.get-field f_selectedGameKey this)))
        (if (> (JR.send _list jm_size_0) 1)
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Start GameKey: ")
            (JR.send _stringBuffer jm_append_1 "Remove Key Mapping: GameKey: ")
            (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
            (JR.send _stringBuffer jm_append_1 " Input: ")
            (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_stringUtil this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this _METHOD_NAME)
            (JR.send (JR.send (JR.get-field f_inputMapping this) jm_getInputMapping_0) jm_remove_2 (JR.get-field f_selectedGameKey this) (JR.get-field f_selectedInput this))
            (JR.set-field! f_selectedInput this (JR.get-field f_NONE this))
            (JR.send this jm_update_0))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Can't Remove Last Key Mapping" this _METHOD_NAME))))))
    (define/public (jm_setDefault_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_inputMapping this) jm_setDefault_1 (JR.get-field f_abeClientInformation this))
        (JR.send (JR.get-field f_helpPaintable this) jm_update_2 (JR.get-field f_NONE this) (JR.get-field f_NONE this))
        (JR.send (JR.get-field f_repaintBehavior this) jm_onChangeRepaint_1 this))))
    (define/override (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_inputMapping this) jm_update_1 (JR.get-field f_abeClientInformation this))
        (JR.send (JR.get-field f_helpPaintable this) jm_update_2 (JR.get-field f_selectedGameKey this) (JR.get-field f_selectedInput this))
        (JR.send (JR.get-field f_repaintBehavior this) jm_onChangeRepaint_1 this))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_colorFillPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_helpPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_paintable this) jm_paint_1 _graphics)
        (super jm_paint_1 _graphics))))))
(define (GameInputMappingCanvas.jclassValue) GameInputMappingCanvas%)
(JR.registerType "GameInputMappingCanvas" GameInputMappingCanvas%)

(JR.registerClass! GameInputMappingCanvas% GameCommandCanvas% #f)

(define GameInputMappingCanvas.jcell_NAME 'jnone)
(define (GameInputMappingCanvas.jstatic_NAME)
  (JR.clinitChain GameCommandCanvas%)
  (when (eq? GameInputMappingCanvas.jcell_NAME 'jnone) (set! GameInputMappingCanvas.jcell_NAME "GameInputMappingCanvas"))
  GameInputMappingCanvas.jcell_NAME)
(define (GameInputMappingCanvas.jsetstatic_NAME value)
  (JR.clinitChain GameCommandCanvas%) (set! GameInputMappingCanvas.jcell_NAME value))

(define GameInputMappingCanvas.jcell_DISPLAY 'jnone)
(define (GameInputMappingCanvas.jstatic_DISPLAY)
  (JR.clinitChain GameCommandCanvas%)
  (when (eq? GameInputMappingCanvas.jcell_DISPLAY 'jnone) (set! GameInputMappingCanvas.jcell_DISPLAY (Command.jnew_4 "Controls" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 2)))
  GameInputMappingCanvas.jcell_DISPLAY)
(define (GameInputMappingCanvas.jsetstatic_DISPLAY value)
  (JR.clinitChain GameCommandCanvas%) (set! GameInputMappingCanvas.jcell_DISPLAY value))

(define GameInputMappingCanvas.jcell_DEFAULT 'jnone)
(define (GameInputMappingCanvas.jstatic_DEFAULT)
  (JR.clinitChain GameCommandCanvas%)
  (when (eq? GameInputMappingCanvas.jcell_DEFAULT 'jnone) (set! GameInputMappingCanvas.jcell_DEFAULT (Command.jnew_4 "Default" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 2)))
  GameInputMappingCanvas.jcell_DEFAULT)
(define (GameInputMappingCanvas.jsetstatic_DEFAULT value)
  (JR.clinitChain GameCommandCanvas%) (set! GameInputMappingCanvas.jcell_DEFAULT value))

(define (GameInputMappingCanvas.jinit_4 this _abeClientInformation _commandListener _allBinaryGameLayerManager _helpPaintable)
  (GameCommandCanvas.jinit_4 this _commandListener (GameInputMappingCanvas.jstatic_NAME) (JR.send _allBinaryGameLayerManager jm_getBackgroundBasicColor_0) (JR.send _allBinaryGameLayerManager jm_getForegroundBasicColor_0))
    
    
    
    
    (JR.set-field! f_NONE this (JR.get-field f_NONE (GameKeyFactory.jm_getInstance_0)))
    
    (JR.set-field! f_selectedGameKey this (JR.get-field f_NONE this))
    (JR.set-field! f_selectedInput this (JR.get-field f_NONE this))
    (JR.set-field! f_inputFactory this (InputFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (when (JR.null? _helpPaintable)
            (begin
            (raise (JR.newException "Exception" "Help Paintable Exception"))))
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_helpPaintable this _helpPaintable)
        (JR.set-field! f_inputMapping this (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0))
        (JR.set-field! f_paintable this (ProcessPaintable.jnew_0))
        (JR.set-field! f_colorFillPaintable this (JR.send (ColorFillPaintableFactory.jm_getInstance_0) jm_getInstance_2 (JR.send _allBinaryGameLayerManager jm_getBackgroundBasicColor_0) #f)))))
(define (GameInputMappingCanvas.jnew_4 _abeClientInformation _commandListener _allBinaryGameLayerManager _helpPaintable)
  (JR.clinitChain GameCommandCanvas%)
  (define this (new GameInputMappingCanvas% [jclass "GameInputMappingCanvas"]))
  (GameInputMappingCanvas.jinit_4 this _abeClientInformation _commandListener _allBinaryGameLayerManager _helpPaintable)
  this)



