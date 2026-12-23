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
  "../../../../java/awt/EventQueue.rkt"
  "../../../../java/awt/Frame.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/Short.rkt")
(lazy-require ["../../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(provide (all-defined-out))

(define BasicTextJDialog%
  (class JDialog%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.dialog.BasicTextJDialog")
    (field [f_closeListenerInterface JR.null])
    (field [f_jButton1 JR.null])
    (field [f_textJLabel JR.null])
    (define/public (jm_setText_1 _text)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_textJLabel this) jm_setText_1 _text))))
    (define/public (jm_addCloseListener_1 _closeListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_closeListenerInterface this _closeListenerInterface))))
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_jButton1 this (JButton.jnew_0))
        (JR.set-field! f_textJLabel this (JLabel.jnew_0))
        (JR.send this jm_setDefaultCloseOperation_1 (WindowConstants.jstatic_DISPOSE_ON_CLOSE))
        (JR.send (JR.get-field f_jButton1 this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_jButton1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButton1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_textJLabel this) jm_setText_1 "No Text Set")
        (set! _layout (GroupLayout.jnew_1 (JR.send this jm_getContentPane_0)))
        (JR.send (JR.send this jm_getContentPane_0) jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGap_3 80 80 80) jm_addComponent_1 (JR.get-field f_jButton1 this))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_4 (JR.get-field f_textJLabel this) (GroupLayout.jstatic_DEFAULT_SIZE) 184 (Short.jstatic_MAX_VALUE)))) jm_addContainerGap_0)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGap_3 20 20 20) jm_addComponent_4 (JR.get-field f_textJLabel this) (GroupLayout.jstatic_PREFERRED_SIZE) 20 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addGap_3 30 30 30) jm_addComponent_1 (JR.get-field f_jButton1 this))))
        (JR.send this jm_pack_0))))
    (define/public (jm_jButton1ActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setVisible_1 #f)
        (when (not (JR.null? (JR.get-field f_closeListenerInterface this)))
            (begin
            (JR.send (JR.get-field f_closeListenerInterface this) jm_onClose_0))))))))
(define (BasicTextJDialog.jclassValue) BasicTextJDialog%)
(JR.registerType "BasicTextJDialog" BasicTextJDialog%)

(define (BasicTextJDialog.jinit_3 this _parent _modal _text)
  (JR.superInit this 'jsuper_2 _parent _modal)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0)
        (JR.send this jm_setText_1 _text))))
(define (BasicTextJDialog.jnew_3 _parent _modal _text)
  (define this (new BasicTextJDialog% [jclass "BasicTextJDialog"]))
  (BasicTextJDialog.jinit_3 this _parent _modal _text)
  this)

(define (BasicTextJDialog.jinit_1 this _text)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.send (JR.get-field f_textJLabel this) jm_setText_1 _text))))
(define (BasicTextJDialog.jnew_1 _text)
  (define this (new BasicTextJDialog% [jclass "BasicTextJDialog"]))
  (BasicTextJDialog.jinit_1 this _text)
  this)

(define (BasicTextJDialog.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (EventQueue.jm_invokeLater_1 (let* (
      [janon_m1 (lambda (janonSelf) (let ([this janonSelf])
    (let ()
      (let/ec jreturn
                (send (BasicTextJDialog.jnew_3 (JFrame.jnew_0) #t "Test") jm_setVisible_1 #t)))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))



