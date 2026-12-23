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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/awt/GridLayout.rkt"
  "../../../../../../../../../../java/awt/Panel.rkt"
  "../../../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../../../java/awt/event/ActionListener.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define RemoveActionScriptItemJPanel%
  (class Panel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel")
    (field [f_logUtil JR.null])
    (field [f_genericProfileActionJPanel JR.null])
    (field [f_profileActionScriptConditionInterface JR.null])
    (field [f_removeJButton JR.null])
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_removeJButton this (JButton.jnew_0))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_0))
        (JR.send (JR.get-field f_removeJButton this) jm_setText_1 "Remove")
        (JR.send (JR.get-field f_removeJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_removeJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_removeJButton this)))))
    (define/public (jm_removeJButtonActionPerformed_1 _evt)
    (let ([_genericProfileAction JR.null])
      (let/ec jreturn
        (set! _genericProfileAction (JR.send (JR.get-field f_genericProfileActionJPanel this) jm_getGenericProfileAction_0))
        (when (JR.null? _genericProfileAction)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "GenericProfileAction was null" this "removeJButtonActionPerformed")
            (jreturn (void))))
        (JR.send (JR.send _genericProfileAction jm_getGenericProfileActionScript_0) jm_removeCondition_1 (JR.get-field f_profileActionScriptConditionInterface this))
        (JR.send (JR.get-field f_genericProfileActionJPanel this) jm_updateProfileActionUI_0))))))
(define (RemoveActionScriptItemJPanel.jclassValue) RemoveActionScriptItemJPanel%)
(JR.registerType "RemoveActionScriptItemJPanel" RemoveActionScriptItemJPanel%)

(define (RemoveActionScriptItemJPanel.jinit_2 this _genericProfileActionJPanel _profileActionScriptConditionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_genericProfileActionJPanel this _genericProfileActionJPanel)
        (JR.set-field! f_profileActionScriptConditionInterface this _profileActionScriptConditionInterface))))
(define (RemoveActionScriptItemJPanel.jnew_2 _genericProfileActionJPanel _profileActionScriptConditionInterface)
  (define this (new RemoveActionScriptItemJPanel% [jclass "RemoveActionScriptItemJPanel"]))
  (RemoveActionScriptItemJPanel.jinit_2 this _genericProfileActionJPanel _profileActionScriptConditionInterface)
  this)



