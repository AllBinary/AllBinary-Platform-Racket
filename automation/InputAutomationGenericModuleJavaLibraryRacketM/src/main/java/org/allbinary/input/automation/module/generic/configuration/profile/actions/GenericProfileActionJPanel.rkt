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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/actions/script/JTreeInterfaceFactory.rkt" (JTreeInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptCondition.rkt" (AlwaysActionScriptCondition.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptCondition.rkt" (ColorAtActionScriptCondition.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptCondition.rkt" (TimeIntervalActionScriptCondition.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScriptJPanel.rkt" (GenericProfileActionScriptJPanel.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GenericProfileActionJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel")
    (field [f_logUtil JR.null])
    (field [f_genericProfileAction JR.null])
    (field [f_genericProfileActionScriptJPanel JR.null])
    (field [f_blankProfileActionScriptJPanel JR.null])
    (field [f_genericProfileActionScriptJScrollPane JR.null])
    (field [f_ifJLabel JR.null])
    (field [f_newAlwaysJButton JR.null])
    (field [f_newColorAtJButton JR.null])
    (field [f_newTimeIntervalJButton JR.null])
    (define/public (jm_updateProfileActionUI_0)
    (let ([_genericProfileActionScriptJPanel JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_blankProfileActionScriptJPanel this) jm_removeAll_0)
        (set! _genericProfileActionScriptJPanel (GenericProfileActionScriptJPanel.jnew_0))
        (JR.send (JTreeInterfaceFactory.jm_getInstance_0) jm_set_1 _genericProfileActionScriptJPanel)
        (JR.send this jm_setGenericProfileActionScriptJPanel_1 _genericProfileActionScriptJPanel)
        (JR.send (JR.send this jm_getGenericProfileActionScriptJPanel_0) jm_setGenericProfileActionScript_1 (JR.send (JR.send this jm_getGenericProfileAction_0) jm_getGenericProfileActionScript_0))
        (JR.send (JR.send this jm_getGenericProfileActionScriptJPanel_0) jm_updateJTree_0)
        (set! _layout (JR.send (JR.get-field f_blankProfileActionScriptJPanel this) jm_getLayout_0))
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 395 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.send this jm_getGenericProfileActionScriptJPanel_0) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 256 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.send this jm_getGenericProfileActionScriptJPanel_0) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Updated UI" this "updateUI"))))
    (define/public (jm_getGenericProfileAction_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileAction this)))))
    (define/public (jm_setGenericProfileAction_1 _genericProfileAction)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileAction this _genericProfileAction))))
    (define/public (jm_getGenericProfileActionScriptJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActionScriptJPanel this)))))
    (define/public (jm_setGenericProfileActionScriptJPanel_1 _genericProfileActionScriptJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionScriptJPanel this _genericProfileActionScriptJPanel))))
    (define/public (jm_initComponents_0)
    (let ([_blankProfileActionScriptJPanelLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionScriptJScrollPane this (JScrollPane.jnew_0))
        (JR.set-field! f_blankProfileActionScriptJPanel this (JPanel.jnew_0))
        (JR.set-field! f_ifJLabel this (JLabel.jnew_0))
        (JR.set-field! f_newColorAtJButton this (JButton.jnew_0))
        (JR.set-field! f_newTimeIntervalJButton this (JButton.jnew_0))
        (JR.set-field! f_newAlwaysJButton this (JButton.jnew_0))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 440 275))
        (JR.send this jm_setPreferredSize_1 (Dimension.jnew_2 440 275))
        (JR.send (JR.get-field f_genericProfileActionScriptJScrollPane this) jm_setPreferredSize_1 (Dimension.jnew_2 474 270))
        (JR.send (JR.get-field f_blankProfileActionScriptJPanel this) jm_setMinimumSize_1 (Dimension.jnew_2 400 200))
        (set! _blankProfileActionScriptJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_blankProfileActionScriptJPanel this)))
        (JR.send (JR.get-field f_blankProfileActionScriptJPanel this) jm_setLayout_1 _blankProfileActionScriptJPanelLayout)
        (JR.send _blankProfileActionScriptJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _blankProfileActionScriptJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 9996 (Short.jstatic_MAX_VALUE)))
        (JR.send _blankProfileActionScriptJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _blankProfileActionScriptJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 9967 (Short.jstatic_MAX_VALUE)))
        (JR.send (JR.get-field f_genericProfileActionScriptJScrollPane this) jm_setViewportView_1 (JR.get-field f_blankProfileActionScriptJPanel this))
        (JR.send (JR.get-field f_ifJLabel this) jm_setText_1 "Conditions:")
        (JR.send (JR.get-field f_newColorAtJButton this) jm_setText_1 "Color Range At")
        (JR.send (JR.get-field f_newColorAtJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_newColorAtJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_newTimeIntervalJButton this) jm_setText_1 "Time Interval")
        (JR.send (JR.get-field f_newTimeIntervalJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_newTimeIntervalJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_newAlwaysJButton this) jm_setText_1 "Always On/Off")
        (JR.send (JR.get-field f_newAlwaysJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_newAlwaysJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_ifJLabel this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_newColorAtJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_newTimeIntervalJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_newAlwaysJButton this)) jm_addContainerGap_2 61 (Short.jstatic_MAX_VALUE))) jm_addComponent_4 (JR.get-field f_genericProfileActionScriptJScrollPane this) (GroupLayout.jstatic_DEFAULT_SIZE) 440 (Short.jstatic_MAX_VALUE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_ifJLabel this) (GroupLayout.jstatic_PREFERRED_SIZE) 14 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_newColorAtJButton this)) jm_addComponent_1 (JR.get-field f_newTimeIntervalJButton this)) jm_addComponent_1 (JR.get-field f_newAlwaysJButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_genericProfileActionScriptJScrollPane this) (GroupLayout.jstatic_DEFAULT_SIZE) 246 (Short.jstatic_MAX_VALUE)))))))
    (define/public (jm_newTimeIntervalJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New Time Interval Action Condition" this "newTimeIntervalJButtonActionPerformed")
        (JR.send (JR.send (JR.send this jm_getGenericProfileAction_0) jm_getGenericProfileActionScript_0) jm_addCondition_1 (TimeIntervalActionScriptCondition.jnew_0))
        (JR.send this jm_updateProfileActionUI_0))))
    (define/public (jm_newAlwaysJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New EveryTime Action Condition" this "newEveryTimeJButtonActionPerformed")
        (JR.send (JR.send (JR.send this jm_getGenericProfileAction_0) jm_getGenericProfileActionScript_0) jm_addCondition_1 (AlwaysActionScriptCondition.jnew_0))
        (JR.send this jm_updateProfileActionUI_0))))
    (define/public (jm_newColorAtJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New Color At Action Condition" this "newColorAtJButtonActionPerformed")
        (JR.send (JR.send (JR.send this jm_getGenericProfileAction_0) jm_getGenericProfileActionScript_0) jm_addCondition_1 (ColorAtActionScriptCondition.jnew_0))
        (JR.send this jm_updateProfileActionUI_0))))))
(define (GenericProfileActionJPanel.jclassValue) GenericProfileActionJPanel%)
(JR.registerType "GenericProfileActionJPanel" GenericProfileActionJPanel%)

(define (GenericProfileActionJPanel.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (GenericProfileActionJPanel.jnew_0)
  (define this (new GenericProfileActionJPanel% [jclass "GenericProfileActionJPanel"]))
  (GenericProfileActionJPanel.jinit_0 this)
  this)



