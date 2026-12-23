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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../java/awt/Insets.rkt"
  "../../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/input/KeySingletonFactory.rkt" (KeySingletonFactory.jm_getHashtable_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/InputRobot.rkt" (InputRobot.jstatic_NAME)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/TempInputRobotNames.rkt" (TempInputRobotNames.jstatic_DX_NAME)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./KeyNameDefaultComboBoxModelFactory.rkt" (KeyNameDefaultComboBoxModelFactory.jm_getInstance_0)])
(lazy-require ["./KeyCharDefaultComboBoxModelFactory.rkt" (KeyCharDefaultComboBoxModelFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define KeyboardActionScriptInputJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_keyActionScriptInputInterface JR.null])
    (field [f_addKeyJLabel JR.null])
    (field [f_delayBetweenJLabel JR.null])
    (field [f_delayJTextField JR.null])
    (field [f_holdTimeJLabel JR.null])
    (field [f_inputAutomationTypeJComboBox JR.null])
    (field [f_inputTypeJLabel JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_keyActionJButton JR.null])
    (field [f_keyActionJDialog JR.null])
    (field [f_keyIntegerJComboBox JR.null])
    (field [f_keyNameJComboBox JR.null])
    (field [f_normalJRadioButton JR.null])
    (field [f_okJButton JR.null])
    (field [f_pressJRadioButton JR.null])
    (field [f_releaseJRadioButton JR.null])
    (field [f_sequenceJRadioButton JR.null])
    (field [f_simultaneousJRadioButton JR.null])
    (field [f_testJLabel JR.null])
    (field [f_textJTextField JR.null])
    (field [f_timeJTextField JR.null])
    (field [f_titleJLabel JR.null])
    (define/public (jm_set_0)
    (let ([_inputTypeComboBoxModel JR.null])
      (let/ec jreturn
        (set! _inputTypeComboBoxModel (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_getModel_0))
        (JR.send _inputTypeComboBoxModel jm_setSelectedItem_1 (JR.send (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_getInputRobotInterface_0) jm_getName_0))
        (JR.send (JR.get-field f_textJTextField this) jm_setText_1 (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_getText_0))
        (JR.send (JR.get-field f_delayJTextField this) jm_setText_1 (JR.str (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_getDelayBetweenKeys_0)))
        (JR.send (JR.get-field f_timeJTextField this) jm_setText_1 (JR.str (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_getTime_0)))
        (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_log_0))))
    (define/public (jm_updateInputType_0)
    (let ([_comboBoxModel JR.null][_selectedItem JR.null])
      (let/ec jreturn
        (set! _comboBoxModel (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_getModel_0))
        (set! _selectedItem (JR.send _comboBoxModel jm_getSelectedItem_0))
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _selectedItem))
            (begin
            (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setInputRobotInterface_1 (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_1 _selectedItem)))))))
    (define/public (jm_getSelectedKey_0)
    (let ([_comboBoxModel JR.null][_selectedItem JR.null])
      (let/ec jreturn
        (set! _comboBoxModel (JR.send (JR.get-field f_keyNameJComboBox this) jm_getModel_0))
        (set! _selectedItem (JR.send _comboBoxModel jm_getSelectedItem_0))
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _selectedItem))
            (begin
            (jreturn (JR.send (KeySingletonFactory.jm_getHashtable_0) jm_get_1 _selectedItem))))
        (jreturn JR.null))))
    (define/public (jm_updateKeys_0)
    (let ([_text JR.null])
      (let/ec jreturn
        (set! _text (JR.send (JR.get-field f_textJTextField this) jm_getText_0))
        (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setText_1 _text))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateInputType_0)
        (JR.send this jm_updateKeys_0)
        (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setTime_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.get-field f_timeJTextField this) jm_getText_0)) 'jm_intValue_0))
        (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_log_0))))
    (define/public (jm_getKeyActionJDialog_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_keyActionJDialog this)))))
    (define/public (jm_setKeyActionJDialog_1 _keyActionJDialog)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_keyActionJDialog this _keyActionJDialog))))
    (define/public (jm_initComponents_0)
    (let ([_keyActionJDialogLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_keyActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_addKeyJLabel this (JLabel.jnew_0))
        (JR.set-field! f_keyNameJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_timeJTextField this (JTextField.jnew_0))
        (JR.set-field! f_holdTimeJLabel this (JLabel.jnew_0))
        (JR.set-field! f_inputAutomationTypeJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_inputTypeJLabel this (JLabel.jnew_0))
        (JR.set-field! f_delayJTextField this (JTextField.jnew_0))
        (JR.set-field! f_delayBetweenJLabel this (JLabel.jnew_0))
        (JR.set-field! f_testJLabel this (JLabel.jnew_0))
        (JR.set-field! f_textJTextField this (JTextField.jnew_0))
        (JR.set-field! f_pressJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_releaseJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_normalJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_simultaneousJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_sequenceJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_jPanel1 this (JPanel.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_keyIntegerJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_keyActionJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_keyActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 255 280))
        (JR.send (JR.get-field f_titleJLabel this) jm_setHorizontalAlignment_1 (SwingConstants.jstatic_CENTER))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "Keyboard Input Options")
        (JR.send (JR.get-field f_addKeyJLabel this) jm_setText_1 "Add Key:")
        (JR.send (JR.get-field f_keyNameJComboBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_keyNameJComboBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_timeJTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_holdTimeJLabel this) jm_setText_1 "Hold Time (ms):")
        (JR.send (JR.get-field f_inputTypeJLabel this) jm_setText_1 "Input Type:")
        (JR.send (JR.get-field f_delayJTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_delayBetweenJLabel this) jm_setText_1 "Delay Between Keys (ms):")
        (JR.send (JR.get-field f_testJLabel this) jm_setText_1 "Text:")
        (JR.send (JR.get-field f_textJTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_pressJRadioButton this) jm_setText_1 "Press")
        (JR.send (JR.get-field f_pressJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_pressJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_pressJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_pressJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_releaseJRadioButton this) jm_setText_1 "Release")
        (JR.send (JR.get-field f_releaseJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_releaseJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_releaseJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_releaseJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_normalJRadioButton this) jm_setSelected_1 #t)
        (JR.send (JR.get-field f_normalJRadioButton this) jm_setText_1 "Normal")
        (JR.send (JR.get-field f_normalJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_normalJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_normalJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_normalJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_setSelected_1 #t)
        (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_setText_1 "Simultaneous")
        (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_simultaneousJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_sequenceJRadioButton this) jm_setText_1 "Sequence")
        (JR.send (JR.get-field f_sequenceJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_sequenceJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_sequenceJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_sequenceJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_setHorizontalTextPosition_1 (SwingConstants.jstatic_CENTER))
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jPanel1 this) jm_add_1 (JR.get-field f_okJButton this))
        (JR.send (JR.get-field f_keyIntegerJComboBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_keyIntegerJComboBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _keyActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_keyActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_keyActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _keyActionJDialogLayout)
        (JR.send _keyActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) #f) jm_addComponent_4 (JR.get-field f_addKeyJLabel this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_inputTypeJLabel this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_inputAutomationTypeJComboBox this) 0 148 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_textJTextField this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 148 (Short.jstatic_MAX_VALUE)) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_keyNameJComboBox this) 0 101 (Short.jstatic_MAX_VALUE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_keyIntegerJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE))))) jm_addComponent_4 (JR.get-field f_testJLabel this) (GroupLayout.jstatic_PREFERRED_SIZE) 60 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_normalJRadioButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_pressJRadioButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_releaseJRadioButton this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 48 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_holdTimeJLabel this)) jm_addGap_3 22 22 22) jm_addComponent_4 (JR.get-field f_timeJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 113 (Short.jstatic_MAX_VALUE))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_delayBetweenJLabel this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 15 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_delayJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 68 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_simultaneousJRadioButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_sequenceJRadioButton this)))) jm_addContainerGap_0)) jm_addComponent_5 (JR.get-field f_titleJLabel this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)))
        (JR.send _keyActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_inputTypeJLabel this)) jm_addComponent_4 (JR.get-field f_inputAutomationTypeJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_addKeyJLabel this)) jm_addComponent_4 (JR.get-field f_keyIntegerJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_keyNameJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_testJLabel this)) jm_addComponent_4 (JR.get-field f_textJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_pressJRadioButton this)) jm_addComponent_1 (JR.get-field f_normalJRadioButton this)) jm_addComponent_1 (JR.get-field f_releaseJRadioButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_holdTimeJLabel this)) jm_addComponent_4 (JR.get-field f_timeJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_delayBetweenJLabel this)) jm_addComponent_4 (JR.get-field f_delayJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _keyActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_simultaneousJRadioButton this)) jm_addComponent_1 (JR.get-field f_sequenceJRadioButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_0)))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 100 0))
        (JR.send (JR.get-field f_keyActionJButton this) jm_setText_1 "Edit")
        (JR.send (JR.get-field f_keyActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_keyActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Key:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 49 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_keyActionJButton this))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_keyActionJButton this)))))))
    (define/public (jm_prependText_1 _integer)
    (let ([_newKey JR.null])
      (let/ec jreturn
        (when (not (JR.null? _integer))
            (begin
            (set! _newKey (JR.concat (JR.concat "&#" (JR.str _integer)) ";"))
            (JR.send (JR.get-field f_textJTextField this) jm_setText_1 (JR.concat _newKey (JR.send (JR.get-field f_textJTextField this) jm_getText_0))))))))
    (define/public (jm_keyIntegerJComboBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_keyIntegerJComboBox this) jm_getSelectedIndex_0)
        (JR.send (JR.get-field f_keyNameJComboBox this) jm_setSelectedIndex_1 (JR.send (JR.get-field f_keyIntegerJComboBox this) jm_getSelectedIndex_0)))))
    (define/public (jm_sequenceJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_sequenceJRadioButton this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_delayJTextField this) jm_setText_1 (JR.get-field f_ONE (CommonPhoneStrings.jm_getInstance_0)))
            (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_setSelected_1 #f))))))
    (define/public (jm_simultaneousJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_simultaneousJRadioButton this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_delayJTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
            (JR.send (JR.get-field f_sequenceJRadioButton this) jm_setSelected_1 #f))))))
    (define/public (jm_keyNameJComboBoxActionPerformed_1 _evt)
    (let ([_integer JR.null])
      (let/ec jreturn
        (set! _integer (JR.send this jm_getSelectedKey_0))
        (JR.send this jm_prependText_1 _integer)
        (JR.send (JR.get-field f_keyIntegerJComboBox this) jm_setSelectedIndex_1 (JR.send (JR.get-field f_keyNameJComboBox this) jm_getSelectedIndex_0)))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "okButtonActionPerformed" _e)))])
            (JR.send this jm_update_0)
            (JR.send (JR.send this jm_getKeyActionJDialog_0) jm_setVisible_1 #f)))))
    (define/public (jm_keyActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getKeyActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_normalJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_normalJRadioButton this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setNormal_0)
            (JR.send (JR.get-field f_pressJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_releaseJRadioButton this) jm_setSelected_1 #f))))))
    (define/public (jm_releaseJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_releaseJRadioButton this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setRelease_1 #t)
            (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setPress_1 #f)
            (JR.send (JR.get-field f_pressJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_normalJRadioButton this) jm_setSelected_1 #f))))))
    (define/public (jm_pressJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_pressJRadioButton this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setPress_1 #t)
            (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_setRelease_1 #f)
            (JR.send (JR.get-field f_releaseJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_normalJRadioButton this) jm_setSelected_1 #f))))))))
(define (KeyboardActionScriptInputJPanel.jclassValue) KeyboardActionScriptInputJPanel%)
(JR.registerType "KeyboardActionScriptInputJPanel" KeyboardActionScriptInputJPanel%)

(define (KeyboardActionScriptInputJPanel.jinit_1 this _keyActionScriptInputInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_defaultComboBoxModel JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_keyActionScriptInputInterface this _keyActionScriptInputInterface)
        (set! _defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (JR.send _defaultComboBoxModel jm_addElement_1 (TempInputRobotNames.jstatic_DX_NAME))
        (JR.send _defaultComboBoxModel jm_addElement_1 (InputRobot.jstatic_NAME))
        (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_setModel_1 _defaultComboBoxModel)
        (JR.send (JR.get-field f_keyNameJComboBox this) jm_setModel_1 (KeyNameDefaultComboBoxModelFactory.jm_getInstance_0))
        (JR.send (JR.get-field f_keyIntegerJComboBox this) jm_setModel_1 (KeyCharDefaultComboBoxModelFactory.jm_getInstance_0))
        (if (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_isNormal_0)
            (begin
            (JR.send (JR.get-field f_normalJRadioButton this) jm_setSelected_1 #t)
            (JR.send (JR.get-field f_pressJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_releaseJRadioButton this) jm_setSelected_1 #f))
            (if (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_isPress_0)
            (begin
            (JR.send (JR.get-field f_normalJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_pressJRadioButton this) jm_setSelected_1 #t)
            (JR.send (JR.get-field f_releaseJRadioButton this) jm_setSelected_1 #f))
            (when (JR.send (JR.get-field f_keyActionScriptInputInterface this) jm_isRelease_0)
            (begin
            (JR.send (JR.get-field f_normalJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_pressJRadioButton this) jm_setSelected_1 #f)
            (JR.send (JR.get-field f_releaseJRadioButton this) jm_setSelected_1 #t)))))
        (JR.send this jm_set_0))))
(define (KeyboardActionScriptInputJPanel.jnew_1 _keyActionScriptInputInterface)
  (define this (new KeyboardActionScriptInputJPanel% [jclass "KeyboardActionScriptInputJPanel"]))
  (KeyboardActionScriptInputJPanel.jinit_1 this _keyActionScriptInputInterface)
  this)



