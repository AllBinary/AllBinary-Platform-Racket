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
;; package org.allbinary.graphics.j2me

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../org/allbinary/gui/dialog/FileJDialogListenerInterface.rkt"
  "../../../../org/allbinary/gui/dialog/HashMapJDialogListenerInterface.rkt"
  "../../../../java/awt/BorderLayout.rkt"
  "../../../../java/awt/Dimension.rkt"
  "../../../../java/awt/GridLayout.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/awt/event/KeyEvent.rkt"
  "../../../../java/awt/event/KeyListener.rkt"
  "../../../../java/awt/event/MouseAdapter.rkt"
  "../../../../java/awt/event/MouseEvent.rkt"
  "../../../../java/awt/event/WindowAdapter.rkt"
  "../../../../java/awt/event/WindowEvent.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Thread.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/allbinary/data/tree/dom/XslHelper.rkt" (XslHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/dom/DomHelper.rkt" (DomHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog.rkt" (NewWorkAreaJDialog.jnew_4)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/dialog/RotateJDialog.rkt" (RotateJDialog.jnew_2)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/WorkAreaDom.rkt" (WorkAreaDom.jnew_1)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/WorkAreaJPanel.rkt" (WorkAreaJPanel.jnew_2)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent.rkt" (MyCanvasEvent.jnew_1)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventService.rkt" (MyCanvasEventService.jm_fire_1 MyCanvasEventService.jstatic_EXPLODE MyCanvasEventService.jstatic_AUTOEXPLODE MyCanvasEventService.jstatic_CENTER)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventSource.rkt" (MyCanvasEventSource.jnew_2)])
(lazy-require ["../../../../org/allbinary/gui/dialog/FileJDialog.rkt" (FileJDialog.jnew_0)])
(lazy-require ["../../../../org/allbinary/log/LOGGING.rkt" (LOGGING.jm_contains_1 LOGGING.jstatic_MENUEVENT LOGGING.jstatic_GRAPHICSCREATION)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/GuiLog.rkt" (GuiLog.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/gui/dialog/FileJDialogListenerInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/gui/dialog/HashMapJDialogListenerInterface.rkt"))

(define MyFrame%
  (class JFrame%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.MyFrame")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_guiLog JR.null])
    (field [f_xslHelper JR.null])
    (field [f_JAVA_TEMPLATE JR.null])
    (field [f_SAVEEXTENSION JR.null])
    (field [f_JAVAEXTENSION JR.null])
    (field [f_fileJDialog JR.null])
    (field [f_rotateJDialog JR.null])
    (field [f_animateJButton JR.null])
    (field [f_autoDamageJMenuItem JR.null])
    (field [f_autoExplodeJMenuItem JR.null])
    (field [f_autoGrowJMenuItem JR.null])
    (field [f_autoRotateGenerationJMenuItem JR.null])
    (field [f_autoSheildMenuItem JR.null])
    (field [f_autoShrinkJMenuItem JR.null])
    (field [f_centerJMenuItem JR.null])
    (field [f_copyJMenuItem1 JR.null])
    (field [f_exitJMenuItem JR.null])
    (field [f_explodeAllJMenuItem JR.null])
    (field [f_exportJMenuItem1 JR.null])
    (field [f_fileJMenu JR.null])
    (field [f_frameJMenu JR.null])
    (field [f_generateJMenu JR.null])
    (field [f_insertAfterJMenuItem JR.null])
    (field [f_insertBeforeJMenuItem JR.null])
    (field [f_jButton1 JR.null])
    (field [f_jButton2 JR.null])
    (field [f_jButton3 JR.null])
    (field [f_jButton4 JR.null])
    (field [f_jButton41 JR.null])
    (field [f_jButton5 JR.null])
    (field [f_jMenu1 JR.null])
    (field [f_jMenuItem1 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_jTabbedPane JR.null])
    (field [f_jToolBar1 JR.null])
    (field [f_mainJPanel JR.null])
    (field [f_menuJMenuBar JR.null])
    (field [f_newJMenuItem JR.null])
    (field [f_nextFrameJMenuItem JR.null])
    (field [f_objectJMenu JR.null])
    (field [f_openJButton JR.null])
    (field [f_openJMenuItem JR.null])
    (field [f_playJButton JR.null])
    (field [f_previousFrameJMenuItem JR.null])
    (field [f_removeJMenuItem JR.null])
    (field [f_saveAsJMenuItem JR.null])
    (field [f_saveJButton JR.null])
    (field [f_saveJMenuItem JR.null])
    (field [f_statusJPanel JR.null])
    (field [f_stopJjButton JR.null])
    (field [f_viewJMenu JR.null])
    (field [f_zoomInJMenuItem JR.null])
    (field [f_zoomOutJMenuItem JR.null])
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jToolBar1 this (JToolBar.jnew_0))
        (JR.set-field! f_jButton2 this (JButton.jnew_0))
        (JR.set-field! f_saveJButton this (JButton.jnew_0))
        (JR.set-field! f_jButton1 this (JButton.jnew_0))
        (JR.set-field! f_openJButton this (JButton.jnew_0))
        (JR.set-field! f_jButton3 this (JButton.jnew_0))
        (JR.set-field! f_jButton4 this (JButton.jnew_0))
        (JR.set-field! f_jButton41 this (JButton.jnew_0))
        (JR.set-field! f_jButton5 this (JButton.jnew_0))
        (JR.set-field! f_animateJButton this (JButton.jnew_0))
        (JR.set-field! f_playJButton this (JButton.jnew_0))
        (JR.set-field! f_stopJjButton this (JButton.jnew_0))
        (JR.set-field! f_jPanel1 this (JPanel.jnew_0))
        (JR.set-field! f_mainJPanel this (JPanel.jnew_0))
        (JR.set-field! f_jTabbedPane this (JTabbedPane.jnew_0))
        (JR.set-field! f_statusJPanel this (JPanel.jnew_0))
        (set! MyFrame.jcell_statusJLabel (JLabel.jnew_0))
        (JR.set-field! f_menuJMenuBar this (JMenuBar.jnew_0))
        (JR.set-field! f_fileJMenu this (JMenu.jnew_0))
        (JR.set-field! f_newJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_openJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_saveJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_saveAsJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_exportJMenuItem1 this (JMenuItem.jnew_0))
        (JR.set-field! f_exitJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_viewJMenu this (JMenu.jnew_0))
        (JR.set-field! f_zoomInJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_zoomOutJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_objectJMenu this (JMenu.jnew_0))
        (JR.set-field! f_explodeAllJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_frameJMenu this (JMenu.jnew_0))
        (JR.set-field! f_previousFrameJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_nextFrameJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_removeJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_copyJMenuItem1 this (JMenuItem.jnew_0))
        (JR.set-field! f_insertAfterJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_insertBeforeJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_generateJMenu this (JMenu.jnew_0))
        (JR.set-field! f_centerJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_autoDamageJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_autoExplodeJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_autoGrowJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_jMenuItem1 this (JMenuItem.jnew_0))
        (JR.set-field! f_autoRotateGenerationJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_autoSheildMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_autoShrinkJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_jMenu1 this (JMenu.jnew_0))
        (JR.send this jm_addWindowListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_exitForm_1 _evt))))]
      [janon (new (class WindowAdapter% (super-new)
        (define/public (jm_windowClosing_1 _evt) (janon_m1 this _evt))) [jclass "WindowAdapter"])])
    janon))
        (JR.send (JR.get-field f_jButton2 this) jm_setText_1 "New")
        (JR.send (JR.get-field f_jButton2 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButton2ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_jButton2 this))
        (JR.send (JR.get-field f_saveJButton this) jm_setText_1 "Save")
        (JR.send (JR.get-field f_saveJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_saveJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_saveJButton this))
        (JR.send (JR.get-field f_jButton1 this) jm_setText_1 "Export")
        (JR.send (JR.get-field f_jButton1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButton1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_jButton1 this))
        (JR.send (JR.get-field f_openJButton this) jm_setText_1 "Open")
        (JR.send (JR.get-field f_openJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_openJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_openJButton this))
        (JR.send (JR.get-field f_jButton3 this) jm_setText_1 "Copy")
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_jButton3 this))
        (JR.send (JR.get-field f_jButton4 this) jm_setText_1 "Insert Before")
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_jButton4 this))
        (JR.send (JR.get-field f_jButton41 this) jm_setText_1 "Insert After")
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_jButton41 this))
        (JR.send (JR.get-field f_jButton5 this) jm_setText_1 "Delete")
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_jButton5 this))
        (JR.send (JR.get-field f_animateJButton this) jm_setText_1 "AnimateEdit")
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_animateJButton this))
        (JR.send (JR.get-field f_playJButton this) jm_setText_1 "Play")
        (JR.send (JR.get-field f_playJButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_playJButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_playJButton this))
        (JR.send (JR.get-field f_stopJjButton this) jm_setText_1 "Stop")
        (JR.send (JR.get-field f_stopJjButton this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_stopJjButtonMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_jToolBar1 this) jm_add_1 (JR.get-field f_stopJjButton this))
        (JR.send (JR.send this jm_getContentPane_0) jm_add_2 (JR.get-field f_jToolBar1 this) (BorderLayout.jstatic_NORTH))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.get-field f_mainJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.get-field f_jTabbedPane this) jm_setMinimumSize_1 (Dimension.jnew_2 550 400))
        (JR.send (JR.get-field f_jTabbedPane this) jm_addChangeListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jTabbedPaneStateChanged_1 _evt))))]
      [janon (new (class ChangeListener% (super-new)
        (define/public (jm_stateChanged_1 _evt) (janon_m1 this _evt))) [jclass "ChangeListener"])])
    janon))
        (JR.send (JR.get-field f_mainJPanel this) jm_add_1 (JR.get-field f_jTabbedPane this))
        (JR.send (JR.get-field f_jPanel1 this) jm_add_1 (JR.get-field f_mainJPanel this))
        (JR.send (JR.send this jm_getContentPane_0) jm_add_2 (JR.get-field f_jPanel1 this) (BorderLayout.jstatic_CENTER))
        (JR.send (JR.get-field f_statusJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (MyFrame.jstatic_statusJLabel) jm_setText_1 "Status Bar")
        (JR.send (JR.get-field f_statusJPanel this) jm_add_1 (MyFrame.jstatic_statusJLabel))
        (JR.send (JR.send this jm_getContentPane_0) jm_add_2 (JR.get-field f_statusJPanel this) (BorderLayout.jstatic_SOUTH))
        (JR.send (JR.get-field f_fileJMenu this) jm_setText_1 "File")
        (JR.send (JR.get-field f_fileJMenu this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_fileJMenuActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_newJMenuItem this) jm_setText_1 "New")
        (JR.send (JR.get-field f_newJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_newJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_newJMenuItem this))
        (JR.send (JR.get-field f_openJMenuItem this) jm_setText_1 "Open")
        (JR.send (JR.get-field f_openJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_openJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_openJMenuItem this))
        (JR.send (JR.get-field f_saveJMenuItem this) jm_setText_1 "Save")
        (JR.send (JR.get-field f_saveJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_saveJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_saveJMenuItem this))
        (JR.send (JR.get-field f_saveAsJMenuItem this) jm_setText_1 "SaveAs")
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_saveAsJMenuItem this))
        (JR.send (JR.get-field f_exportJMenuItem1 this) jm_setText_1 "Export")
        (JR.send (JR.get-field f_exportJMenuItem1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_exportJMenuItem1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_exportJMenuItem1 this))
        (JR.send (JR.get-field f_exitJMenuItem this) jm_setText_1 "Exit")
        (JR.send (JR.get-field f_exitJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_exitJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_exitJMenuItem this))
        (JR.send (JR.get-field f_menuJMenuBar this) jm_add_1 (JR.get-field f_fileJMenu this))
        (JR.send (JR.get-field f_viewJMenu this) jm_setText_1 "View")
        (JR.send (JR.get-field f_zoomInJMenuItem this) jm_setText_1 "Zoom In")
        (JR.send (JR.get-field f_zoomInJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_zoomInJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_viewJMenu this) jm_add_1 (JR.get-field f_zoomInJMenuItem this))
        (JR.send (JR.get-field f_zoomOutJMenuItem this) jm_setText_1 "Zoom Out")
        (JR.send (JR.get-field f_zoomOutJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_zoomOutJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_viewJMenu this) jm_add_1 (JR.get-field f_zoomOutJMenuItem this))
        (JR.send (JR.get-field f_menuJMenuBar this) jm_add_1 (JR.get-field f_viewJMenu this))
        (JR.send (JR.get-field f_objectJMenu this) jm_setText_1 "Objects")
        (JR.send (JR.get-field f_explodeAllJMenuItem this) jm_setText_1 "Explode All")
        (JR.send (JR.get-field f_explodeAllJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_explodeAllJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_objectJMenu this) jm_add_1 (JR.get-field f_explodeAllJMenuItem this))
        (JR.send (JR.get-field f_menuJMenuBar this) jm_add_1 (JR.get-field f_objectJMenu this))
        (JR.send (JR.get-field f_frameJMenu this) jm_setText_1 "Frame")
        (JR.send (JR.get-field f_frameJMenu this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_frameJMenuActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_previousFrameJMenuItem this) jm_setText_1 "Previous")
        (JR.send (JR.get-field f_frameJMenu this) jm_add_1 (JR.get-field f_previousFrameJMenuItem this))
        (JR.send (JR.get-field f_nextFrameJMenuItem this) jm_setText_1 (JR.get-field f_NEXT (CommonLabels.jm_getInstance_0)))
        (JR.send (JR.get-field f_frameJMenu this) jm_add_1 (JR.get-field f_nextFrameJMenuItem this))
        (JR.send (JR.get-field f_removeJMenuItem this) jm_setText_1 "Remove")
        (JR.send (JR.get-field f_frameJMenu this) jm_add_1 (JR.get-field f_removeJMenuItem this))
        (JR.send (JR.get-field f_copyJMenuItem1 this) jm_setText_1 "Copy")
        (JR.send (JR.get-field f_frameJMenu this) jm_add_1 (JR.get-field f_copyJMenuItem1 this))
        (JR.send (JR.get-field f_insertAfterJMenuItem this) jm_setText_1 "Ins After")
        (JR.send (JR.get-field f_frameJMenu this) jm_add_1 (JR.get-field f_insertAfterJMenuItem this))
        (JR.send (JR.get-field f_insertBeforeJMenuItem this) jm_setText_1 "Ins Before")
        (JR.send (JR.get-field f_frameJMenu this) jm_add_1 (JR.get-field f_insertBeforeJMenuItem this))
        (JR.send (JR.get-field f_menuJMenuBar this) jm_add_1 (JR.get-field f_frameJMenu this))
        (JR.send (JR.get-field f_generateJMenu this) jm_setText_1 "Generate")
        (JR.send (JR.get-field f_centerJMenuItem this) jm_setText_1 "Center")
        (JR.send (JR.get-field f_centerJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_centerJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_centerJMenuItem this))
        (JR.send (JR.get-field f_autoDamageJMenuItem this) jm_setText_1 "Damage")
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_autoDamageJMenuItem this))
        (JR.send (JR.get-field f_autoExplodeJMenuItem this) jm_setText_1 "Explode")
        (JR.send (JR.get-field f_autoExplodeJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_autoExplodeJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_autoExplodeJMenuItem this))
        (JR.send (JR.get-field f_autoGrowJMenuItem this) jm_setText_1 "Grow")
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_autoGrowJMenuItem this))
        (JR.send (JR.get-field f_jMenuItem1 this) jm_setText_1 "Mirror")
        (JR.send (JR.get-field f_jMenuItem1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jMenuItem1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_jMenuItem1 this))
        (JR.send (JR.get-field f_autoRotateGenerationJMenuItem this) jm_setText_1 "Rotate")
        (JR.send (JR.get-field f_autoRotateGenerationJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_autoRotateGenerationJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_autoRotateGenerationJMenuItem this))
        (JR.send (JR.get-field f_autoSheildMenuItem this) jm_setText_1 "Shield")
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_autoSheildMenuItem this))
        (JR.send (JR.get-field f_autoShrinkJMenuItem this) jm_setText_1 "Shrink")
        (JR.send (JR.get-field f_generateJMenu this) jm_add_1 (JR.get-field f_autoShrinkJMenuItem this))
        (JR.send (JR.get-field f_menuJMenuBar this) jm_add_1 (JR.get-field f_generateJMenu this))
        (JR.send (JR.get-field f_jMenu1 this) jm_setText_1 "Help")
        (JR.send (JR.get-field f_menuJMenuBar this) jm_add_1 (JR.get-field f_jMenu1 this))
        (JR.send this jm_setJMenuBar_1 (JR.get-field f_menuJMenuBar this))
        (JR.send this jm_pack_0))))
    (define/public (jm_explodeAllJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "explodeAllJMenuItemMousePressed" _e)))])
            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_EXPLODE) JR.null)))))))
    (define/public (jm_autoExplodeJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "autoExplodeJMenuItemMousePressed" _e)))])
            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_AUTOEXPLODE) JR.null)))))))
    (define/public (jm_stopJjButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_stop_0))))
    (define/public (jm_playJButtonMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_play_0))))
    (define/public (jm_autoRotateGenerationJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rotateJDialog this) jm_setVisible_1 #t))))
    (define/public (jm_zoomOutJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_changeZoom_1 (JR.i32 (- 1))))))
    (define/public (jm_zoomInJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_changeZoom_1 1))))
    (define/public (jm_openJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_openGraphics_0))))
    (define/public (jm_exportJMenuItem1ActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_export_0))))
    (define/public (jm_saveJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_save_0))))
    (define/public (jm_jTabbedPaneStateChanged_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateSelectedWorkArea_0))))
    (define/public (jm_frameJMenuActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_exitJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (System.jm_exit_1 0))))
    (define/public (jm_newJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_newGraphics_0))))
    (define/public (jm_fileJMenuActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_exitForm_1 _evt)
    (let ()
      (let/ec jreturn
        (System.jm_exit_1 0))))
    (define/public (jm_openJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_openGraphics_0))))
    (define/public (jm_jButton2ActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_newGraphics_0))))
    (define/public (jm_centerJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "centerJMenuItemActionPerformed" _e)))])
            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_CENTER) JR.null)))))))
    (define/public (jm_saveJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_save_0))))
    (define/public (jm_jButton1ActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_export_0))))
    (define/public (jm_jMenuItem1ActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "centerJMenuItemActionPerformed" _e)))])
            (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_autoMirror_0)))))
    (define/public (jm_onFiles_1 _files)
    (let ([_document JR.null][_workAreaJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onFiles" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Reading: " (JR.str _files)) this "onFiles")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _files))
                    (let/ec jcontinue
                (set! _document (JR.send (DomHelper.jm_getInstance_0) jm_createDocument_1 (vector-ref _files _index)))
                (set! _workAreaJPanel (WorkAreaJPanel.jnew_2 (WorkAreaDom.jnew_1 _document) (JR.send this jm_getSize_0)))
                (JR.send _workAreaJPanel jm_setLayout_1 (GridLayout.jnew_2 1 1))
                (JR.send this jm_add_1 _workAreaJPanel))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_fileJDialog this) jm_setVisible_1 #f)))))
    (define/public (jm_newGraphics_0)
    (let ([_newName JR.null][_dim JR.null][_newDialog JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "newJMenuItemActionPerformed" _e)))))])
            (set! _newName (JR.concat "graphic" (JR.str (MyFrame.jstatic_numberOfWorkAreas))))
            (set! _dim (JR.send this jm_getSize_0))
            (set! _newDialog (NewWorkAreaJDialog.jnew_4 this #f _dim _newName))))))
    (define/public (jm_openGraphics_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "open" _e)))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "openImageJMenuItemActionPerformed")
            (JR.send (JR.get-field f_fileJDialog this) jm_setVisible_1 #t)))))
    (define/public (jm_export_0)
    (let ([_workAreaJPanel JR.null][_file JR.null][_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "export" _e)))))])
            (set! _workAreaJPanel (JR.send (JR.get-field f_jTabbedPane this) jm_getSelectedComponent_0))
            (set! _file (File.jnew_1 (JR.concat (JR.concat (JR.concat (MyFrame.jstatic_SAVE_PATH) "/") (JR.send _workAreaJPanel jm_getName_0)) (JR.get-field f_JAVAEXTENSION this))))
            (set! _document (JR.send _workAreaJPanel jm_toDocument_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Export: " (JR.send (DomHelper.jm_getInstance_0) jm_toString_1 _document)) this "exportJMenuItem1ActionPerformed")
            (JR.send (JR.get-field f_xslHelper this) jm_export_3 _file (JR.concat (JR.concat (MyFrame.jstatic_TEMPLATE_EXPORT_PATH) "/") (JR.get-field f_JAVA_TEMPLATE this)) _document)))))
    (define/public (jm_save_0)
    (let ([_workAreaJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)) _e)))))])
            (set! _workAreaJPanel (JR.send (JR.get-field f_jTabbedPane this) jm_getSelectedComponent_0))
            (JR.send (DomHelper.jm_getInstance_0) jm_save_2 (File.jnew_1 (JR.concat (JR.concat (JR.concat (MyFrame.jstatic_SAVE_PATH) "/") (JR.send _workAreaJPanel jm_getName_0)) (JR.get-field f_SAVEEXTENSION this))) (JR.send _workAreaJPanel jm_toDocument_0))))))
    (define/public (jm_onHashMap_1 _hashMap)
    (let ([_angleIncrementInteger JR.null][_totalRotationInteger JR.null])
      (let/ec jreturn
        (set! _angleIncrementInteger (JR.send _hashMap jm_get_1 (Integer.jm_valueOf_1 0)))
        (set! _totalRotationInteger (JR.send _hashMap jm_get_1 (Integer.jm_valueOf_1 1)))
        (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_autoRotate_2 (JR.i32 (JR.toIntegral _angleIncrementInteger)) (JR.i32 (JR.toIntegral _totalRotationInteger))))))
    (define/public (jm_getSelectedWorkArea_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_jTabbedPane this) jm_getSelectedComponent_0)))))
    (define/public (jm_updateSelectedWorkArea_0)
    (let ([_numberOfTabs JR.null][_workAreaJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (set! _numberOfTabs (JR.send (JR.get-field f_jTabbedPane this) jm_getTabCount_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfTabs)
                (let/ec jcontinue
            (set! _workAreaJPanel (JR.send (JR.get-field f_jTabbedPane this) jm_getComponentAt_1 _index))
            (JR.send _workAreaJPanel jm_deselect_0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _workAreaJPanel (JR.send (JR.get-field f_jTabbedPane this) jm_getSelectedComponent_0))
        (when (not (JR.null? _workAreaJPanel))
            (begin
            (JR.send _workAreaJPanel jm_select_0))))))
    (define/public (jm_add_1 _newCanvasInterface)
    (let ([_animationThread JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_GRAPHICSCREATION))
                (begin
                (JR.send (JR.get-field f_guiLog this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "addNewCanvas" _e)))))])
            (set! MyFrame.jcell_numberOfWorkAreas (JR.i32 (+ (MyFrame.jstatic_numberOfWorkAreas) 1)))
            (when (= (MyFrame.jstatic_numberOfWorkAreas) (MyFrame.jstatic_MAXWORKAREAS))
                (begin
                (raise (JR.newException "Exception"))))
            (JR.send (JR.get-field f_jTabbedPane this) jm_addTab_2 (JR.send _newCanvasInterface jm_getName_0) _newCanvasInterface)
            (JR.send (JR.get-field f_jTabbedPane this) jm_setSelectedComponent_1 _newCanvasInterface)
            (set! _animationThread (Thread.jnew_1 _newCanvasInterface))
            (JR.send _animationThread jm_start_0)
            (JR.send this jm_updateSelectedWorkArea_0)))))
    (define/public (jm_keyPressed_1 _keyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getSelectedWorkArea_0) jm_keyPressed_1 _keyEvent))))
    (define/public (jm_keyReleased_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyTyped_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (MyFrame.jclassValue) MyFrame%)
(JR.registerType "MyFrame" MyFrame%)

(define MyFrame.jcell_MAXWORKAREAS 'jnone)
(define (MyFrame.jstatic_MAXWORKAREAS)
  (when (eq? MyFrame.jcell_MAXWORKAREAS 'jnone) (set! MyFrame.jcell_MAXWORKAREAS 10))
  MyFrame.jcell_MAXWORKAREAS)
(define (MyFrame.jsetstatic_MAXWORKAREAS value) (set! MyFrame.jcell_MAXWORKAREAS value))

(define MyFrame.jcell_numberOfWorkAreas 'jnone)
(define (MyFrame.jstatic_numberOfWorkAreas)
  (when (eq? MyFrame.jcell_numberOfWorkAreas 'jnone) (set! MyFrame.jcell_numberOfWorkAreas 0))
  MyFrame.jcell_numberOfWorkAreas)
(define (MyFrame.jsetstatic_numberOfWorkAreas value) (set! MyFrame.jcell_numberOfWorkAreas value))

(define MyFrame.jcell_PATH 'jnone)
(define (MyFrame.jstatic_PATH)
  (when (eq? MyFrame.jcell_PATH 'jnone) (set! MyFrame.jcell_PATH "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"))
  MyFrame.jcell_PATH)
(define (MyFrame.jsetstatic_PATH value) (set! MyFrame.jcell_PATH value))

(define MyFrame.jcell_SAVE_PATH 'jnone)
(define (MyFrame.jstatic_SAVE_PATH)
  (when (eq? MyFrame.jcell_SAVE_PATH 'jnone) (set! MyFrame.jcell_SAVE_PATH (JR.concat (MyFrame.jstatic_PATH) "/save")))
  MyFrame.jcell_SAVE_PATH)
(define (MyFrame.jsetstatic_SAVE_PATH value) (set! MyFrame.jcell_SAVE_PATH value))

(define MyFrame.jcell_TEMPLATE_EXPORT_PATH 'jnone)
(define (MyFrame.jstatic_TEMPLATE_EXPORT_PATH)
  (when (eq? MyFrame.jcell_TEMPLATE_EXPORT_PATH 'jnone) (set! MyFrame.jcell_TEMPLATE_EXPORT_PATH (JR.concat (MyFrame.jstatic_PATH) "/templates/export")))
  MyFrame.jcell_TEMPLATE_EXPORT_PATH)
(define (MyFrame.jsetstatic_TEMPLATE_EXPORT_PATH value) (set! MyFrame.jcell_TEMPLATE_EXPORT_PATH value))

(define MyFrame.jcell_statusJLabel 'jnone)
(define (MyFrame.jstatic_statusJLabel)
  (when (eq? MyFrame.jcell_statusJLabel 'jnone) (set! MyFrame.jcell_statusJLabel JR.null))
  MyFrame.jcell_statusJLabel)
(define (MyFrame.jsetstatic_statusJLabel value) (set! MyFrame.jcell_statusJLabel value))

(define (MyFrame.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_guiLog this (GuiLog.jm_getInstance_0))
    (set-field! f_xslHelper this (XslHelper.jm_getInstance_0))
    (set-field! f_JAVA_TEMPLATE this "svgExport.xsl")
    (set-field! f_SAVEEXTENSION this ".gxml")
    (set-field! f_JAVAEXTENSION this ".javax")
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.send this jm_setSize_1 (Dimension.jnew_2 550 400))
        (JR.send (JR.get-field f_mainJPanel this) jm_setSize_1 (Dimension.jnew_2 550 400))
        (JR.send (JR.get-field f_jTabbedPane this) jm_setSize_1 (Dimension.jnew_2 550 400))
        (JR.set-field! f_fileJDialog this (FileJDialog.jnew_0))
        (JR.send (JR.get-field f_fileJDialog this) jm_addFinishedListener_1 this)
        (JR.set-field! f_rotateJDialog this (RotateJDialog.jnew_2 this #f)))))
(define (MyFrame.jnew_0)
  (define this (new MyFrame% [jclass "MyFrame"]))
  (MyFrame.jinit_0 this)
  this)

(define (MyFrame.jm_main_1 _args)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION (CommonStrings.jm_getInstance_0)) JR.null "main" _e)))])
            (AngleFactory.jm_getInstance_0)
            (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_init_0)
            (JR.send (MyFrame.jnew_0) jm_show_0)))))



