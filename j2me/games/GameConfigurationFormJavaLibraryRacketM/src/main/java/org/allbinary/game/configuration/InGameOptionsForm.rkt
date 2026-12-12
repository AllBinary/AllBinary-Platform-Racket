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
;; package org.allbinary.game.configuration

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/displayable/screen/CommandForm.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Choice.rkt" (Choice.jstatic_EXCLUSIVE Choice.jstatic_MULTIPLE)])
(lazy-require ["../../../../javax/microedition/lcdui/Command.rkt" (Command.jnew_4 Command.jstatic_SCREEN)])
(lazy-require ["../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFormUtil.rkt" (GameFeatureFormUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/InGameFeatureChoiceGroups.rkt" (InGameFeatureChoiceGroups.jm_getExclusiveInstance_0 InGameFeatureChoiceGroups.jm_getMultipleInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/displayable/screen/CommandForm.rkt"))

(define InGameOptionsForm%
  (class CommandForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.InGameOptionsForm")
    (define/override (jm_initCommands_1 _cmdListener)
    (let ()
      (let/ec jreturn
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS (GameCommandsFactory.jm_getInstance_0)))
        (JR.send this jm_addCommand_1 (InGameOptionsForm.jstatic_DEFAULT))
        (JR.send this jm_setCommandListener_1 _cmdListener))))))
(define (InGameOptionsForm.jclassValue) InGameOptionsForm%)
(JR.registerType "InGameOptionsForm" InGameOptionsForm%)

(JR.registerClass! InGameOptionsForm% CommandForm% #f)

(define InGameOptionsForm.jcell_DISPLAY 'jnone)
(define (InGameOptionsForm.jstatic_DISPLAY)
  (JR.clinitChain CommandForm%)
  (when (eq? InGameOptionsForm.jcell_DISPLAY 'jnone) (set! InGameOptionsForm.jcell_DISPLAY (Command.jnew_4 "Options In Game" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1)))
  InGameOptionsForm.jcell_DISPLAY)
(define (InGameOptionsForm.jsetstatic_DISPLAY value)
  (JR.clinitChain CommandForm%) (set! InGameOptionsForm.jcell_DISPLAY value))

(define InGameOptionsForm.jcell_SAVE 'jnone)
(define (InGameOptionsForm.jstatic_SAVE)
  (JR.clinitChain CommandForm%)
  (when (eq? InGameOptionsForm.jcell_SAVE 'jnone) (set! InGameOptionsForm.jcell_SAVE (Command.jnew_4 "Save" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1)))
  InGameOptionsForm.jcell_SAVE)
(define (InGameOptionsForm.jsetstatic_SAVE value)
  (JR.clinitChain CommandForm%) (set! InGameOptionsForm.jcell_SAVE value))

(define InGameOptionsForm.jcell_DEFAULT 'jnone)
(define (InGameOptionsForm.jstatic_DEFAULT)
  (JR.clinitChain CommandForm%)
  (when (eq? InGameOptionsForm.jcell_DEFAULT 'jnone) (set! InGameOptionsForm.jcell_DEFAULT (Command.jnew_4 "Default" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1)))
  InGameOptionsForm.jcell_DEFAULT)
(define (InGameOptionsForm.jsetstatic_DEFAULT value)
  (JR.clinitChain CommandForm%) (set! InGameOptionsForm.jcell_DEFAULT value))

(define (InGameOptionsForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (CommandForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
    (let ([_gameFeatureFormUtil JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _gameFeatureFormUtil (GameFeatureFormUtil.jm_getInstance_0))
        (JR.send _gameFeatureFormUtil jm_addChoiceGroup_3 this (JR.send (InGameFeatureChoiceGroups.jm_getExclusiveInstance_0) jm_get_0) (Choice.jstatic_EXCLUSIVE))
        (JR.send _gameFeatureFormUtil jm_addChoiceGroup_3 this (JR.send (InGameFeatureChoiceGroups.jm_getMultipleInstance_0) jm_get_0) (Choice.jstatic_MULTIPLE))
        (JR.send this jm_initCommands_1 _commandListener))))
(define (InGameOptionsForm.jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (JR.clinitChain CommandForm%)
  (define this (new InGameOptionsForm% [jclass "InGameOptionsForm"]))
  (InGameOptionsForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  this)



