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
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Choice.rkt" (Choice.jstatic_EXCLUSIVE)])
(lazy-require ["../../../../javax/microedition/lcdui/ChoiceGroup.rkt" (ChoiceGroup.jnew_4)])
(lazy-require ["../../../../javax/microedition/lcdui/Item.rkt" (Item.jstatic_PLAIN)])
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE_ARRAY NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../javax/microedition/lcdui/StringItem.rkt" (StringItem.jnew_3)])
(lazy-require ["../../../../org/allbinary/MIDPUtil.rkt" (MIDPUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/GamePersistanceSingleton.rkt" (GamePersistanceSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/displayable/screen/CommandForm.rkt"))

(define LoadGameForm%
  (class CommandForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.LoadGameForm")
    (field [f_meUtil JR.null])
    (field [f_areChoices #f])
    (define/override (jm_initCommands_1 _cmdListener)
    (let ([_gameCommandsFactory JR.null])
      (let/ec jreturn
        (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (JR.send this jm_removeAllCommands_0)
        (JR.send this jm_addCommand_1 (JR.get-field f_LOAD_FILE _gameCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_DELETE_FILE _gameCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_CLOSE_AND_SHOW_GAME_CANVAS _gameCommandsFactory))
        (JR.send this jm_setCommandListener_1 _cmdListener))))
    (define/override (jm_update_0)
    (let ([_list JR.null])
      (let/ec jreturn
        (set! _list (JR.send (GamePersistanceSingleton.jm_getInstance_0) jm_getIds_0))
        (JR.send this jm_deleteAll_0)
        (if (> (JR.send _list jm_size_0) 0)
            (begin
            (JR.send this jm_add_3 _list "Select A Saved Game" (Choice.jstatic_EXCLUSIVE))
            (JR.set-field! f_areChoices this #t))
            (begin
            (JR.send (JR.get-field f_meUtil this) jm_appendItem_2 this (StringItem.jnew_3 "No Saved Games" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Item.jstatic_PLAIN)))
            (JR.set-field! f_areChoices this #f)))
        (super jm_update_0))))
    (define/public (jm_add_3 _list _name _option)
    (let ([_choiceGroup JR.null])
      (let/ec jreturn
        (set! _choiceGroup (JR.send this jm_getChoiceGroup_3 _list _name _option))
        (when (> (JR.send _list jm_size_0) 0)
            (begin
            (JR.send _choiceGroup jm_setSelectedIndex_2 0 #t)))
        (JR.send (JR.get-field f_meUtil this) jm_appendItem_2 this _choiceGroup))))
    (define/public (jm_getChoiceGroup_3 _list _name _option)
    (let ([_METHOD_NAME JR.null][_ADDING_CHOICE JR.null][_choiceGroup JR.null][_size JR.null][_anyType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _METHOD_NAME "getChoiceGroup")
        (set! _ADDING_CHOICE "Adding Choice: ")
        (set! _choiceGroup (ChoiceGroup.jnew_4 _name _option (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0) (NullImage.jstatic_NULL_IMAGE_ARRAY)))
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (vector-ref (JR.get-field f_objectArray _list) _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _ADDING_CHOICE) jm_append_1 (JR.toString _anyType)) jm_toString_0) this _METHOD_NAME)
            (JR.send _choiceGroup jm_append_2 (JR.toString _anyType) (NullImage.jstatic_NULL_IMAGE)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _choiceGroup))))
    (define/public (jm_getSelectedId_0)
    (let ([_choiceGroup JR.null])
      (let/ec jreturn
        (if (JR.get-field f_areChoices this)
            (begin
            (set! _choiceGroup (JR.send this jm_get_1 0))
            (jreturn (JR.send _choiceGroup jm_getSelectedIndex_0)))
            (begin
            (jreturn (JR.i32 (- 1))))))))
    (define/public (jm_getSelectedText_0)
    (let ([_choiceGroup JR.null][_value JR.null])
      (let/ec jreturn
        (if (JR.get-field f_areChoices this)
            (begin
            (set! _choiceGroup (JR.send this jm_get_1 0))
            (set! _value (JR.valueCall (Integer.jm_valueOf_1 (JR.send _choiceGroup jm_getString_1 (JR.send _choiceGroup jm_getSelectedIndex_0))) 'jm_intValue_0))
            (jreturn _value))
            (begin
            (jreturn (JR.i32 (- 1))))))))))
(define (LoadGameForm.jclassValue) LoadGameForm%)
(JR.registerType "LoadGameForm" LoadGameForm%)

(JR.registerClass! LoadGameForm% CommandForm% #f)

(define (LoadGameForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (CommandForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
    (set-field! f_meUtil this (MIDPUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_update_0)
        (JR.send this jm_initCommands_1 _commandListener))))
(define (LoadGameForm.jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  (JR.clinitChain CommandForm%)
  (define this (new LoadGameForm% [jclass "LoadGameForm"]))
  (LoadGameForm.jinit_4 this _commandListener _title _backgrounBasicColor _foregroundBasicColor)
  this)



