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
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define TimeIntervalActionScriptConditionJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_timeIntervalActionScriptConditionInterface JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_okJButton JR.null])
    (field [f_timeIntervalActionJButton JR.null])
    (field [f_timeIntervalActionJDialog JR.null])
    (field [f_timeIntervalJTextField JR.null])
    (field [f_titleJLabel JR.null])
    (define/public (jm_set_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getTimeIntervalJTextField_0) jm_setText_1 (JR.str (JR.get-field f_delay (JR.send (JR.get-field f_timeIntervalActionScriptConditionInterface this) jm_getTimeDelayHelper_0))))
        (JR.send (JR.get-field f_timeIntervalActionScriptConditionInterface this) jm_log_0))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_delay (JR.send (JR.get-field f_timeIntervalActionScriptConditionInterface this) jm_getTimeDelayHelper_0) (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getTimeIntervalJTextField_0) jm_getText_0)))
        (JR.send (JR.get-field f_timeIntervalActionScriptConditionInterface this) jm_log_0))))
    (define/public (jm_getTimeIntervalJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeIntervalJTextField this)))))
    (define/public (jm_setTimeIntervalJTextField_1 _timeIntervalJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeIntervalJTextField this _timeIntervalJTextField))))
    (define/public (jm_getTimeIntervalActionJDialog_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeIntervalActionJDialog this)))))
    (define/public (jm_setTimeIntervalActionJDialog_1 _timeIntervalActionJDialog)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeIntervalActionJDialog this _timeIntervalActionJDialog))))
    (define/public (jm_initComponents_0)
    (let ([_timeIntervalActionJDialogLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_timeIntervalActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_timeIntervalJTextField this (JTextField.jnew_0))
        (JR.set-field! f_timeIntervalActionJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_timeIntervalActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 250 150))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "Time Interval Condition Options")
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Time (ms):")
        (set! _timeIntervalActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_timeIntervalActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_timeIntervalActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _timeIntervalActionJDialogLayout)
        (JR.send _timeIntervalActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 82 82 82) jm_addComponent_1 (JR.get-field f_okJButton this))) jm_addGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 32 32 32) jm_addGroup_1 (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addGap_3 16 16 16) jm_addComponent_4 (JR.get-field f_timeIntervalJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 85 (Short.jstatic_MAX_VALUE))) jm_addComponent_1 (JR.get-field f_titleJLabel this))))) jm_addContainerGap_2 36 (Short.jstatic_MAX_VALUE))))
        (JR.send _timeIntervalActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addGap_3 20 20 20) jm_addGroup_1 (JR.send (JR.send (JR.send _timeIntervalActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_4 (JR.get-field f_timeIntervalJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addGap_3 15 15 15) jm_addComponent_1 (JR.get-field f_okJButton this)) jm_addContainerGap_0)))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 100 0))
        (JR.send (JR.get-field f_timeIntervalActionJButton this) jm_setText_1 "Edit")
        (JR.send (JR.get-field f_timeIntervalActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_timeIntervalActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Time Interval:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_timeIntervalActionJButton this))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_timeIntervalActionJButton this)))))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_update_0)
        (JR.send (JR.send this jm_getTimeIntervalActionJDialog_0) jm_setVisible_1 #f))))
    (define/public (jm_timeIntervalActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getTimeIntervalActionJDialog_0) jm_setVisible_1 #t))))))
(define (TimeIntervalActionScriptConditionJPanel.jclassValue) TimeIntervalActionScriptConditionJPanel%)
(JR.registerType "TimeIntervalActionScriptConditionJPanel" TimeIntervalActionScriptConditionJPanel%)

(define (TimeIntervalActionScriptConditionJPanel.jinit_1 this _timeIntervalActionScriptConditionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_timeIntervalActionScriptConditionInterface this _timeIntervalActionScriptConditionInterface)
        (JR.send this jm_set_0))))
(define (TimeIntervalActionScriptConditionJPanel.jnew_1 _timeIntervalActionScriptConditionInterface)
  (define this (new TimeIntervalActionScriptConditionJPanel% [jclass "TimeIntervalActionScriptConditionJPanel"]))
  (TimeIntervalActionScriptConditionJPanel.jinit_1 this _timeIntervalActionScriptConditionInterface)
  this)



