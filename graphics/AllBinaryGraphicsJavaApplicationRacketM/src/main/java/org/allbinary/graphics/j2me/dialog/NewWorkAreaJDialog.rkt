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
  "../../../../../java/awt/Dimension.rkt"
  "../../../../../java/awt/GridLayout.rkt"
  "../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../java/awt/Frame.rkt"
  "../../../../../java/awt/event/WindowAdapter.rkt"
  "../../../../../java/awt/event/WindowEvent.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/j2me/GraphicsException.rkt" (GraphicsException.jnew_3)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/MyFrame.rkt" (MyFrame.jnew_0)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/WorkAreaJPanel.rkt" (WorkAreaJPanel.jnew_4)])
(provide (all-defined-out))

(define NewWorkAreaJDialog%
  (class JDialog%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog")
    (field [f_parent JR.null])
    (field [f_dimension JR.null])
    (field [f_xSizeJTextField JR.null])
    (field [f_ySizeJTextField JR.null])
    (field [f_nameJTextField JR.null])
    (define/public (jm_disposeNewDialog_0)
    (let ([_canvasWidth JR.null][_canvasHeight JR.null][_newName JR.null][_workAreaJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _canvasWidth (JR.send (JR.get-field f_xSizeJTextField this) jm_getText_0))
            (set! _canvasHeight (JR.send (JR.get-field f_ySizeJTextField this) jm_getText_0))
            (set! _newName (JR.send (JR.get-field f_nameJTextField this) jm_getText_0))
            (when (JR.null? _newName)
                (begin
                (raise (GraphicsException.jnew_3 "No Name" this "disposeNewDialog"))))
            (set! _workAreaJPanel (WorkAreaJPanel.jnew_4 _newName (JR.get-field f_dimension this) (JR.i32 (JR.toIntegral _canvasWidth)) (JR.i32 (JR.toIntegral _canvasHeight))))
            (JR.send _workAreaJPanel jm_setLayout_1 (GridLayout.jnew_2 1 1))
            (JR.send (JR.get-field f_parent this) jm_add_1 _workAreaJPanel)
            (JR.send this jm_dispose_0)))))
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addWindowListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_closeDialog_1 _evt))))]
      [janon (new (class WindowAdapter% (super-new)
        (define/public (jm_windowClosing_1 _evt) (janon_m1 this _evt))) [jclass "WindowAdapter"])])
    janon))
        (JR.send this jm_pack_0))))
    (define/public (jm_closeDialog_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setVisible_1 #f)
        (JR.send this jm_dispose_0))))))
(define (NewWorkAreaJDialog.jclassValue) NewWorkAreaJDialog%)
(JR.registerType "NewWorkAreaJDialog" NewWorkAreaJDialog%)

(define (NewWorkAreaJDialog.jinit_4 this _parent _modal _dimension _newName)
  (JR.superInit this 'jsuper_2 _parent _modal)
    
    
    
    
    
    (let ([_submitButton JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send this jm_initComponents_0)
            (JR.set-field! f_parent this _parent)
            (JR.set-field! f_xSizeJTextField this (JTextField.jnew_1 "12"))
            (JR.set-field! f_ySizeJTextField this (JTextField.jnew_1 "12"))
            (JR.set-field! f_nameJTextField this (JTextField.jnew_1 _newName))
            (JR.set-field! f_dimension this _dimension)
            (set! _submitButton (JButton.jnew_1 "Ok"))
            (JR.send _submitButton jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (void)))])
                        (send this jm_disposeNewDialog_0)))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
            (JR.send this jm_setSize_2 150 100)
            (JR.send (JR.send this jm_getContentPane_0) jm_setLayout_1 (GridLayout.jnew_2 5 2))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JLabel.jnew_1 "Please enter"))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JLabel.jnew_1 " the size."))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JLabel.jnew_1 "Name:"))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JR.get-field f_nameJTextField this))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JLabel.jnew_1 "X: "))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JR.get-field f_xSizeJTextField this))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JLabel.jnew_1 "Y: "))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JR.get-field f_ySizeJTextField this))
            (JR.send (JR.send this jm_getContentPane_0) jm_add_1 _submitButton)
            (JR.send this jm_show_0)))))
(define (NewWorkAreaJDialog.jnew_4 _parent _modal _dimension _newName)
  (define this (new NewWorkAreaJDialog% [jclass "NewWorkAreaJDialog"]))
  (NewWorkAreaJDialog.jinit_4 this _parent _modal _dimension _newName)
  this)

(define (NewWorkAreaJDialog.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (JR.send (NewWorkAreaJDialog.jnew_4 (MyFrame.jnew_0) #t (Dimension.jnew_2 100 100) "testing") jm_show_0)))))



