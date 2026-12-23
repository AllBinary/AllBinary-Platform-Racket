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
;; package org.allbinary.gui.dialog

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/awt/EventQueue.rkt"
  "../../../../java/awt/Frame.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/Short.rkt")
(lazy-require ["../../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/jdesktop/layout/GroupLayout.rkt" (GroupLayout.jnew_1 GroupLayout.jstatic_TRAILING GroupLayout.jstatic_LEADING GroupLayout.jstatic_PREFERRED_SIZE GroupLayout.jstatic_DEFAULT_SIZE)])
(provide (all-defined-out))

(define FileJDialog%
  (class JDialog%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.dialog.FileJDialog")
    (field [f_logUtil JR.null])
    (field [f_finishedListenerInterface JR.null])
    (field [f_jFileChooser1 JR.null])
    (define/public (jm_addFinishedListener_1 _finishedListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_finishedListenerInterface this _finishedListenerInterface))))
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_jFileChooser1 this (JFileChooser.jnew_0))
        (JR.send this jm_setDefaultCloseOperation_1 (WindowConstants.jstatic_DISPOSE_ON_CLOSE))
        (JR.send (JR.get-field f_jFileChooser1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jFileChooser1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _layout (GroupLayout.jnew_1 (JR.send this jm_getContentPane_0)))
        (JR.send (JR.send this jm_getContentPane_0) jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_2 (GroupLayout.jstatic_TRAILING) (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_add_4 (JR.get-field f_jFileChooser1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_0)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_add_4 (JR.get-field f_jFileChooser1 this) (GroupLayout.jstatic_PREFERRED_SIZE) 357 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send this jm_pack_0))))
    (define/public (jm_jFileChooser1ActionPerformed_1 _evt)
    (let ([_files JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Starting Action Command: " (JR.str (JR.send _evt jm_getActionCommand_0))) this "ActionPerformed")
        (set! _files (JR.send (JR.send this jm_getJFileChooser1_0) jm_getSelectedFiles_0))
        (when (eq? (JR.send _evt jm_getActionCommand_0) (JR.get-field f_CANCEL_SELECTION (JR.send this jm_getJFileChooser1_0)))
            (begin
            (JR.send this jm_setVisible_1 #f)))
        (when (eq? (JR.send _evt jm_getActionCommand_0) (JR.get-field f_APPROVE_SELECTION (JR.send this jm_getJFileChooser1_0)))
            (begin
            (when (and (not (JR.null? _files)) (> (JR.length _files) 0))
                (begin
                (JR.send (JR.get-field f_finishedListenerInterface this) jm_onFiles_1 _files))))))))
    (define/public (jm_getJFileChooser1_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jFileChooser1 this)))))
    (define/public (jm_setJFileChooser1_1 _jFileChooser1)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jFileChooser1 this _jFileChooser1))))))
(define (FileJDialog.jclassValue) FileJDialog%)
(JR.registerType "FileJDialog" FileJDialog%)

(define (FileJDialog.jinit_0 this)
  (JR.superInit this 'jsuper_0)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0)
        (JR.send (JR.send this jm_getJFileChooser1_0) jm_setMultiSelectionEnabled_1 #t))))
(define (FileJDialog.jnew_0)
  (define this (new FileJDialog% [jclass "FileJDialog"]))
  (FileJDialog.jinit_0 this)
  this)

(define (FileJDialog.jinit_2 this _parent _modal)
  (JR.superInit this 'jsuper_2 _parent _modal)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0)
        (JR.send (JR.send this jm_getJFileChooser1_0) jm_setMultiSelectionEnabled_1 #t))))
(define (FileJDialog.jnew_2 _parent _modal)
  (define this (new FileJDialog% [jclass "FileJDialog"]))
  (FileJDialog.jinit_2 this _parent _modal)
  this)

(define (FileJDialog.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (EventQueue.jm_invokeLater_1 (let* (
      [janon_m1 (lambda (janonSelf) (let ([this janonSelf])
    (let ()
      (let/ec jreturn
                (send (FileJDialog.jnew_2 (JFrame.jnew_0) #t) jm_setVisible_1 #t)))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))



