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
  "../../../../../../../../../java/awt/event/InputEvent.rkt"
  "../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../java/awt/Insets.rkt"
  "../../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/InputRobot.rkt" (InputRobot.jstatic_NAME)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/robot/TempInputRobotNames.rkt" (TempInputRobotNames.jstatic_LOW_NAME TempInputRobotNames.jstatic_SYS_NAME)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define MouseActionScriptInputJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_mouseActionScriptInputInterface JR.null])
    (field [f_button1JCheckBox JR.null])
    (field [f_button2JCheckBox JR.null])
    (field [f_inputAutomationTypeJComboBox JR.null])
    (field [f_inputTypeJLabel JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jLabel4 JR.null])
    (field [f_jLabel5 JR.null])
    (field [f_jLabel6 JR.null])
    (field [f_mouseActionJButton JR.null])
    (field [f_mouseActionJDialog JR.null])
    (field [f_mouseDelayJTextField JR.null])
    (field [f_mouseXJTextField JR.null])
    (field [f_mouseYJTextField JR.null])
    (field [f_okJButton JR.null])
    (field [f_titleJLabel JR.null])
    (define/public (jm_set_0)
    (let ([_inputTypeComboBoxModel JR.null])
      (let/ec jreturn
        (set! _inputTypeComboBoxModel (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_getModel_0))
        (JR.send _inputTypeComboBoxModel jm_setSelectedItem_1 (JR.send (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getInputRobotInterface_0) jm_getName_0))
        (if (not (eq? (bitwise-and (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON1_MASK)) 0))
            (begin
            (JR.send (JR.get-field f_button1JCheckBox this) jm_setSelected_1 #t))
            (begin
            (JR.send (JR.get-field f_button1JCheckBox this) jm_setSelected_1 #f)))
        (if (not (eq? (bitwise-and (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON2_MASK)) 0))
            (begin
            (JR.send (JR.get-field f_button2JCheckBox this) jm_setSelected_1 #t))
            (begin
            (JR.send (JR.get-field f_button2JCheckBox this) jm_setSelected_1 #f)))
        (JR.send (JR.get-field f_mouseDelayJTextField this) jm_setText_1 (JR.str (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getTime_0)))
        (JR.send (JR.get-field f_mouseXJTextField this) jm_setText_1 (JR.str (JR.get-field f_x (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getPoint_0))))
        (JR.send (JR.get-field f_mouseYJTextField this) jm_setText_1 (JR.str (JR.get-field f_y (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getPoint_0))))
        (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_log_0))))
    (define/public (jm_updateInputType_0)
    (let ([_comboBoxModel JR.null][_selectedItem JR.null])
      (let/ec jreturn
        (set! _comboBoxModel (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_getModel_0))
        (set! _selectedItem (JR.send _comboBoxModel jm_getSelectedItem_0))
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _selectedItem))
            (begin
            (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_setInputRobotInterface_1 (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_1 _selectedItem)))))))
    (define/public (jm_update_0)
    (let ([_mouseXString JR.null][_mouseYString JR.null])
      (let/ec jreturn
        (JR.send this jm_updateInputType_0)
        (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_setTime_1 (Integer.jm_valueOf_1 (JR.send (JR.get-field f_mouseDelayJTextField this) jm_getText_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Button State: " (JR.str (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0))) this "update")
        (if (JR.send (JR.get-field f_button1JCheckBox this) jm_isSelected_0)
            (begin
            (when (eq? (bitwise-and (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON1_MASK)) 0)
                (begin
                (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_setButtonClicks_1 (bitwise-ior (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON1_MASK)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Button 1 Selected: " (JR.str (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0))) this "update"))))
            (begin
            (when (not (eq? (bitwise-and (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON1_MASK)) 0))
                (begin
                (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_setButtonClicks_1 (bitwise-xor (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON1_MASK)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Button 1 Deselected: " (JR.str (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0))) this "update")))))
        (if (JR.send (JR.get-field f_button2JCheckBox this) jm_isSelected_0)
            (begin
            (when (eq? (bitwise-and (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON2_MASK)) 0)
                (begin
                (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_setButtonClicks_1 (bitwise-ior (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON2_MASK)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Button 2 Selected: " (JR.str (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0))) this "update"))))
            (begin
            (when (not (eq? (bitwise-and (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON2_MASK)) 0))
                (begin
                (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_setButtonClicks_1 (bitwise-xor (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0) (InputEvent.jstatic_BUTTON2_MASK)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Button 2 Deselected: " (JR.str (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getButtonClicks_0))) this "update")))))
        (set! _mouseXString (JR.send (JR.get-field f_mouseXJTextField this) jm_getText_0))
        (when (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _mouseXString)) (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 _mouseXString))
            (begin
            (JR.set-field! f_x (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getPoint_0) (Integer.jm_parseInt_1 _mouseXString))))
        (set! _mouseYString (JR.send (JR.get-field f_mouseYJTextField this) jm_getText_0))
        (when (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _mouseYString)) (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 _mouseYString))
            (begin
            (JR.set-field! f_y (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_getPoint_0) (Integer.jm_parseInt_1 _mouseYString))))
        (JR.send (JR.get-field f_mouseActionScriptInputInterface this) jm_log_0))))
    (define/public (jm_getMouseActionJDialog_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mouseActionJDialog this)))))
    (define/public (jm_setMouseActionJDialog_1 _mouseActionJDialog)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mouseActionJDialog this _mouseActionJDialog))))
    (define/public (jm_initComponents_0)
    (let ([_mouseActionJDialogLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_mouseActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_button1JCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_button2JCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_jLabel4 this (JLabel.jnew_0))
        (JR.set-field! f_mouseXJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel5 this (JLabel.jnew_0))
        (JR.set-field! f_mouseYJTextField this (JTextField.jnew_0))
        (JR.set-field! f_inputTypeJLabel this (JLabel.jnew_0))
        (JR.set-field! f_inputAutomationTypeJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_jLabel6 this (JLabel.jnew_0))
        (JR.set-field! f_mouseDelayJTextField this (JTextField.jnew_0))
        (JR.set-field! f_mouseActionJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_mouseActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 275 185))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "Mouse Input Options")
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Buttons:")
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Move To:")
        (JR.send (JR.get-field f_button1JCheckBox this) jm_setText_1 (JR.get-field f_ONE (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_button1JCheckBox this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_button1JCheckBox this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_button2JCheckBox this) jm_setText_1 (JR.get-field f_TWO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_button2JCheckBox this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_button2JCheckBox this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_button2JCheckBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_button2JCheckBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel4 this) jm_setText_1 "x:")
        (JR.send (JR.get-field f_mouseXJTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_jLabel5 this) jm_setText_1 "y:")
        (JR.send (JR.get-field f_mouseYJTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_inputTypeJLabel this) jm_setText_1 "Input Type:")
        (JR.send (JR.get-field f_jLabel6 this) jm_setText_1 "Delay:")
        (JR.send (JR.get-field f_mouseDelayJTextField this) jm_setText_1 "100")
        (set! _mouseActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_mouseActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_mouseActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _mouseActionJDialogLayout)
        (JR.send _mouseActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_inputTypeJLabel this)) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addGap_3 25 25 25)) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addComponent_1 (JR.get-field f_jLabel6 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_mouseDelayJTextField this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 154 (Short.jstatic_MAX_VALUE)) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addGap_3 45 45 45)) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_inputAutomationTypeJComboBox this) 0 154 (Short.jstatic_MAX_VALUE))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_button1JCheckBox this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_button2JCheckBox this))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_okJButton this))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 5 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_mouseXJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 59 (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_mouseYJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 62 (Short.jstatic_MAX_VALUE)))))) jm_addContainerGap_0)))
        (JR.send _mouseActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_inputTypeJLabel this)) jm_addComponent_4 (JR.get-field f_inputAutomationTypeJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_jLabel2 this) (GroupLayout.jstatic_PREFERRED_SIZE) 15 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_button1JCheckBox this)) jm_addComponent_1 (JR.get-field f_button2JCheckBox this)))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel6 this)) jm_addComponent_4 (JR.get-field f_mouseDelayJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _mouseActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addComponent_4 (JR.get-field f_mouseYJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_mouseXJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_okJButton this)) jm_addContainerGap_0)))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 100 0))
        (JR.send (JR.get-field f_mouseActionJButton this) jm_setText_1 "Edit")
        (JR.send (JR.get-field f_mouseActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_mouseActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Mouse:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 36 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_mouseActionJButton this))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_mouseActionJButton this)))))))
    (define/public (jm_button2JCheckBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "okButtonActionPerformed" _e)))])
            (JR.send this jm_update_0)
            (JR.send (JR.send this jm_getMouseActionJDialog_0) jm_setVisible_1 #f)))))
    (define/public (jm_mouseActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getMouseActionJDialog_0) jm_setVisible_1 #t))))))
(define (MouseActionScriptInputJPanel.jclassValue) MouseActionScriptInputJPanel%)
(JR.registerType "MouseActionScriptInputJPanel" MouseActionScriptInputJPanel%)

(define (MouseActionScriptInputJPanel.jinit_1 this _mouseActionScriptInputInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_defaultComboBoxModel JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) (JR.str _mouseActionScriptInputInterface)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_mouseActionScriptInputInterface this _mouseActionScriptInputInterface)
        (set! _defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (JR.send _defaultComboBoxModel jm_addElement_1 (TempInputRobotNames.jstatic_LOW_NAME))
        (JR.send _defaultComboBoxModel jm_addElement_1 (TempInputRobotNames.jstatic_SYS_NAME))
        (JR.send _defaultComboBoxModel jm_addElement_1 (InputRobot.jstatic_NAME))
        (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_setModel_1 _defaultComboBoxModel)
        (JR.send this jm_set_0))))
(define (MouseActionScriptInputJPanel.jnew_1 _mouseActionScriptInputInterface)
  (define this (new MouseActionScriptInputJPanel% [jclass "MouseActionScriptInputJPanel"]))
  (MouseActionScriptInputJPanel.jinit_1 this _mouseActionScriptInputInterface)
  this)



