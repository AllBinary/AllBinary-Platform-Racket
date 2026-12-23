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
;; package org.allbinary.graphics.j2me.dialog

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/awt/EventQueue.rkt"
  "../../../../../java/awt/Frame.rkt"
  "../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../java/awt/event/WindowAdapter.rkt"
  "../../../../../java/awt/event/WindowEvent.rkt"
  "../../../../../java/lang/System.rkt"
  "../../../../../java/lang/Integer.rkt"
  "../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define RotateJDialog%
  (class JDialog%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.dialog.RotateJDialog")
    (field [f_logUtil JR.null])
    (field [f_hashMap JR.null])
    (field [f_angleIncrementJTextField JR.null])
    (field [f_jButton1 JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_totalRotationJTextField JR.null])
    (define/public (jm_initComponents_0)
    (let ([_jPanel1Layout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_angleIncrementJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_totalRotationJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_jPanel1 this (JPanel.jnew_0))
        (JR.set-field! f_jButton1 this (JButton.jnew_0))
        (JR.send this jm_setDefaultCloseOperation_1 (WindowConstants.jstatic_DISPOSE_ON_CLOSE))
        (JR.send (JR.get-field f_angleIncrementJTextField this) jm_setText_1 "36")
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Angle Increment:")
        (JR.send (JR.get-field f_totalRotationJTextField this) jm_setText_1 "360")
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Total Angular Rotation:")
        (JR.send (JR.get-field f_jButton1 this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_jButton1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButton1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _jPanel1Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel1 this)))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 _jPanel1Layout)
        (JR.send _jPanel1Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addGap_3 62 62 62) jm_addComponent_1 (JR.get-field f_jButton1 this)) jm_addContainerGap_2 62 (Short.jstatic_MAX_VALUE))))
        (JR.send _jPanel1Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jButton1 this)))
        (set! _layout (GroupLayout.jnew_1 (JR.send this jm_getContentPane_0)))
        (JR.send (JR.send this jm_getContentPane_0) jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_jLabel2 this))) jm_addPreferredGap_1 (JR.get-field f_UNRELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_totalRotationJTextField this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 31 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_angleIncrementJTextField this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_PREFERRED_SIZE) 31 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addContainerGap_0)) jm_addComponent_5 (JR.get-field f_jPanel1 this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_angleIncrementJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel1 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_totalRotationJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel2 this))) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 16 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_0)))
        (JR.send this jm_pack_0))))
    (define/public (jm_jButton1ActionPerformed_1 _evt)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION _commonStrings) this "jButton1ActionPerformed")))])
            (JR.send (JR.get-field f_hashMap this) jm_put_2 (Integer.jm_valueOf_1 0) (Integer.jm_valueOf_1 (JR.send (JR.get-field f_angleIncrementJTextField this) jm_getText_0)))
            (JR.send (JR.get-field f_hashMap this) jm_put_2 (Integer.jm_valueOf_1 1) (Integer.jm_valueOf_1 (JR.send (JR.get-field f_totalRotationJTextField this) jm_getText_0)))
            (JR.send (JR.send this jm_getParent_0) jm_onHashMap_1 (JR.get-field f_hashMap this))
            (JR.send this jm_setVisible_1 #f)))))))
(define (RotateJDialog.jclassValue) RotateJDialog%)
(JR.registerType "RotateJDialog" RotateJDialog%)

(define (RotateJDialog.jinit_2 this _parent _modal)
  (JR.superInit this 'jsuper_2 _parent _modal)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_hashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0))))
(define (RotateJDialog.jnew_2 _parent _modal)
  (define this (new RotateJDialog% [jclass "RotateJDialog"]))
  (RotateJDialog.jinit_2 this _parent _modal)
  this)

(define (RotateJDialog.jm_main_1 _args)
    (let ([_dialog JR.null])
      (let/ec jreturn
        (EventQueue.jm_invokeLater_1 (let* (
      [janon_m1 (lambda (janonSelf) (let ([this janonSelf])
    (let ([_dialog JR.null])
      (let/ec jreturn
                (set! _dialog (RotateJDialog.jnew_2 (JFrame.jnew_0) #t))
                (send _dialog jm_addWindowListener_1 (let* (
      [janon_m1 (lambda (janonSelf _e) (let ([this janonSelf])
    (let ()
      (let/ec jreturn
                        (System.jm_exit_1 0)))))]
      [janon (new (class WindowAdapter% (super-new)
        (define/public (jm_windowClosing_1 _e) (janon_m1 this _e))) [jclass "WindowAdapter"])])
    janon))
                (send _dialog jm_setVisible_1 #t)))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))



