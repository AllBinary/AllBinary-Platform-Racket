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
;; package org.allbinary.input.automation.module.generic.configuration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../java/awt/GridLayout.rkt"
  "../../../../../../../java/awt/Insets.rkt"
  "../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../java/lang/Short.rkt"
  "./GenericModuleConfigurationInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType.rkt" (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE GenericProfileDataWorkerType.jstatic_COMPARISON GenericProfileDataWorkerType.jstatic_MOTION GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/GenericProfiles.rkt" (GenericProfiles.jnew_1 GenericProfiles.jstatic_DEFAULT_FILE)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions.rkt" (GenericProfileActions.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel.rkt" (GenericProfileActionsJPanel.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GenericModuleConfigurationInterface.rkt"))

(define GenericModuleConfigurationJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel")
    (field [f_logUtil JR.null])
    (field [f_stringUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_genericProfiles JR.null])
    (field [f_selectedGenericProfile JR.null])
    (field [f_blankGenericProfileActionsJPanel JR.null])
    (field [f_buttonGroup2 JR.null])
    (field [f_captureComparisonJCheckBox JR.null])
    (field [f_captureMotionAnalysisJCheckBox JR.null])
    (field [f_deleteProfileJButton JR.null])
    (field [f_genericJTabbedPane JR.null])
    (field [f_genericProfilesJList JR.null])
    (field [f_genericProfilesJPanel JR.null])
    (field [f_genericProfilesJScrollPane JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_newProfileJButton JR.null])
    (field [f_newProfileJDialog JR.null])
    (field [f_newProfileNameJLabel JR.null])
    (field [f_newProfileNameJTextField JR.null])
    (field [f_okNewProfileJButton JR.null])
    (field [f_savedCaptureJRadioButton JR.null])
    (field [f_screenCaptureJRadioButton JR.null])
    (define/public (jm_initComponents_0)
    (let ([_newProfileJDialogLayout JR.null][_jPanel1Layout JR.null][_genericProfilesJPanelLayout JR.null][_blankGenericProfileActionsJPanelLayout JR.null])
      (let/ec jreturn
        (JR.set-field! f_newProfileJDialog this (JDialog.jnew_0))
        (JR.set-field! f_okNewProfileJButton this (JButton.jnew_0))
        (JR.set-field! f_newProfileNameJLabel this (JLabel.jnew_0))
        (JR.set-field! f_newProfileNameJTextField this (JTextField.jnew_0))
        (JR.set-field! f_buttonGroup2 this (ButtonGroup.jnew_0))
        (JR.set-field! f_genericJTabbedPane this (JTabbedPane.jnew_0))
        (JR.set-field! f_genericProfilesJPanel this (JPanel.jnew_0))
        (JR.set-field! f_genericProfilesJScrollPane this (JScrollPane.jnew_0))
        (JR.set-field! f_genericProfilesJList this (JList.jnew_0))
        (JR.set-field! f_newProfileJButton this (JButton.jnew_0))
        (JR.set-field! f_deleteProfileJButton this (JButton.jnew_0))
        (JR.set-field! f_jPanel1 this (JPanel.jnew_0))
        (JR.set-field! f_screenCaptureJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_savedCaptureJRadioButton this (JRadioButton.jnew_0))
        (JR.set-field! f_captureMotionAnalysisJCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_captureComparisonJCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_blankGenericProfileActionsJPanel this (JPanel.jnew_0))
        (JR.send (JR.get-field f_newProfileJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 250 150))
        (JR.send (JR.get-field f_newProfileJDialog this) jm_setResizable_1 #f)
        (JR.send (JR.get-field f_okNewProfileJButton this) jm_setText_1 "Ok")
        (JR.send (JR.get-field f_okNewProfileJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okNewProfileJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_newProfileNameJLabel this) jm_setText_1 "New Profile Name")
        (set! _newProfileJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_newProfileJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_newProfileJDialog this) jm_getContentPane_0) jm_setLayout_1 _newProfileJDialogLayout)
        (JR.send _newProfileJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _newProfileJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _newProfileJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 80 80 80) jm_addComponent_1 (JR.get-field f_newProfileNameJLabel this))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 30 30 30) jm_addComponent_4 (JR.get-field f_newProfileNameJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 180 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 100 100 100) jm_addComponent_1 (JR.get-field f_okNewProfileJButton this)))) jm_addContainerGap_2 35 (Short.jstatic_MAX_VALUE))))
        (JR.send _newProfileJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _newProfileJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _newProfileJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 10 10 10) jm_addComponent_1 (JR.get-field f_newProfileNameJLabel this)) jm_addGap_3 16 16 16) jm_addComponent_4 (JR.get-field f_newProfileNameJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addGap_3 20 20 20) jm_addComponent_1 (JR.get-field f_okNewProfileJButton this))))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 400 300))
        (JR.send this jm_setPreferredSize_1 (Dimension.jnew_2 700 700))
        (JR.send (JR.get-field f_genericJTabbedPane this) jm_setToolTipText_1 (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
        (JR.send (JR.get-field f_genericJTabbedPane this) jm_setMinimumSize_1 (Dimension.jnew_2 800 600))
        (JR.send (JR.get-field f_genericProfilesJPanel this) jm_setMinimumSize_1 (Dimension.jnew_2 400 300))
        (JR.send (JR.get-field f_genericProfilesJPanel this) jm_setPreferredSize_1 (Dimension.jnew_2 0 0))
        (JR.send (JR.get-field f_genericProfilesJList this) jm_addListSelectionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_genericProfilesJListValueChanged_1 _evt))))]
      [janon (new (class ListSelectionListener% (super-new)
        (define/public (jm_valueChanged_1 _evt) (janon_m1 this _evt))) [jclass "ListSelectionListener"])])
    janon))
        (JR.send (JR.get-field f_genericProfilesJScrollPane this) jm_setViewportView_1 (JR.get-field f_genericProfilesJList this))
        (JR.send (JR.get-field f_newProfileJButton this) jm_setText_1 "New")
        (JR.send (JR.get-field f_newProfileJButton this) jm_setToolTipText_1 "Creates a new profile")
        (JR.send (JR.get-field f_newProfileJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_newProfileJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_deleteProfileJButton this) jm_setText_1 "Delete")
        (JR.send (JR.get-field f_deleteProfileJButton this) jm_setToolTipText_1 "Deletes the selected profile")
        (JR.send (JR.get-field f_deleteProfileJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_deleteProfileJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jPanel1 this) jm_setPreferredSize_1 (Dimension.jnew_2 1000 100))
        (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setText_1 "Screen Captures")
        (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setToolTipText_1 "Records the screen into memory for logical processing")
        (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_screenCaptureJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Profile Options")
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Process From:")
        (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setText_1 "Saved Images")
        (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setToolTipText_1 "Loads images from files for logical processing.  Usually for debugging your profile actions")
        (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_savedCaptureJRadioButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_setText_1 "Motion Analysis")
        (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_setToolTipText_1 "Uses image comparison and contraints to locate moving objects")
        (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_captureMotionAnalysisJCheckBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_setText_1 "Comparison")
        (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_setToolTipText_1 "Compares the last two input images for multi image logic")
        (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_captureComparisonJCheckBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Image Processing:")
        (JR.send (JR.get-field f_jLabel3 this) jm_setToolTipText_1 "Turns on/off various extended image processing")
        (set! _jPanel1Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel1 this)))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 _jPanel1Layout)
        (JR.send _jPanel1Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_screenCaptureJRadioButton this)) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_1 (JR.get-field f_savedCaptureJRadioButton this)) jm_addComponent_1 (JR.get-field f_captureMotionAnalysisJCheckBox this)) jm_addComponent_1 (JR.get-field f_captureComparisonJCheckBox this)) jm_addComponent_1 (JR.get-field f_jLabel3 this))) jm_addContainerGap_2 22 (Short.jstatic_MAX_VALUE))))
        (JR.send _jPanel1Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addGap_3 7 7 7) jm_addComponent_1 (JR.get-field f_screenCaptureJRadioButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_savedCaptureJRadioButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addGap_3 7 7 7) jm_addComponent_1 (JR.get-field f_captureComparisonJCheckBox this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_captureMotionAnalysisJCheckBox this)) jm_addContainerGap_2 106 (Short.jstatic_MAX_VALUE))))
        (set! _genericProfilesJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_genericProfilesJPanel this)))
        (JR.send (JR.get-field f_genericProfilesJPanel this) jm_setLayout_1 _genericProfilesJPanelLayout)
        (JR.send _genericProfilesJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _genericProfilesJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_newProfileJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_deleteProfileJButton this))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_genericProfilesJScrollPane this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) 119 (Short.jstatic_MAX_VALUE)))) jm_addContainerGap_0)))
        (JR.send _genericProfilesJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _genericProfilesJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_newProfileJButton this)) jm_addComponent_1 (JR.get-field f_deleteProfileJButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _genericProfilesJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) 246 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_genericProfilesJScrollPane this) (GroupLayout.jstatic_DEFAULT_SIZE) 246 (Short.jstatic_MAX_VALUE)))))
        (JR.send (JR.get-field f_genericJTabbedPane this) jm_addTab_2 "Profiles" (JR.get-field f_genericProfilesJPanel this))
        (set! _blankGenericProfileActionsJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_blankGenericProfileActionsJPanel this)))
        (JR.send (JR.get-field f_blankGenericProfileActionsJPanel this) jm_setLayout_1 _blankGenericProfileActionsJPanelLayout)
        (JR.send _blankGenericProfileActionsJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _blankGenericProfileActionsJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 395 (Short.jstatic_MAX_VALUE)))
        (JR.send _blankGenericProfileActionsJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _blankGenericProfileActionsJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 275 (Short.jstatic_MAX_VALUE)))
        (JR.send (JR.get-field f_genericJTabbedPane this) jm_addTab_2 "Actions" (JR.get-field f_blankGenericProfileActionsJPanel this))
        (JR.send this jm_add_1 (JR.get-field f_genericJTabbedPane this)))))
    (define/public (jm_savedCaptureJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "savedCaptureJRadioButtonActionPerformed" _e)))])
            (when (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_isSelected_0)
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Selected" this "savedCaptureJRadioButtonActionPerformed")
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_add_1 (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_remove_1 (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setSelected_1 #f)
                (JR.send (JR.send this jm_getGenericProfiles_0) jm_save_0)))))))
    (define/public (jm_screenCaptureJRadioButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "screenCaptureJRadioButtonActionPerformed" _e)))])
            (when (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_isSelected_0)
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Selected" this "screenCaptureJRadioButtonActionPerformed")
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_add_1 (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_remove_1 (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setSelected_1 #f)
                (JR.send (JR.send this jm_getGenericProfiles_0) jm_save_0)))))))
    (define/public (jm_captureMotionAnalysisJCheckBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "captureComparisonJCheckBoxActionPerformed" _e)))])
            (if (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_isSelected_0)
                (begin
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_add_1 (GenericProfileDataWorkerType.jstatic_MOTION)))
                (begin
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_remove_1 (GenericProfileDataWorkerType.jstatic_MOTION))))
            (JR.send (JR.send this jm_getGenericProfiles_0) jm_save_0)))))
    (define/public (jm_captureComparisonJCheckBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "captureComparisonJCheckBoxActionPerformed" _e)))])
            (if (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_isSelected_0)
                (begin
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_add_1 (GenericProfileDataWorkerType.jstatic_COMPARISON)))
                (begin
                (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_remove_1 (GenericProfileDataWorkerType.jstatic_COMPARISON))))
            (JR.send (JR.send this jm_getGenericProfiles_0) jm_save_0)))))
    (define/public (jm_updateProfileUI_1 _profileNameString)
    (let ([_genericProfileActionsJPanel JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.send (JR.send this jm_getBlankGenericProfileActionsJPanel_0) jm_removeAll_0)
        (if (not (JR.null? _profileNameString))
            (begin
            (set! _genericProfileActionsJPanel (GenericProfileActionsJPanel.jnew_0))
            (JR.send this jm_setSelectedGenericProfile_1 (JR.send (JR.send this jm_getGenericProfiles_0) jm_get_1 _profileNameString))
            (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_setGenericProfileActions_1 (GenericProfileActions.jnew_2 _genericProfileActionsJPanel _profileNameString))
            (JR.send _genericProfileActionsJPanel jm_setGenericProfileActions_1 (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_getGenericProfileActions_0))
            (JR.send _genericProfileActionsJPanel jm_selectFirstElement_0)
            (set! _layout (JR.send (JR.send this jm_getBlankGenericProfileActionsJPanel_0) jm_getLayout_0))
            (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 395 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 _genericProfileActionsJPanel (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 256 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 _genericProfileActionsJPanel (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (JR.send this jm_updateProfileOptions_0)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Setting Configuration Profile JPanel" this "updateProfileUI"))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Null Configuration Profile" this "updateProfileUI"))))))
    (define/public (jm_selectFirstElement_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_genericProfilesJList this) jm_setModel_1 (JR.send (JR.send (JR.send this jm_getGenericProfiles_0) jm_getDefaultListModelHelper_0) jm_getListModel_0))
        (when (> (JR.send (JR.send (JR.get-field f_genericProfilesJList this) jm_getModel_0) jm_getSize_0) 0)
            (begin
            (JR.send (JR.get-field f_genericProfilesJList this) jm_setSelectedValue_2 (JR.send (JR.send (JR.get-field f_genericProfilesJList this) jm_getModel_0) jm_getElementAt_1 0) #t)
            (JR.send this jm_updateProfileUI_1 (JR.send (JR.send (JR.get-field f_genericProfilesJList this) jm_getModel_0) jm_getElementAt_1 0)))))))
    (define/public (jm_updateProfileOptions_0)
    (let ([_genericProfile JR.null][_vector JR.null][_size JR.null][_genericProfileDataWorkerType JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "updateProfileOptions")
        (set! _genericProfile (JR.send this jm_getSelectedGenericProfile_0))
        (set! _vector (JR.send _genericProfile jm_getGenericProfileDataWorkerTypeVector_0))
        (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setSelected_1 #f)
        (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setSelected_1 #f)
        (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_setSelected_1 #f)
        (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_setSelected_1 #f)
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _genericProfileDataWorkerType (JR.send _vector jm_get_1 _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.send _genericProfile jm_getName_0) " has GenericProfileDataWorkerType: ") (JR.send _genericProfileDataWorkerType jm_toString_0)) this "updateProfileOptions")
            (if (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Screen Capture Selected" this "updateProfileOptions")
                (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setSelected_1 #t))
                (if (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Saved Capture Selected" this "updateProfileOptions")
                (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_setSelected_1 #t))
                (if (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_COMPARISON))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Checking Comparison Box" this "updateProfileOptions")
                (JR.send (JR.get-field f_captureComparisonJCheckBox this) jm_setSelected_1 #t))
                (when (eq? _genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_MOTION))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Checking Motion Box" this "updateProfileOptions")
                (JR.send (JR.get-field f_captureMotionAnalysisJCheckBox this) jm_setSelected_1 #t)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (and (not (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_isSelected_0)) (not (JR.send (JR.get-field f_savedCaptureJRadioButton this) jm_isSelected_0)))
            (begin
            (JR.send (JR.get-field f_screenCaptureJRadioButton this) jm_setSelected_1 #t)
            (JR.send (JR.send this jm_getSelectedGenericProfile_0) jm_add_1 (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this "updateProfileOptions"))))
    (define/public (jm_getBlankGenericProfileActionsJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_blankGenericProfileActionsJPanel this)))))
    (define/public (jm_setBlankGenericProfileActionsJPanel_1 _blankGenericProfileActionsJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_blankGenericProfileActionsJPanel this _blankGenericProfileActionsJPanel))))
    (define/public (jm_getGenericProfiles_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfiles this)))))
    (define/public (jm_setGenericProfiles_1 _genericProfiles)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfiles this _genericProfiles))))
    (define/public (jm_getSelectedGenericProfile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selectedGenericProfile this)))))
    (define/public (jm_setSelectedGenericProfile_1 _selectedGenericProfile)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectedGenericProfile this _selectedGenericProfile))))
    (define/public (jm_genericProfilesJListValueChanged_1 _evt)
    (let ([_profileNameString JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "genericProfilesJListValueChanged" _e)))])
            (set! _profileNameString (JR.send (JR.get-field f_genericProfilesJList this) jm_getSelectedValue_0))
            (JR.send this jm_updateProfileUI_1 _profileNameString)))))
    (define/public (jm_deleteProfileJButtonActionPerformed_1 _evt)
    (let ([_anyType JR.null][_nextSelectedValueString JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "deleteProfileJButtonActionPerformed" _e)))])
            (set! _anyType (JR.send (JR.get-field f_genericProfilesJList this) jm_getSelectedValues_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _anyType))
                    (let/ec jcontinue
                (set! _nextSelectedValueString (vector-ref _anyType _index))
                (JR.send (JR.send this jm_getGenericProfiles_0) jm_remove_1 _nextSelectedValueString))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send this jm_selectFirstElement_0)))))
    (define/public (jm_okNewProfileJButtonActionPerformed_1 _evt)
    (let ([_newProfileName JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "okNewProfileJButtonActionPerformed" _e)))])
            (set! _newProfileName (JR.send (JR.get-field f_newProfileNameJTextField this) jm_getText_0))
            (JR.send (JR.send this jm_getGenericProfiles_0) jm_add_1 _newProfileName)
            (JR.send (JR.get-field f_genericProfilesJList this) jm_setModel_1 (JR.send (JR.send (JR.send this jm_getGenericProfiles_0) jm_getDefaultListModelHelper_0) jm_getListModel_0))
            (JR.send (JR.get-field f_genericProfilesJList this) jm_setSelectedValue_2 _newProfileName #t)
            (JR.send (JR.get-field f_newProfileJDialog this) jm_setVisible_1 #f)
            (JR.send this jm_updateProfileUI_1 _newProfileName)))))
    (define/public (jm_newProfileJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_newProfileJDialog this) jm_setVisible_1 #t))))))
(define (GenericModuleConfigurationJPanel.jclassValue) GenericModuleConfigurationJPanel%)
(JR.registerType "GenericModuleConfigurationJPanel" GenericModuleConfigurationJPanel%)

(define (GenericModuleConfigurationJPanel.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.send this jm_setGenericProfiles_1 (GenericProfiles.jnew_1 (GenericProfiles.jstatic_DEFAULT_FILE)))
        (JR.send this jm_selectFirstElement_0))))
(define (GenericModuleConfigurationJPanel.jnew_0)
  (define this (new GenericModuleConfigurationJPanel% [jclass "GenericModuleConfigurationJPanel"]))
  (GenericModuleConfigurationJPanel.jinit_0 this)
  this)



