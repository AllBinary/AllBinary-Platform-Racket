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
  "./GameCommandCanvas.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Command.rkt" (Command.jnew_4 Command.jstatic_SCREEN)])
(lazy-require ["../../../../../org/allbinary/game/paint/ColorFillPaintableFactory.rkt" (ColorFillPaintableFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../../org/allbinary/graphics/draw/DrawStringUtil.rkt" (DrawStringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GameCommandCanvas.rkt"))

(define GameInputMappingInstructionsCanvas%
  (class GameCommandCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas")
    (field [f_drawStringUtil JR.null])
    (field [f_TITLE JR.null])
    (field [f_instructions JR.null])
    (field [f_colorFillPaintable JR.null])
    (field [f_anchor 0])
    (define/override (jm_initCommands_1 _cmdListener)
    (let ()
      (let/ec jreturn
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (GameInputMappingInstructionsCanvas.jstatic_CLOSE))
        (JR.send this jm_setCommandListener_1 _cmdListener))))
    (define/override (jm_paint_1 _graphics)
    (let ([_halfWidth JR.null][_beginWidth JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (JR.send (JR.get-field f_colorFillPaintable this) jm_paint_1 _graphics)
        (set! _halfWidth (JR.send (JR.get-field f_displayInfo this) jm_getLastHalfWidth_0))
        (set! _beginWidth (arithmetic-shift (JR.send (JR.send _graphics jm_getFont_0) jm_stringWidth_1 (JR.get-field f_TITLE this)) (- (bitwise-and 1 31))))
        (JR.send _graphics jm_setColor_1 (JR.get-field f_foregroundColor this))
        (JR.send _graphics jm_drawString_4 (JR.get-field f_TITLE this) (JR.i32 (- _halfWidth _beginWidth)) (JR.get-field f_fontHeight this) (JR.get-field f_anchor this))
        (JR.send (JR.get-field f_drawStringUtil this) jm_drawCenterStrings_6 _graphics (JR.get-field f_instructions this) (JR.send (JR.get-field f_displayInfo this) jm_getLastWidth_0) (JR.get-field f_fontHeight this) _halfWidth (JR.i32 (* 3 (JR.get-field f_fontHeight this))))
        (super jm_paint_1 _graphics))))))
(define (GameInputMappingInstructionsCanvas.jclassValue) GameInputMappingInstructionsCanvas%)
(JR.registerType "GameInputMappingInstructionsCanvas" GameInputMappingInstructionsCanvas%)

(JR.registerClass! GameInputMappingInstructionsCanvas% GameCommandCanvas% #f)

(define GameInputMappingInstructionsCanvas.jcell_DISPLAY 'jnone)
(define (GameInputMappingInstructionsCanvas.jstatic_DISPLAY)
  (JR.clinitChain GameCommandCanvas%)
  (when (eq? GameInputMappingInstructionsCanvas.jcell_DISPLAY 'jnone) (set! GameInputMappingInstructionsCanvas.jcell_DISPLAY (Command.jnew_4 "Help" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1)))
  GameInputMappingInstructionsCanvas.jcell_DISPLAY)
(define (GameInputMappingInstructionsCanvas.jsetstatic_DISPLAY value)
  (JR.clinitChain GameCommandCanvas%) (set! GameInputMappingInstructionsCanvas.jcell_DISPLAY value))

(define GameInputMappingInstructionsCanvas.jcell_CLOSE 'jnone)
(define (GameInputMappingInstructionsCanvas.jstatic_CLOSE)
  (JR.clinitChain GameCommandCanvas%)
  (when (eq? GameInputMappingInstructionsCanvas.jcell_CLOSE 'jnone) (set! GameInputMappingInstructionsCanvas.jcell_CLOSE (Command.jnew_4 "Close" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1)))
  GameInputMappingInstructionsCanvas.jcell_CLOSE)
(define (GameInputMappingInstructionsCanvas.jsetstatic_CLOSE value)
  (JR.clinitChain GameCommandCanvas%) (set! GameInputMappingInstructionsCanvas.jcell_CLOSE value))

(define GameInputMappingInstructionsCanvas.jcell_NAME 'jnone)
(define (GameInputMappingInstructionsCanvas.jstatic_NAME)
  (JR.clinitChain GameCommandCanvas%)
  (when (eq? GameInputMappingInstructionsCanvas.jcell_NAME 'jnone) (set! GameInputMappingInstructionsCanvas.jcell_NAME "GameInputMappingInstructionsCanvas"))
  GameInputMappingInstructionsCanvas.jcell_NAME)
(define (GameInputMappingInstructionsCanvas.jsetstatic_NAME value)
  (JR.clinitChain GameCommandCanvas%) (set! GameInputMappingInstructionsCanvas.jcell_NAME value))

(define (GameInputMappingInstructionsCanvas.jinit_2 this _commandListener _allBinaryGameLayerManager)
  (GameCommandCanvas.jinit_4 this _commandListener (GameInputMappingInstructionsCanvas.jstatic_NAME) (JR.send _allBinaryGameLayerManager jm_getBackgroundBasicColor_0) (JR.send _allBinaryGameLayerManager jm_getForegroundBasicColor_0))
    (JR.set-field! f_drawStringUtil this (DrawStringUtil.jm_getInstance_0))
    (JR.set-field! f_TITLE this "Input Instructions")
    (JR.set-field! f_instructions this (vector "Add Input Mapping:" "1. Select the desired action by generating a currently defined input for a given action." "(Example: Press the '1' key to select the Fire action)" "2. Make the newly desired input for the selected action." "(Example: Press 'f' to add it to the selected action)" "Note: If the input is already mapped to another action then it will not be added. You" "will need to deleted from the other action before adding it to another." "Warning: Not all keys map for a given platform and show as Unknown." (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) "Remove Input Mapping:" "1. Select the desired action by generating a currently defined input for a given action." "(Example: Press the key '1' to select the Fire action)" "2. Select a mapped input for the selected action." "(Example: Press the key '1' to select the '1' key input for the selected Fire action)" "3. Press the Delete Key."))
    
    (JR.set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_colorFillPaintable this (JR.send (ColorFillPaintableFactory.jm_getInstance_0) jm_getInstance_2 (JR.send _allBinaryGameLayerManager jm_getBackgroundBasicColor_0) #f)))))
(define (GameInputMappingInstructionsCanvas.jnew_2 _commandListener _allBinaryGameLayerManager)
  (JR.clinitChain GameCommandCanvas%)
  (define this (new GameInputMappingInstructionsCanvas% [jclass "GameInputMappingInstructionsCanvas"]))
  (GameInputMappingInstructionsCanvas.jinit_2 this _commandListener _allBinaryGameLayerManager)
  this)



