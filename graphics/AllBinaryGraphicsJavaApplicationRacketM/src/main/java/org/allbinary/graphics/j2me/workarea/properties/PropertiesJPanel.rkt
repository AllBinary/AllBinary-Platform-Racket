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
;; package org.allbinary.graphics.j2me.workarea.properties

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Font.rkt"
  "../../../../../../java/awt/GridLayout.rkt")
(provide (all-defined-out))

(define PropertiesJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel")
    (field [f_rotateJButton JR.null])
    (field [f_copyVerticalJButton JR.null])
    (field [f_leftJButton JR.null])
    (field [f_rotateJPanel JR.null])
    (field [f_angleJTextField JR.null])
    (field [f_workAreaPropertiesJPanel JR.null])
    (field [f_modifierJPanel JR.null])
    (field [f_upJButton JR.null])
    (field [f_jPanel8 JR.null])
    (field [f_downJButton JR.null])
    (field [f_jPanel7 JR.null])
    (field [f_rightJButton JR.null])
    (field [f_copyHorizontalJButton JR.null])
    (define/public (jm_set_1 _panel)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_add_1 _panel)
        (JR.send this jm_repaint_0))))
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_workAreaPropertiesJPanel this (JPanel.jnew_0))
        (JR.set-field! f_modifierJPanel this (JPanel.jnew_0))
        (JR.set-field! f_copyVerticalJButton this (JButton.jnew_0))
        (JR.set-field! f_copyHorizontalJButton this (JButton.jnew_0))
        (JR.set-field! f_rotateJPanel this (JPanel.jnew_0))
        (JR.set-field! f_rotateJButton this (JButton.jnew_0))
        (JR.set-field! f_angleJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jPanel7 this (JPanel.jnew_0))
        (JR.set-field! f_upJButton this (JButton.jnew_0))
        (JR.set-field! f_downJButton this (JButton.jnew_0))
        (JR.set-field! f_jPanel8 this (JPanel.jnew_0))
        (JR.set-field! f_leftJButton this (JButton.jnew_0))
        (JR.set-field! f_rightJButton this (JButton.jnew_0))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 2 1))
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_setLayout_1 (GridLayout.jnew_0))
        (JR.send this jm_add_1 (JR.get-field f_workAreaPropertiesJPanel this))
        (JR.send (JR.get-field f_modifierJPanel this) jm_setLayout_1 (GridLayout.jnew_2 6 0))
        (JR.send (JR.get-field f_copyVerticalJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_copyVerticalJButton this) jm_setText_1 "Copy Vertical")
        (JR.send (JR.get-field f_modifierJPanel this) jm_add_1 (JR.get-field f_copyVerticalJButton this))
        (JR.send (JR.get-field f_copyHorizontalJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_copyHorizontalJButton this) jm_setText_1 "Copy Horizontal")
        (JR.send (JR.get-field f_modifierJPanel this) jm_add_1 (JR.get-field f_copyHorizontalJButton this))
        (JR.send (JR.get-field f_rotateJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 2))
        (JR.send (JR.get-field f_rotateJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_rotateJButton this) jm_setText_1 "Rotate")
        (JR.send (JR.get-field f_rotateJPanel this) jm_add_1 (JR.get-field f_rotateJButton this))
        (JR.send (JR.get-field f_angleJTextField this) jm_setText_1 "Angle")
        (JR.send (JR.get-field f_rotateJPanel this) jm_add_1 (JR.get-field f_angleJTextField this))
        (JR.send (JR.get-field f_modifierJPanel this) jm_add_1 (JR.get-field f_rotateJPanel this))
        (JR.send (JR.get-field f_jPanel7 this) jm_setLayout_1 (GridLayout.jnew_2 1 2))
        (JR.send (JR.get-field f_upJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_upJButton this) jm_setText_1 "Up")
        (JR.send (JR.get-field f_jPanel7 this) jm_add_1 (JR.get-field f_upJButton this))
        (JR.send (JR.get-field f_downJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_downJButton this) jm_setText_1 "Down")
        (JR.send (JR.get-field f_jPanel7 this) jm_add_1 (JR.get-field f_downJButton this))
        (JR.send (JR.get-field f_modifierJPanel this) jm_add_1 (JR.get-field f_jPanel7 this))
        (JR.send (JR.get-field f_jPanel8 this) jm_setLayout_1 (GridLayout.jnew_2 1 2))
        (JR.send (JR.get-field f_leftJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_leftJButton this) jm_setText_1 "Left")
        (JR.send (JR.get-field f_jPanel8 this) jm_add_1 (JR.get-field f_leftJButton this))
        (JR.send (JR.get-field f_rightJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_rightJButton this) jm_setText_1 "Right")
        (JR.send (JR.get-field f_jPanel8 this) jm_add_1 (JR.get-field f_rightJButton this))
        (JR.send (JR.get-field f_modifierJPanel this) jm_add_1 (JR.get-field f_jPanel8 this))
        (JR.send this jm_add_1 (JR.get-field f_modifierJPanel this)))))))
(define (PropertiesJPanel.jclassValue) PropertiesJPanel%)
(JR.registerType "PropertiesJPanel" PropertiesJPanel%)

(define (PropertiesJPanel.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (PropertiesJPanel.jnew_0)
  (define this (new PropertiesJPanel% [jclass "PropertiesJPanel"]))
  (PropertiesJPanel.jinit_0 this)
  this)



