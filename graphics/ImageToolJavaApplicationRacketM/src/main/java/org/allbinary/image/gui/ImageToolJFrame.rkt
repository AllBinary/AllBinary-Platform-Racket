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
;; package org.allbinary.image.gui

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/util/Comparator.rkt"
  "../../../../org/allbinary/gui/dialog/FileJDialogListenerInterface.rkt"
  "../../../../java/awt/Dimension.rkt"
  "../../../../java/awt/GridLayout.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Short.rkt")
(lazy-require ["../../../../org/allbinary/gui/dialog/FileJDialog.rkt" (FileJDialog.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageProcessorInput.rkt" (ImageProcessorInput.jnew_2)])
(lazy-require ["../../../../org/allbinary/media/image/analysis/ColorRange.rkt" (ColorRange.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/analysis/ImageAnalysis.rkt" (ImageAnalysis.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/jdesktop/layout/GroupLayout.rkt" (GroupLayout.jnew_1 GroupLayout.jstatic_LEADING GroupLayout.jstatic_TRAILING GroupLayout.jstatic_BASELINE GroupLayout.jstatic_PREFERRED_SIZE GroupLayout.jstatic_DEFAULT_SIZE)])
(lazy-require ["../../../../org/jdesktop/layout/LayoutStyle.rkt" (LayoutStyle.jstatic_RELATED)])
(lazy-require ["./ImageUnifierJPanel.rkt" (ImageUnifierJPanel.jnew_1)])
(lazy-require ["./ImageAnalysisResultsJPanel.rkt" (ImageAnalysisResultsJPanel.jnew_1)])
(lazy-require ["./RotationSpriteImageJPanel.rkt" (RotationSpriteImageJPanel.jnew_1)])
(lazy-require ["./SpriteSplitterImageJPanel.rkt" (SpriteSplitterImageJPanel.jnew_1)])
(lazy-require ["./RotationImageJPanel.rkt" (RotationImageJPanel.jnew_1)])
(lazy-require ["./ResizeImageJPanel.rkt" (ResizeImageJPanel.jnew_1)])
(lazy-require ["./CreateIconImagesJPanel.rkt" (CreateIconImagesJPanel.jnew_1)])
(lazy-require ["./CanvasImageJPanel.rkt" (CanvasImageJPanel.jnew_1)])
(lazy-require ["./MirrorSpriteImageJPanel.rkt" (MirrorSpriteImageJPanel.jnew_1)])
(lazy-require ["./MirrorImageJPanel.rkt" (MirrorImageJPanel.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/gui/dialog/FileJDialogListenerInterface.rkt"))

(define ImageToolJFrame%
  (class JFrame%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.ImageToolJFrame")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_fileJDialog JR.null])
    (field [f_imageProcessorInput JR.null])
    (field [f_analysisActionJDialog JR.null])
    (field [f_analyzeJMenuItem JR.null])
    (field [f_blueJLabel JR.null])
    (field [f_colorRangeJLabel JR.null])
    (field [f_createStripImageJMenuItem JR.null])
    (field [f_fileJMenu JR.null])
    (field [f_generateSpriteSplitterMenuItem JR.null])
    (field [f_generateRotationMenuItem JR.null])
    (field [f_generateMirrorSpriteMenuItem JR.null])
    (field [f_generateRotationSpriteJMenuItem JR.null])
    (field [f_greenJLabel JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_mainJMenuBar JR.null])
    (field [f_maxBlueJTextField JR.null])
    (field [f_maxGreenJTextField JR.null])
    (field [f_maxJLabel JR.null])
    (field [f_maxRedJTextField JR.null])
    (field [f_minBlueJTextField JR.null])
    (field [f_minGreenJTextField JR.null])
    (field [f_minJLabel JR.null])
    (field [f_minRedJTextField JR.null])
    (field [f_mirrorJMenuItem JR.null])
    (field [f_okJButton JR.null])
    (field [f_openImageJMenuItem JR.null])
    (field [f_processingJMenu JR.null])
    (field [f_redJLabel JR.null])
    (field [f_scaleImagesJMenuItem JR.null])
    (field [f_canvasImagesJMenuItem JR.null])
    (field [f_createIconImagesJMenuItem JR.null])
    (field [f_titleJLabel JR.null])
    (define/public (jm_initComponents_0)
    (let ([_analysisActionJDialogLayout JR.null])
      (let/ec jreturn
        (JR.set-field! f_analysisActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_colorRangeJLabel this (JLabel.jnew_0))
        (JR.set-field! f_redJLabel this (JLabel.jnew_0))
        (JR.set-field! f_minJLabel this (JLabel.jnew_0))
        (JR.set-field! f_maxJLabel this (JLabel.jnew_0))
        (JR.set-field! f_greenJLabel this (JLabel.jnew_0))
        (JR.set-field! f_blueJLabel this (JLabel.jnew_0))
        (JR.set-field! f_minRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_minBlueJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxBlueJTextField this (JTextField.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_minGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jPanel1 this (JPanel.jnew_0))
        (JR.set-field! f_mainJMenuBar this (JMenuBar.jnew_0))
        (JR.set-field! f_fileJMenu this (JMenu.jnew_0))
        (JR.set-field! f_openImageJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_processingJMenu this (JMenu.jnew_0))
        (JR.set-field! f_analyzeJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_generateSpriteSplitterMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_generateRotationMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_generateMirrorSpriteMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_generateRotationSpriteJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_createStripImageJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_mirrorJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_scaleImagesJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_canvasImagesJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_createIconImagesJMenuItem this (JMenuItem.jnew_0))
        (JR.send (JR.get-field f_analysisActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 350 250))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "              Color At Action Options            ")
        (JR.send (JR.get-field f_colorRangeJLabel this) jm_setText_1 "Color Range")
        (JR.send (JR.get-field f_redJLabel this) jm_setText_1 "Red:")
        (JR.send (JR.get-field f_minJLabel this) jm_setText_1 "Minimum")
        (JR.send (JR.get-field f_maxJLabel this) jm_setText_1 "Maximum")
        (JR.send (JR.get-field f_greenJLabel this) jm_setText_1 "Green:")
        (JR.send (JR.get-field f_blueJLabel this) jm_setText_1 "Blue:")
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _analysisActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_analysisActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_analysisActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _analysisActionJDialogLayout)
        (JR.send _analysisActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createSequentialGroup_0) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.get-field f_blueJLabel this)) jm_add_1 (JR.get-field f_greenJLabel this)) jm_add_1 (JR.get-field f_redJLabel this)) jm_add_1 (JR.get-field f_colorRangeJLabel this))) jm_add_3 29 29 29) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_5 (GroupLayout.jstatic_TRAILING) (JR.get-field f_minJLabel this) (GroupLayout.jstatic_DEFAULT_SIZE) 58 (Short.jstatic_MAX_VALUE)) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_2 (GroupLayout.jstatic_TRAILING) #f) jm_add_2 (GroupLayout.jstatic_LEADING) (JR.get-field f_minBlueJTextField this)) jm_add_2 (GroupLayout.jstatic_LEADING) (JR.get-field f_minGreenJTextField this)) jm_add_5 (GroupLayout.jstatic_LEADING) (JR.get-field f_minRedJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 42 (Short.jstatic_MAX_VALUE)) jm_add_2 (GroupLayout.jstatic_LEADING) (JR.get-field f_okJButton this)))) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_TRAILING)) jm_add_2 (GroupLayout.jstatic_LEADING) (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createSequentialGroup_0) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_2 (GroupLayout.jstatic_TRAILING) #f) jm_add_2 (GroupLayout.jstatic_LEADING) (JR.get-field f_maxRedJTextField this)) jm_add_2 (GroupLayout.jstatic_LEADING) (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createSequentialGroup_0) jm_add_3 1 1 1) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.get-field f_maxBlueJTextField this)) jm_add_4 (JR.get-field f_maxGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 43 (GroupLayout.jstatic_PREFERRED_SIZE))))) jm_addPreferredGap_3 (LayoutStyle.jstatic_RELATED) 17 (Short.jstatic_MAX_VALUE))) jm_add_5 (GroupLayout.jstatic_LEADING) (JR.get-field f_maxJLabel this) (GroupLayout.jstatic_DEFAULT_SIZE) 61 (Short.jstatic_MAX_VALUE))) jm_addContainerGap_0)) jm_add_2 (GroupLayout.jstatic_TRAILING) (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createSequentialGroup_0) jm_add_1 (JR.get-field f_titleJLabel this)) jm_add_3 25 25 25)))))
        (JR.send _analysisActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createSequentialGroup_0) jm_add_1 (JR.get-field f_titleJLabel this)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.send (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_BASELINE)) jm_add_1 (JR.get-field f_minJLabel this)) jm_add_1 (JR.get-field f_colorRangeJLabel this)) jm_add_1 (JR.get-field f_maxJLabel this))) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_TRAILING)) jm_add_1 (JR.get-field f_redJLabel this)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_BASELINE)) jm_add_4 (JR.get-field f_minRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_add_4 (JR.get-field f_maxRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_TRAILING)) jm_add_1 (JR.get-field f_greenJLabel this)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_BASELINE)) jm_add_4 (JR.get-field f_minGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_add_4 (JR.get-field f_maxGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_TRAILING)) jm_add_1 (JR.get-field f_blueJLabel this)) jm_add_1 (JR.send (JR.send (JR.send _analysisActionJDialogLayout jm_createParallelGroup_1 (GroupLayout.jstatic_BASELINE)) jm_add_4 (JR.get-field f_minBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_add_4 (JR.get-field f_maxBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_add_3 16 16 16) jm_add_1 (JR.get-field f_okJButton this)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send this jm_setDefaultCloseOperation_1 (WindowConstants.jstatic_EXIT_ON_CLOSE))
        (JR.send (JR.send this jm_getContentPane_0) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.send this jm_getContentPane_0) jm_add_1 (JR.get-field f_jPanel1 this))
        (JR.send (JR.get-field f_fileJMenu this) jm_setText_1 "File")
        (JR.send (JR.get-field f_fileJMenu this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_fileJMenuActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_openImageJMenuItem this) jm_setText_1 "Open")
        (JR.send (JR.get-field f_openImageJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_openImageJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_fileJMenu this) jm_add_1 (JR.get-field f_openImageJMenuItem this))
        (JR.send (JR.get-field f_mainJMenuBar this) jm_add_1 (JR.get-field f_fileJMenu this))
        (JR.send (JR.get-field f_processingJMenu this) jm_setText_1 "Processing")
        (JR.send (JR.get-field f_processingJMenu this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_processingJMenuActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_analyzeJMenuItem this) jm_setText_1 "Image Analyze")
        (JR.send (JR.get-field f_analyzeJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_analyzeJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_analyzeJMenuItem this))
        (JR.send (JR.get-field f_generateMirrorSpriteMenuItem this) jm_setText_1 "Mirror Sprite Generator")
        (JR.send (JR.get-field f_generateMirrorSpriteMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_generateMirrorSpriteMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_generateMirrorSpriteMenuItem this))
        (JR.send (JR.get-field f_generateRotationSpriteJMenuItem this) jm_setText_1 "Rotation Sprite Generator")
        (JR.send (JR.get-field f_generateRotationSpriteJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_generateRotationSpriteJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_generateRotationSpriteJMenuItem this))
        (JR.send (JR.get-field f_generateSpriteSplitterMenuItem this) jm_setText_1 "Sprite Splitter Generator")
        (JR.send (JR.get-field f_generateSpriteSplitterMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_generateSpriteSplitterMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_generateSpriteSplitterMenuItem this))
        (JR.send (JR.get-field f_generateRotationMenuItem this) jm_setText_1 "Rotate Image Generator")
        (JR.send (JR.get-field f_generateRotationMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_generateRotationMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_generateRotationMenuItem this))
        (JR.send (JR.get-field f_createStripImageJMenuItem this) jm_setText_1 "Multi Image Unifier")
        (JR.send (JR.get-field f_createStripImageJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_createStripImageJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_createStripImageJMenuItem this))
        (JR.send (JR.get-field f_mirrorJMenuItem this) jm_setText_1 "Mirror Image(s)")
        (JR.send (JR.get-field f_mirrorJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_mirrorJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_mirrorJMenuItem this))
        (JR.send (JR.get-field f_scaleImagesJMenuItem this) jm_setText_1 "Scale Image(s)")
        (JR.send (JR.get-field f_scaleImagesJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_scaleImagesJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_scaleImagesJMenuItem this))
        (JR.send (JR.get-field f_canvasImagesJMenuItem this) jm_setText_1 "Canvas Image(s)")
        (JR.send (JR.get-field f_canvasImagesJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_canvasImagesJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_canvasImagesJMenuItem this))
        (JR.send (JR.get-field f_createIconImagesJMenuItem this) jm_setText_1 "Create Icon Image(s)")
        (JR.send (JR.get-field f_createIconImagesJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_createIconsJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_createIconImagesJMenuItem this))
        (JR.send (JR.get-field f_mainJMenuBar this) jm_add_1 (JR.get-field f_processingJMenu this))
        (JR.send this jm_setJMenuBar_1 (JR.get-field f_mainJMenuBar this))
        (JR.send this jm_pack_0))))
    (define/public (jm_createStripImageJMenuItemActionPerformed_1 _evt)
    (let ([_imageUnifierJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "createStripImageJMenuItemActionPerformed" _e)))])
            (set! _imageUnifierJPanel (ImageUnifierJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _imageUnifierJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _imageUnifierJPanel)))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ([_imageAnalysisResultsArray JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "okJButtonActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "okJButtonActionPerformed")
            (set! _imageAnalysisResultsArray (JR.send (ImageAnalysis.jm_getInstance_0) jm_process_2 (JR.send (JR.get-field f_imageProcessorInput this) jm_getBufferedImageArray_0) (JR.send this jm_getColorRangeInterface_0)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 (ImageAnalysisResultsJPanel.jnew_1 _imageAnalysisResultsArray))
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (JR.send (JR.get-field f_analysisActionJDialog this) jm_setVisible_1 #f)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface JR.null)))))
    (define/public (jm_processingJMenuActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_openImageJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "openImageJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "openImageJMenuItemActionPerformed")
            (JR.send (JR.get-field f_fileJDialog this) jm_setVisible_1 #t)))))
    (define/public (jm_onFiles_1 _files)
    (let ([_fileNameIndexValue1 JR.null][_fileNameIndexValue2 JR.null][_i JR.null][_start JR.null][_end JR.null][_number JR.null][_bufferedImageArray JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onFiles" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Reading " (JR.str (JR.length _files))) " files.") this "onFiles")
            (Arrays.jm_sort_2 _files (let* (
      [janon_m1 (lambda (janonSelf _file1 _file2)
    (let ([_fileNameIndexValue1 JR.null][_fileNameIndexValue2 JR.null])
      (let/ec jreturn
                    (set! _fileNameIndexValue1 (send janonSelf jm_extractIndexNumberIfAnyFromFileName_1 (send _file1 jm_getName_0)))
                    (set! _fileNameIndexValue2 (send janonSelf jm_extractIndexNumberIfAnyFromFileName_1 (send _file2 jm_getName_0)))
                    (jreturn (JR.i32 (- _fileNameIndexValue1 _fileNameIndexValue2))))))]
      [janon_m2 (lambda (janonSelf _name)
    (let ([_i JR.null][_start JR.null][_end JR.null][_number JR.null])
      (let/ec jreturn
                    (set! _i 0)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (set! _i 0)))])
                        (set! _start (JR.i32 (+ (JR.lastIndexOf _name (char->integer #\_)) 1)))
                        (set! _end (JR.lastIndexOf _name (char->integer #\.)))
                        (set! _number (JR.substring _name _start _end))
                        (set! _i (Integer.jm_parseInt_1 _number)))
                    (jreturn _i))))]
      [janon (new (class Comparator% (super-new)
        (define/override (jm_compare_2 _file1 _file2) (janon_m1 this _file1 _file2))
        (define/public (jm_extractIndexNumberIfAnyFromFileName_1 _name) (janon_m2 this _name))) [jclass "Comparator"])])
    janon))
            (set! _bufferedImageArray (JR.newArray JR.null (JR.length _files)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _files))
                    (let/ec jcontinue
                (vector-set! _bufferedImageArray _index (ImageIO.jm_read_1 (vector-ref _files _index)))
                (when (JR.null? (vector-ref _bufferedImageArray _index))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "Unable to read file: " (JR.str (JR.send (vector-ref _files _index) jm_getPath_0))))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.set-field! f_imageProcessorInput this (ImageProcessorInput.jnew_2 _files _bufferedImageArray))
            (JR.send (JR.get-field f_fileJDialog this) jm_setVisible_1 #f)
            (when (not (JR.null? (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface)))
                (begin
                (JR.send (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) jm_setImageProcessorInput_1 (JR.get-field f_imageProcessorInput this))))))))
    (define/public (jm_fileJMenuActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_analyzeJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "analyzeJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "analyzeJMenuItemActionPerformed")
            (JR.send (JR.get-field f_analysisActionJDialog this) jm_setVisible_1 #t)))))
    (define/public (jm_generateRotationSpriteJMenuItemActionPerformed_1 _evt)
    (let ([_spriteImageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateRotationSpriteJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "generateRotationSpriteJMenuItemActionPerformed")
            (set! _spriteImageJPanel (RotationSpriteImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _spriteImageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _spriteImageJPanel)))))
    (define/public (jm_generateSpriteSplitterMenuItemActionPerformed_1 _evt)
    (let ([_imageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateRotationMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "generateRotationSpriteJMenuItemActionPerformed")
            (set! _imageJPanel (SpriteSplitterImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _imageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _imageJPanel)))))
    (define/public (jm_generateRotationMenuItemActionPerformed_1 _evt)
    (let ([_rotationImageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateRotationMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "generateRotationSpriteJMenuItemActionPerformed")
            (set! _rotationImageJPanel (RotationImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _rotationImageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _rotationImageJPanel)))))
    (define/public (jm_scaleImagesJMenuItemActionPerformed_1 _evt)
    (let ([_resizeImageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "scaleImagesJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "scaleImagesJMenuItemActionPerformed")
            (set! _resizeImageJPanel (ResizeImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _resizeImageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _resizeImageJPanel)))))
    (define/public (jm_createIconsJMenuItemActionPerformed_1 _evt)
    (let ([_createIconImagesJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "scaleImagesJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "createIconsJMenuItemActionPerformed")
            (set! _createIconImagesJPanel (CreateIconImagesJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _createIconImagesJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _createIconImagesJPanel)))))
    (define/public (jm_canvasImagesJMenuItemActionPerformed_1 _evt)
    (let ([_resizeImageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "scaleImagesJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "canvasImagesJMenuItemActionPerformed")
            (set! _resizeImageJPanel (CanvasImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _resizeImageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _resizeImageJPanel)))))
    (define/public (jm_generateMirrorSpriteMenuItemActionPerformed_1 _evt)
    (let ([_spriteImageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateMirrorSpriteJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "generateMirrorSpriteJMenuItemActionPerformed")
            (set! _spriteImageJPanel (MirrorSpriteImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _spriteImageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _spriteImageJPanel)))))
    (define/public (jm_mirrorJMenuItemActionPerformed_1 _evt)
    (let ([_mirrorImageJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateMirrorJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "generateMirrorJMenuItemActionPerformed")
            (set! _mirrorImageJPanel (MirrorImageJPanel.jnew_1 (JR.get-field f_imageProcessorInput this)))
            (JR.send (JR.get-field f_jPanel1 this) jm_removeAll_0)
            (JR.send (JR.get-field f_jPanel1 this) jm_add_1 _mirrorImageJPanel)
            (JR.send (JR.get-field f_jPanel1 this) jm_updateUI_0)
            (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface _mirrorImageJPanel)))))
    (define/public (jm_getColorRangeInterface_0)
    (let ([_colorRangeInterface JR.null])
      (let/ec jreturn
        (set! _colorRangeInterface (ColorRange.jnew_0))
        (JR.send _colorRangeInterface jm_setMinRed_1 (JR.i32 (JR.toIntegral (JR.send (JR.send this jm_getMinRedJTextField_0) jm_getText_0))))
        (JR.send _colorRangeInterface jm_setMaxRed_1 (JR.i32 (JR.toIntegral (JR.send (JR.send this jm_getMaxRedJTextField_0) jm_getText_0))))
        (JR.send _colorRangeInterface jm_setMinGreen_1 (JR.i32 (JR.toIntegral (JR.send (JR.send this jm_getMinGreenJTextField_0) jm_getText_0))))
        (JR.send _colorRangeInterface jm_setMaxGreen_1 (JR.i32 (JR.toIntegral (JR.send (JR.send this jm_getMaxGreenJTextField_0) jm_getText_0))))
        (JR.send _colorRangeInterface jm_setMinBlue_1 (JR.i32 (JR.toIntegral (JR.send (JR.send this jm_getMinBlueJTextField_0) jm_getText_0))))
        (JR.send _colorRangeInterface jm_setMaxBlue_1 (JR.i32 (JR.toIntegral (JR.send (JR.send this jm_getMaxBlueJTextField_0) jm_getText_0))))
        (jreturn _colorRangeInterface))))
    (define/public (jm_getMaxBlueJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxBlueJTextField this)))))
    (define/public (jm_setMaxBlueJTextField_1 _maxBlueJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxBlueJTextField this (JR.get-field f_maxBlueJTextField this)))))
    (define/public (jm_getMaxGreenJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxGreenJTextField this)))))
    (define/public (jm_setMaxGreenJTextField_1 _maxGreenJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxGreenJTextField this (JR.get-field f_maxGreenJTextField this)))))
    (define/public (jm_getMaxRedJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxRedJTextField this)))))
    (define/public (jm_setMaxRedJTextField_1 _maxRedJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxRedJTextField this (JR.get-field f_maxRedJTextField this)))))
    (define/public (jm_getMinBlueJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minBlueJTextField this)))))
    (define/public (jm_setMinBlueJTextField_1 _minBlueJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minBlueJTextField this (JR.get-field f_minBlueJTextField this)))))
    (define/public (jm_getMinGreenJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minGreenJTextField this)))))
    (define/public (jm_setMinGreenJTextField_1 _minGreenJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minGreenJTextField this (JR.get-field f_minGreenJTextField this)))))
    (define/public (jm_getMinRedJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minRedJTextField this)))))
    (define/public (jm_setMinRedJTextField_1 _minRedJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minRedJTextField this (JR.get-field f_minRedJTextField this)))))))
(define (ImageToolJFrame.jclassValue) ImageToolJFrame%)
(JR.registerType "ImageToolJFrame" ImageToolJFrame%)

(define ImageToolJFrame.jcell_imageProcessorInputCompositeInterface 'jnone)
(define (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface)
  (when (eq? ImageToolJFrame.jcell_imageProcessorInputCompositeInterface 'jnone) (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface JR.null))
  ImageToolJFrame.jcell_imageProcessorInputCompositeInterface)
(define (ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface value) (set! ImageToolJFrame.jcell_imageProcessorInputCompositeInterface value))

(define (ImageToolJFrame.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_commonPhoneStrings JR.null])
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (set! _commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (JR.send this jm_setSize_2 640 480)
        (JR.send (JR.send this jm_getMaxRedJTextField_0) jm_setText_1 "255")
        (JR.send (JR.send this jm_getMaxGreenJTextField_0) jm_setText_1 "255")
        (JR.send (JR.send this jm_getMaxBlueJTextField_0) jm_setText_1 "255")
        (JR.send (JR.send this jm_getMinRedJTextField_0) jm_setText_1 (JR.get-field f_ZERO _commonPhoneStrings))
        (JR.send (JR.send this jm_getMinGreenJTextField_0) jm_setText_1 (JR.get-field f_ZERO _commonPhoneStrings))
        (JR.send (JR.send this jm_getMinBlueJTextField_0) jm_setText_1 (JR.get-field f_ZERO _commonPhoneStrings))
        (JR.set-field! f_fileJDialog this (FileJDialog.jnew_0))
        (JR.send (JR.get-field f_fileJDialog this) jm_addFinishedListener_1 this))))
(define (ImageToolJFrame.jnew_0)
  (define this (new ImageToolJFrame% [jclass "ImageToolJFrame"]))
  (ImageToolJFrame.jinit_0 this)
  this)



