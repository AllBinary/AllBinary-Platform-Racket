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
;; package org.allbinary.game.displayable.screen

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/form/item/CustomTextBox.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Command.rkt" (Command.jnew_4 Command.jstatic_SCREEN)])
(lazy-require ["../../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getDefaultFont_0)])
(lazy-require ["../../../../../javax/microedition/lcdui/TextField.rkt" (TextField.jstatic_ANY)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/SimpleTextPaintable.rkt" (SimpleTextPaintable.jnew_2)])
(lazy-require ["../../../../../org/allbinary/input/event/VirtualKeyboardEventHandler.rkt" (VirtualKeyboardEventHandler.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/form/item/CustomTextBox.rkt"))

(define LicenseRegistrationTextBox%
  (class CustomTextBox%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.screen.LicenseRegistrationTextBox")
    (field [f_pleaseWaitPaintable JR.null])
    (field [f_paintable JR.null])
    (define/override (jm_initCommands_1 _cmdListener)
    (let ()
      (let/ec jreturn
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS (GameCommandsFactory.jm_getInstance_0)))
        (JR.send this jm_addCommand_1 (JR.get-field f_TOGGLE_KEYBOARD (GameCommandsFactory.jm_getInstance_0)))
        (JR.send this jm_addCommand_1 (LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND))
        (JR.send this jm_setCommandListener_1 _cmdListener))))
    (define/override (jm_open_0)
    (let ([_virtualKeyboardEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "open" _e)))])
            (set! _virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
            (JR.send _virtualKeyboardEventHandler jm_fireEvent_1 (JR.get-field f_SHOW_EVENT _virtualKeyboardEventHandler)))
        (super jm_open_0)
        (JR.set-field! f_paintable this (NullPaintable.jm_getInstance_0))
        (JR.send this jm_repaint_0))))
    (define/override (jm_close_0)
    (let ([_virtualKeyboardEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "open" _e)))])
            (set! _virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
            (JR.send _virtualKeyboardEventHandler jm_fireEvent_1 (JR.get-field f_HIDE_EVENT _virtualKeyboardEventHandler)))
        (JR.set-field! f_paintable this (JR.get-field f_pleaseWaitPaintable this))
        (JR.send this jm_repaint_0)
        (super jm_close_0))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (JR.send (JR.get-field f_paintable this) jm_paint_1 _graphics))))
    (define/override (jm_submit_0)
    (let ([_commandListener JR.null])
      (let/ec jreturn
        (set! _commandListener (JR.send this jm_getCustomCommandListener_0))
        (JR.send _commandListener jm_commandAction_2 (LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND) this))))))
(define (LicenseRegistrationTextBox.jclassValue) LicenseRegistrationTextBox%)
(JR.registerType "LicenseRegistrationTextBox" LicenseRegistrationTextBox%)

(JR.registerClass! LicenseRegistrationTextBox% CustomTextBox% #f)

(define LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND 'jnone)
(define (LicenseRegistrationTextBox.jstatic_DISPLAY_COMMAND)
  (JR.clinitChain CustomTextBox%)
  (when (eq? LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND 'jnone) (set! LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND (Command.jnew_4 "Register" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 3)))
  LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND)
(define (LicenseRegistrationTextBox.jsetstatic_DISPLAY_COMMAND value)
  (JR.clinitChain CustomTextBox%) (set! LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND value))

(define LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND 'jnone)
(define (LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND)
  (JR.clinitChain CustomTextBox%)
  (when (eq? LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND 'jnone) (set! LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND (Command.jnew_4 "Submit" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 3)))
  LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND)
(define (LicenseRegistrationTextBox.jsetstatic_SUBMIT_COMMAND value)
  (JR.clinitChain CustomTextBox%) (set! LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND value))

(define (LicenseRegistrationTextBox.jinit_3 this _cmdListener _backgrounBasicColor _foregroundBasicColor)
  (CustomTextBox.jinit_8 this _cmdListener "Enter Registration Code:" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) 60 (TextField.jstatic_ANY) (Font.jm_getDefaultFont_0) _backgrounBasicColor _foregroundBasicColor)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_pleaseWaitPaintable this (SimpleTextPaintable.jnew_2 (JR.get-field f_PLEASE_WAIT (JR.get-field f_commonStrings this)) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))
    (set-field! f_paintable this (NullPaintable.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (LicenseRegistrationTextBox.jnew_3 _cmdListener _backgrounBasicColor _foregroundBasicColor)
  (JR.clinitChain CustomTextBox%)
  (define this (new LicenseRegistrationTextBox% [jclass "LicenseRegistrationTextBox"]))
  (LicenseRegistrationTextBox.jinit_3 this _cmdListener _backgrounBasicColor _foregroundBasicColor)
  this)



