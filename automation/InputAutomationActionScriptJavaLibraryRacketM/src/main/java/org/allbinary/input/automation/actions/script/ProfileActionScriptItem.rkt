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
;; package org.allbinary.input.automation.actions.script

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../java/lang/Long.rkt"
  "./ProfileActionScriptItemInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ProfileActionScriptItemInterface.rkt"))

(define ProfileActionScriptItem%
  (class DefaultMutableTreeNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.ProfileActionScriptItem")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_jPopupMenu JR.null])
    (define/public (jm_init_0)
    (let ([_jMenuItemEdit JR.null][_jMenuItemDelete JR.null])
      (let/ec jreturn
        (JR.send this jm_setJPopupMenu_1 (JPopupMenu.jnew_0))
        (set! _jMenuItemEdit (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_EDIT)))
        (set! _jMenuItemDelete (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_DELETE)))
        (JR.send _jMenuItemEdit jm_addActionListener_1 this)
        (JR.send _jMenuItemDelete jm_addActionListener_1 this)
        (JR.send (JR.send this jm_getJPopupMenu_0) jm_add_1 _jMenuItemEdit)
        (JR.send (JR.send this jm_getJPopupMenu_0) jm_add_1 _jMenuItemDelete))))
    (define/public (jm_process_1 _frame)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getJPopupMenu_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jPopupMenu this)))))
    (define/public (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_actionPerformed_1 _actionEvent)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.send (JR.send _actionEvent jm_getActionCommand_0) jm_compareTo_1 (ProfileActionScriptItem.jstatic_EDIT)) 0)
            (begin
            (JR.send this jm_showDialog_0))))))
    (define/public (jm_setJPopupMenu_1 _jPopupMenu)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jPopupMenu this _jPopupMenu))))))
(define (ProfileActionScriptItem.jclassValue) ProfileActionScriptItem%)
(JR.registerType "ProfileActionScriptItem" ProfileActionScriptItem%)

(define ProfileActionScriptItem.jcell_EDIT 'jnone)
(define (ProfileActionScriptItem.jstatic_EDIT)
  (when (eq? ProfileActionScriptItem.jcell_EDIT 'jnone) (set! ProfileActionScriptItem.jcell_EDIT "Edit"))
  ProfileActionScriptItem.jcell_EDIT)
(define (ProfileActionScriptItem.jsetstatic_EDIT value) (set! ProfileActionScriptItem.jcell_EDIT value))

(define ProfileActionScriptItem.jcell_DELETE 'jnone)
(define (ProfileActionScriptItem.jstatic_DELETE)
  (when (eq? ProfileActionScriptItem.jcell_DELETE 'jnone) (set! ProfileActionScriptItem.jcell_DELETE "Delete"))
  ProfileActionScriptItem.jcell_DELETE)
(define (ProfileActionScriptItem.jsetstatic_DELETE value) (set! ProfileActionScriptItem.jcell_DELETE value))

(define ProfileActionScriptItem.jcell_NEW_CONDITION 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_CONDITION)
  (when (eq? ProfileActionScriptItem.jcell_NEW_CONDITION 'jnone) (set! ProfileActionScriptItem.jcell_NEW_CONDITION "New Condition"))
  ProfileActionScriptItem.jcell_NEW_CONDITION)
(define (ProfileActionScriptItem.jsetstatic_NEW_CONDITION value) (set! ProfileActionScriptItem.jcell_NEW_CONDITION value))

(define ProfileActionScriptItem.jcell_NEW_INPUT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_INPUT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_INPUT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_INPUT "New Input"))
  ProfileActionScriptItem.jcell_NEW_INPUT)
(define (ProfileActionScriptItem.jsetstatic_NEW_INPUT value) (set! ProfileActionScriptItem.jcell_NEW_INPUT value))

(define ProfileActionScriptItem.jcell_NEW_OUTPUT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_OUTPUT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_OUTPUT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_OUTPUT "New Output"))
  ProfileActionScriptItem.jcell_NEW_OUTPUT)
(define (ProfileActionScriptItem.jsetstatic_NEW_OUTPUT value) (set! ProfileActionScriptItem.jcell_NEW_OUTPUT value))

(define ProfileActionScriptItem.jcell_NEW_COLOR_AT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_COLOR_AT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_COLOR_AT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_COLOR_AT "Color At"))
  ProfileActionScriptItem.jcell_NEW_COLOR_AT)
(define (ProfileActionScriptItem.jsetstatic_NEW_COLOR_AT value) (set! ProfileActionScriptItem.jcell_NEW_COLOR_AT value))

(define ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL)
  (when (eq? ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL 'jnone) (set! ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL "Time Interval"))
  ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL)
(define (ProfileActionScriptItem.jsetstatic_NEW_TIME_INTERVAL value) (set! ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL value))

(define ProfileActionScriptItem.jcell_NEW_ALWAYS 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_ALWAYS)
  (when (eq? ProfileActionScriptItem.jcell_NEW_ALWAYS 'jnone) (set! ProfileActionScriptItem.jcell_NEW_ALWAYS "Always On/Off"))
  ProfileActionScriptItem.jcell_NEW_ALWAYS)
(define (ProfileActionScriptItem.jsetstatic_NEW_ALWAYS value) (set! ProfileActionScriptItem.jcell_NEW_ALWAYS value))

(define ProfileActionScriptItem.jcell_NEW_KEY_INPUT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_KEY_INPUT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_KEY_INPUT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_KEY_INPUT "Key"))
  ProfileActionScriptItem.jcell_NEW_KEY_INPUT)
(define (ProfileActionScriptItem.jsetstatic_NEW_KEY_INPUT value) (set! ProfileActionScriptItem.jcell_NEW_KEY_INPUT value))

(define ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT "Mouse"))
  ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT)
(define (ProfileActionScriptItem.jsetstatic_NEW_MOUSE_INPUT value) (set! ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT value))

(define ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT "Joystick"))
  ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT)
(define (ProfileActionScriptItem.jsetstatic_NEW_JOYSTICK_INPUT value) (set! ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT value))

(define ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT 'jnone)
(define (ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT)
  (when (eq? ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT 'jnone) (set! ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT "Image"))
  ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT)
(define (ProfileActionScriptItem.jsetstatic_NEW_IMAGE_OUTPUT value) (set! ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT value))

(define (ProfileActionScriptItem.jinit_2 this _label _node)
  (JR.superInit this 'jsuper_1 _label)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Label: " _label) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (ProfileActionScriptItem.jnew_2 _label _node)
  (define this (new ProfileActionScriptItem% [jclass "ProfileActionScriptItem"]))
  (ProfileActionScriptItem.jinit_2 this _label _node)
  this)

(define (ProfileActionScriptItem.jinit_1 this _label)
  (JR.superInit this 'jsuper_1 _label)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Label: " _label) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (ProfileActionScriptItem.jnew_1 _label)
  (define this (new ProfileActionScriptItem% [jclass "ProfileActionScriptItem"]))
  (ProfileActionScriptItem.jinit_1 this _label)
  this)



