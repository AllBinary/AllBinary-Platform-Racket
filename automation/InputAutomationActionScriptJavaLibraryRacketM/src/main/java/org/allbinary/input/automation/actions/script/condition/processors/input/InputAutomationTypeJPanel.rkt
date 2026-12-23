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
  "../../../../../../../../../java/lang/Short.rkt")
(provide (all-defined-out))

(define InputAutomationTypeJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeJPanel")
    (field [f_inputAutomationTypeJComboBox JR.null])
    (field [f_jLabel1 JR.null])
    (define/public (jm_getInputAutomationTypeJComboBox_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationTypeJComboBox this)))))
    (define/public (jm_setInputAutomationTypeJComboBox_1 _inputAutomationTypeJComboBox)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationTypeJComboBox this _inputAutomationTypeJComboBox))))
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_inputAutomationTypeJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_inputAutomationTypeJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector "DirectX" "DirectX 8" "Low Level" "Java Robot")))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Input Type:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_inputAutomationTypeJComboBox this) 0 98 (Short.jstatic_MAX_VALUE))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_4 (JR.get-field f_inputAutomationTypeJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))))))
(define (InputAutomationTypeJPanel.jclassValue) InputAutomationTypeJPanel%)
(JR.registerType "InputAutomationTypeJPanel" InputAutomationTypeJPanel%)

(define (InputAutomationTypeJPanel.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (InputAutomationTypeJPanel.jnew_0)
  (define this (new InputAutomationTypeJPanel% [jclass "InputAutomationTypeJPanel"]))
  (InputAutomationTypeJPanel.jinit_0 this)
  this)



