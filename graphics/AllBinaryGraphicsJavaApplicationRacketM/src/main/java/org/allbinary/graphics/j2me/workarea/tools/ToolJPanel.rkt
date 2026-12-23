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
;; package org.allbinary.graphics.j2me.workarea.tools

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Font.rkt"
  "../../../../../../java/awt/GridLayout.rkt"
  "../../../../../../java/awt/event/MouseAdapter.rkt"
  "../../../../../../java/awt/event/MouseEvent.rkt")
(lazy-require ["./LinesGraphicItem.rkt" (LinesGraphicItem.jm_getStaticName_0)])
(lazy-require ["./ToolFactory.rkt" (ToolFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define ToolJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel")
    (field [f_arcJButton JR.null])
    (field [f_charJButton JR.null])
    (field [f_colorJList JR.null])
    (field [f_colorJPanel JR.null])
    (field [f_dottedArcJButton JR.null])
    (field [f_dottedFillArcJButton JR.null])
    (field [f_dottedFillRectJButton JR.null])
    (field [f_dottedFillRountRectJButton JR.null])
    (field [f_dottedLineJButton JR.null])
    (field [f_dottedRectButton JR.null])
    (field [f_fillArcJButton JR.null])
    (field [f_fillRectJButton JR.null])
    (field [f_fillRoundRectJButton JR.null])
    (field [f_imageJButton JR.null])
    (field [f_lineJButton JR.null])
    (field [f_rectJButton JR.null])
    (field [f_roundRectJButton JR.null])
    (field [f_stringJButton JR.null])
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lineJButton this (JButton.jnew_0))
        (JR.set-field! f_rectJButton this (JButton.jnew_0))
        (JR.set-field! f_arcJButton this (JButton.jnew_0))
        (JR.set-field! f_stringJButton this (JButton.jnew_0))
        (JR.set-field! f_charJButton this (JButton.jnew_0))
        (JR.set-field! f_roundRectJButton this (JButton.jnew_0))
        (JR.set-field! f_imageJButton this (JButton.jnew_0))
        (JR.set-field! f_fillArcJButton this (JButton.jnew_0))
        (JR.set-field! f_fillRectJButton this (JButton.jnew_0))
        (JR.set-field! f_fillRoundRectJButton this (JButton.jnew_0))
        (JR.set-field! f_dottedLineJButton this (JButton.jnew_0))
        (JR.set-field! f_dottedRectButton this (JButton.jnew_0))
        (JR.set-field! f_dottedArcJButton this (JButton.jnew_0))
        (JR.set-field! f_dottedFillRectJButton this (JButton.jnew_0))
        (JR.set-field! f_dottedFillArcJButton this (JButton.jnew_0))
        (JR.set-field! f_dottedFillRountRectJButton this (JButton.jnew_0))
        (JR.set-field! f_colorJPanel this (JPanel.jnew_0))
        (JR.set-field! f_colorJList this (JList.jnew_0))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 17 1))
        (JR.send (JR.get-field f_lineJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_lineJButton this) jm_setText_1 (LinesGraphicItem.jm_getStaticName_0))
        (JR.send (JR.get-field f_lineJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_lineJButtonMouseClicked_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mouseClicked_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_lineJButton this))
        (JR.send (JR.get-field f_rectJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_rectJButton this) jm_setText_1 "Rect")
        (JR.send (JR.get-field f_rectJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_rectJButtonMouseClicked_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mouseClicked_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_rectJButton this))
        (JR.send (JR.get-field f_arcJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_arcJButton this) jm_setText_1 "Arc")
        (JR.send (JR.get-field f_arcJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_arcJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_arcJButton this))
        (JR.send (JR.get-field f_stringJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_stringJButton this) jm_setText_1 "String")
        (JR.send (JR.get-field f_stringJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_stringJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_stringJButton this))
        (JR.send (JR.get-field f_charJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_charJButton this) jm_setText_1 "Char")
        (JR.send (JR.get-field f_charJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_charJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_charJButton this))
        (JR.send (JR.get-field f_roundRectJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_roundRectJButton this) jm_setText_1 "Round Rect")
        (JR.send (JR.get-field f_roundRectJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_roundRectJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_roundRectJButton this))
        (JR.send (JR.get-field f_imageJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_imageJButton this) jm_setText_1 "Image")
        (JR.send (JR.get-field f_imageJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_imageJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_imageJButton this))
        (JR.send (JR.get-field f_fillArcJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_fillArcJButton this) jm_setText_1 "Fill Arc")
        (JR.send (JR.get-field f_fillArcJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_fillArcJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_fillArcJButton this))
        (JR.send (JR.get-field f_fillRectJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_fillRectJButton this) jm_setText_1 "Fill Rect")
        (JR.send (JR.get-field f_fillRectJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_fillRectJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_fillRectJButton this))
        (JR.send (JR.get-field f_fillRoundRectJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_fillRoundRectJButton this) jm_setText_1 "Fill Rnd Rect")
        (JR.send (JR.get-field f_fillRoundRectJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_fillRoundRectJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_fillRoundRectJButton this))
        (JR.send (JR.get-field f_dottedLineJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_dottedLineJButton this) jm_setText_1 "Dot Line")
        (JR.send (JR.get-field f_dottedLineJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_dottedLineJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_dottedLineJButton this))
        (JR.send (JR.get-field f_dottedRectButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_dottedRectButton this) jm_setText_1 "Dot Rect")
        (JR.send (JR.get-field f_dottedRectButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_dottedRectButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_dottedRectButton this))
        (JR.send (JR.get-field f_dottedArcJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_dottedArcJButton this) jm_setText_1 "Dot Arc")
        (JR.send (JR.get-field f_dottedArcJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_dottedArcJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_dottedArcJButton this))
        (JR.send (JR.get-field f_dottedFillRectJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_dottedFillRectJButton this) jm_setText_1 "Dot Fill Rect")
        (JR.send (JR.get-field f_dottedFillRectJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_dottedFillRectJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_dottedFillRectJButton this))
        (JR.send (JR.get-field f_dottedFillArcJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_dottedFillArcJButton this) jm_setText_1 "Dot Fill Arc")
        (JR.send (JR.get-field f_dottedFillArcJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_dottedFillArcJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_dottedFillArcJButton this))
        (JR.send (JR.get-field f_dottedFillRountRectJButton this) jm_setFont_1 (Font.jnew_3 "Dialog" 0 10))
        (JR.send (JR.get-field f_dottedFillRountRectJButton this) jm_setText_1 "Dot Fill Rnd Rect")
        (JR.send (JR.get-field f_dottedFillRountRectJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_dottedFillRountRectJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_dottedFillRountRectJButton this))
        (JR.send (JR.get-field f_colorJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (JR.send (JR.get-field f_colorJPanel this) jm_add_1 (JR.get-field f_colorJList this))
        (JR.send this jm_add_1 (JR.get-field f_colorJPanel this)))))
    (define/public (jm_dottedFillRountRectJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_dottedFillRountRectJButton this) jm_getText_0)))))
    (define/public (jm_dottedFillArcJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_dottedFillArcJButton this) jm_getText_0)))))
    (define/public (jm_dottedFillRectJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_dottedFillRectJButton this) jm_getText_0)))))
    (define/public (jm_dottedArcJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_dottedArcJButton this) jm_getText_0)))))
    (define/public (jm_dottedRectButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_dottedRectButton this) jm_getText_0)))))
    (define/public (jm_dottedLineJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_dottedLineJButton this) jm_getText_0)))))
    (define/public (jm_fillRoundRectJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_fillRoundRectJButton this) jm_getText_0)))))
    (define/public (jm_fillRectJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_fillRectJButton this) jm_getText_0)))))
    (define/public (jm_fillArcJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_fillArcJButton this) jm_getText_0)))))
    (define/public (jm_imageJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_imageJButton this) jm_getText_0)))))
    (define/public (jm_roundRectJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_roundRectJButton this) jm_getText_0)))))
    (define/public (jm_charJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_charJButton this) jm_getText_0)))))
    (define/public (jm_stringJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_stringJButton this) jm_getText_0)))))
    (define/public (jm_arcJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_arcJButton this) jm_getText_0)))))
    (define/public (jm_rectJButtonMouseClicked_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_rectJButton this) jm_getText_0)))))
    (define/public (jm_lineJButtonMouseClicked_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (ToolFactory.jm_getInstance_0) jm_setSelectedTool_1 (JR.send (JR.get-field f_lineJButton this) jm_getText_0)))))))
(define (ToolJPanel.jclassValue) ToolJPanel%)
(JR.registerType "ToolJPanel" ToolJPanel%)

(define (ToolJPanel.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (ToolJPanel.jnew_0)
  (define this (new ToolJPanel% [jclass "ToolJPanel"]))
  (ToolJPanel.jinit_0 this)
  this)



