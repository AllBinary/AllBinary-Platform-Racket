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
  "../../../../org/allbinary/graphics/displayable/screen/CommandForm.rkt"
  "../../../../java/lang/Long.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/TextField.rkt" (TextField.jnew_4 TextField.jstatic_ANY)])
(lazy-require ["../../../../org/allbinary/MIDPUtil.rkt" (MIDPUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/ABSystemWrapper.rkt" (ABSystemWrapper.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/displayable/screen/CommandForm.rkt"))

(define SaveGameForm%
  (class CommandForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.SaveGameForm")
    (field [f_meUtil JR.null])
    (define/override (jm_initCommands_1 _cmdListener)
    (let ([_gameCommandsFactory JR.null])
      (let/ec jreturn
        (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (JR.get-field f_SAVE _gameCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS _gameCommandsFactory))
        (JR.send this jm_setCommandListener_1 _cmdListener))))))
(define (SaveGameForm.jclassValue) SaveGameForm%)
(JR.registerType "SaveGameForm" SaveGameForm%)

(JR.registerClass! SaveGameForm% CommandForm% #f)

(define SaveGameForm.jcell_FORM 'jnone)
(define (SaveGameForm.jstatic_FORM)
  (JR.clinitChain CommandForm%)
  (when (eq? SaveGameForm.jcell_FORM 'jnone) (set! SaveGameForm.jcell_FORM (CommandForm.jm_getNullCommandForm_0)))
  SaveGameForm.jcell_FORM)
(define (SaveGameForm.jsetstatic_FORM value)
  (JR.clinitChain CommandForm%) (set! SaveGameForm.jcell_FORM value))

(define (SaveGameForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (CommandForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
    (JR.set-field! f_meUtil this (MIDPUtil.jm_getInstance_0))
    (let ([_timeString JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _timeString (JR.str (JR.send (ABSystemWrapper.jm_getInstance_0) jm_currentTimeMillis_0)))
        (JR.send (JR.get-field f_meUtil this) jm_appendItem_2 this (TextField.jnew_4 "Name: " _timeString 30 (TextField.jstatic_ANY)))
        (JR.send this jm_initCommands_1 _commandListener))))
(define (SaveGameForm.jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (JR.clinitChain CommandForm%)
  (define this (new SaveGameForm% [jclass "SaveGameForm"]))
  (SaveGameForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  this)

(define (SaveGameForm.jm_createForm_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (JR.clinitChain CommandForm%)
    (let ()
      (let/ec jreturn
        (set! SaveGameForm.jcell_FORM (SaveGameForm.jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor))
        (jreturn (SaveGameForm.jstatic_FORM)))))

(define (SaveGameForm.jm_getInstance_0)
  (JR.clinitChain CommandForm%)
    (let ()
      (let/ec jreturn
        (jreturn (SaveGameForm.jstatic_FORM)))))



