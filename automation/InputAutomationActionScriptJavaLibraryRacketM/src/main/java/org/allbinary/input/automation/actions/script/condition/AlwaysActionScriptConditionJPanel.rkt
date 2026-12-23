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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define AlwaysActionScriptConditionJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_alwaysActionScriptConditionInterface JR.null])
    (field [f_alwaysActionJButton JR.null])
    (field [f_alwaysActionJDialog JR.null])
    (field [f_alwaysJComboBox JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_okJButton JR.null])
    (field [f_titleJLabel JR.null])
    (define/public (jm_set_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.get-field f_alwaysActionScriptConditionInterface this) jm_isIsOn_0)
            (begin
            (JR.send (JR.get-field f_alwaysJComboBox this) jm_setSelectedIndex_1 0))
            (begin
            (JR.send (JR.get-field f_alwaysJComboBox this) jm_setSelectedIndex_1 1)))
        (JR.send (JR.get-field f_alwaysActionScriptConditionInterface this) jm_log_0))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.send (JR.get-field f_alwaysJComboBox this) jm_getSelectedIndex_0) 0)
            (begin
            (JR.send (JR.get-field f_alwaysActionScriptConditionInterface this) jm_setIsOn_1 #t))
            (begin
            (JR.send (JR.get-field f_alwaysActionScriptConditionInterface this) jm_setIsOn_1 #f)))
        (JR.send (JR.get-field f_alwaysActionScriptConditionInterface this) jm_log_0))))
    (define/public (jm_getAlwaysActionJDialog_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_alwaysActionJDialog this)))))
    (define/public (jm_setAlwaysActionJDialog_1 _alwaysActionJDialog)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_alwaysActionJDialog this _alwaysActionJDialog))))
    (define/public (jm_initComponents_0)
    (let ([_alwaysActionJDialogLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_alwaysActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_alwaysJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_alwaysActionJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_alwaysActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 250 150))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "Always Condition Options")
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "On:")
        (JR.send (JR.get-field f_alwaysJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector "true" "false")))
        (set! _alwaysActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_alwaysActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_alwaysActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _alwaysActionJDialogLayout)
        (JR.send _alwaysActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _alwaysActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 47 47 47) jm_addGroup_1 (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createParallelGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) #f) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_alwaysJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addComponent_1 (JR.get-field f_titleJLabel this)))) jm_addGroup_1 (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 79 79 79) jm_addComponent_1 (JR.get-field f_okJButton this)))) jm_addContainerGap_2 45 (Short.jstatic_MAX_VALUE))))
        (JR.send _alwaysActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _alwaysActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addGap_3 20 20 20) jm_addGroup_1 (JR.send (JR.send (JR.send _alwaysActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_alwaysJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel2 this))) jm_addGap_3 15 15 15) jm_addComponent_1 (JR.get-field f_okJButton this)) jm_addContainerGap_0)))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 100 0))
        (JR.send (JR.get-field f_alwaysActionJButton this) jm_setText_1 "Edit")
        (JR.send (JR.get-field f_alwaysActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_alwaysActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Always:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 33 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_alwaysActionJButton this))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_alwaysActionJButton this)))))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_update_0)
        (JR.send (JR.send this jm_getAlwaysActionJDialog_0) jm_setVisible_1 #f))))
    (define/public (jm_alwaysActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getAlwaysActionJDialog_0) jm_setVisible_1 #t))))))
(define (AlwaysActionScriptConditionJPanel.jclassValue) AlwaysActionScriptConditionJPanel%)
(JR.registerType "AlwaysActionScriptConditionJPanel" AlwaysActionScriptConditionJPanel%)

(define (AlwaysActionScriptConditionJPanel.jinit_1 this _alwaysActionScriptConditionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_alwaysActionScriptConditionInterface this _alwaysActionScriptConditionInterface)
        (JR.send this jm_set_0))))
(define (AlwaysActionScriptConditionJPanel.jnew_1 _alwaysActionScriptConditionInterface)
  (define this (new AlwaysActionScriptConditionJPanel% [jclass "AlwaysActionScriptConditionJPanel"]))
  (AlwaysActionScriptConditionJPanel.jinit_1 this _alwaysActionScriptConditionInterface)
  this)



