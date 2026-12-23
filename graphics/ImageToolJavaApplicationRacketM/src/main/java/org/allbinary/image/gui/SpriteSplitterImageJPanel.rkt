#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../java/awt/Graphics.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/awt/image/RenderedImage.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../org/allbinary/media/image/ImageProcessedVisitor.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageStrings.rkt" (ImageStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/SpriteSplitterUtil.rkt" (SpriteSplitterUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/image/ImageProcessedVisitor.rkt"))

(define SpriteSplitterImageJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.SpriteSplitterImageJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_imageStrings JR.null])
    (field [f_imageProcessorInput JR.null])
    (field [f_result JR.null])
    (field [f_generateJButton JR.null])
    (field [f_heightReductionTextField JR.null])
    (field [f_increaseHeightTextField JR.null])
    (field [f_increaseWidthTextField JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jLabel4 JR.null])
    (field [f_jLabel5 JR.null])
    (field [f_jLabel6 JR.null])
    (field [f_jLabel7 JR.null])
    (field [f_jLabel8 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_jPanel2 JR.null])
    (field [f_spriteTypeJComboBox JR.null])
    (field [f_totalAnimationsJComboBox JR.null])
    (field [f_totalFramesJComboBox JR.null])
    (field [f_widthReductionTextField JR.null])
    (field [f_writeOverOriginalJCheckBox JR.null])
    (define/public (jm_process_0)
    (let ([_logUtil JR.null][_spriteSplitterUtil JR.null][_spriteType JR.null][_totalFrames JR.null][_totalAnimations JR.null][_widthReduction JR.null][_heightReduction JR.null][_increaseWidth JR.null][_increaseHeight JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_spriteSplitterUtil JR.null][_spriteType JR.null][_totalFrames JR.null][_totalAnimations JR.null][_widthReduction JR.null][_heightReduction JR.null][_increaseWidth JR.null][_increaseHeight JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _spriteSplitterUtil (SpriteSplitterUtil.jm_getInstance_0))
                    (set! _spriteType (send (get-field f_spriteTypeJComboBox this) jm_getSelectedItem_0))
                    (set! _totalFrames (Integer.jm_valueOf_1 (send (get-field f_totalFramesJComboBox this) jm_getSelectedItem_0)))
                    (set! _totalAnimations (Integer.jm_valueOf_1 (send (get-field f_totalAnimationsJComboBox this) jm_getSelectedItem_0)))
                    (set! _widthReduction (Integer.jm_valueOf_1 (send (get-field f_widthReductionTextField this) jm_getText_0)))
                    (set! _heightReduction (Integer.jm_valueOf_1 (send (get-field f_heightReductionTextField this) jm_getText_0)))
                    (set! _increaseWidth (Integer.jm_valueOf_1 (send (get-field f_increaseWidthTextField this) jm_getText_0)))
                    (set! _increaseHeight (Integer.jm_valueOf_1 (send (get-field f_increaseHeightTextField this) jm_getText_0)))
                    (send _spriteSplitterUtil jm_process_9 (send this jm_getImageProcessorInput_0) _totalFrames _totalAnimations _widthReduction _heightReduction _increaseWidth _increaseHeight _spriteType this)))))]
      [janon (new (class Thread% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "Thread"])])
    janon) jm_start_0))))
    (define/public (jm_initComponents_0)
    (let ([_size JR.null][_animationStringArray2 JR.null][_index JR.null][_animationStringArray JR.null][_jPanel1Layout JR.null][_jPanel2Layout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_writeOverOriginalJCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_widthReductionTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel5 this (JLabel.jnew_0))
        (JR.set-field! f_jPanel1 this (let* (
      [janon_m1 (lambda (janonSelf _graphics)
    (let ()
      (let/ec jreturn
                (when (not (JR.null? (get-field f_result this)))
                    (begin
                    (send _graphics jm_drawImage_6 (get-field f_result this) 0 0 (send (get-field f_result this) jm_getWidth_1 JR.null) (send (get-field f_result this) jm_getHeight_1 JR.null) JR.null))))))]
      [janon (new (class JPanel% (super-new)
        (define/public (jm_paint_1 _graphics) (janon_m1 this _graphics))) [jclass "JPanel"])])
    janon))
        (JR.set-field! f_jLabel4 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel6 this (JLabel.jnew_0))
        (JR.set-field! f_heightReductionTextField this (JTextField.jnew_0))
        (JR.set-field! f_generateJButton this (JButton.jnew_0))
        (JR.set-field! f_jPanel2 this (JPanel.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_totalFramesJComboBox this (JComboBox.jnew_0))
        (set! _size 70)
        (set! _animationStringArray2 (JR.newArray JR.null (JR.i32 (- _size 1))))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _animationStringArray2 (JR.i32 (- _index 1)) (JR.str _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_totalFramesJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 _animationStringArray2))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_totalAnimationsJComboBox this (JComboBox.jnew_0))
        (set! _animationStringArray (JR.newArray JR.null (JR.i32 (- _size 1))))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _animationStringArray (JR.i32 (- _index 1)) (JR.str _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_totalAnimationsJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 _animationStringArray))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_spriteTypeJComboBox this (JComboBox.jnew_0))
        (JR.send (JR.get-field f_spriteTypeJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector (JR.get-field f_DIRECTIONAL_ANIMATIONS (SpriteSplitterUtil.jm_getInstance_0)) (JR.get-field f_HORIZONTAL_ANIMATIONS (SpriteSplitterUtil.jm_getInstance_0)) (JR.get-field f_HORIZONTAL_SPRITE (SpriteSplitterUtil.jm_getInstance_0)))))
        (JR.set-field! f_jLabel7 this (JLabel.jnew_0))
        (JR.set-field! f_increaseWidthTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel8 this (JLabel.jnew_0))
        (JR.set-field! f_increaseHeightTextField this (JTextField.jnew_0))
        (JR.send (JR.get-field f_writeOverOriginalJCheckBox this) jm_setText_1 "Write Over Original")
        (JR.send (JR.get-field f_writeOverOriginalJCheckBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_writeOverOriginalJCheckBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_widthReductionTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_widthReductionTextField this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_widthReductionTextFieldActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel5 this) jm_setText_1 "Less Width:")
        (JR.send (JR.get-field f_jLabel4 this) jm_setText_1 "Results:")
        (set! _jPanel1Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel1 this)))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 _jPanel1Layout)
        (JR.send _jPanel1Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addGap_3 0 0 (Short.jstatic_MAX_VALUE))))
        (JR.send _jPanel1Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addGap_3 0 184 (Short.jstatic_MAX_VALUE))))
        (JR.send (JR.get-field f_jLabel6 this) jm_setText_1 "Less Height:")
        (JR.send (JR.get-field f_heightReductionTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_generateJButton this) jm_setText_1 "Generate")
        (JR.send (JR.get-field f_generateJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_generateJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Row Total:")
        (JR.send (JR.get-field f_totalFramesJComboBox this) jm_setSelectedIndex_1 1)
        (JR.send (JR.get-field f_totalFramesJComboBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_totalFramesJComboBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Column Total :")
        (JR.send (JR.get-field f_totalAnimationsJComboBox this) jm_setSelectedIndex_1 3)
        (JR.send (JR.get-field f_totalAnimationsJComboBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_totalAnimationsJComboBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Type:")
        (JR.send (JR.get-field f_spriteTypeJComboBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_spriteTypeJComboBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _jPanel2Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel2 this)))
        (JR.send (JR.get-field f_jPanel2 this) jm_setLayout_1 _jPanel2Layout)
        (JR.send _jPanel2Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel2Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel2Layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_totalFramesJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) 48 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_totalAnimationsJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) 39 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_spriteTypeJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) 172 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send _jPanel2Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel2Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel2Layout jm_createSequentialGroup_0) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel2Layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_4 (JR.get-field f_totalFramesJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_4 (JR.get-field f_totalAnimationsJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addComponent_4 (JR.get-field f_spriteTypeJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))
        (JR.send (JR.get-field f_jLabel7 this) jm_setText_1 "More Width:")
        (JR.send (JR.get-field f_increaseWidthTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_increaseWidthTextField this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_increaseWidthTextFieldActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel8 this) jm_setText_1 "More Height:")
        (JR.send (JR.get-field f_increaseHeightTextField this) jm_setText_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_jPanel2 this) (GroupLayout.jstatic_PREFERRED_SIZE) 415 (Short.jstatic_MAX_VALUE)) jm_addGap_3 78 78 78)) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_writeOverOriginalJCheckBox this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_generateJButton this))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_widthReductionTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel6 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_heightReductionTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 46 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel7 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_increaseWidthTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel8 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_increaseHeightTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 46 (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addGap_3 0 0 (Short.jstatic_MAX_VALUE)))) jm_addContainerGap_0)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_jPanel2 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel7 this)) jm_addComponent_4 (JR.get-field f_increaseWidthTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 22 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel8 this)) jm_addComponent_4 (JR.get-field f_increaseHeightTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addComponent_4 (JR.get-field f_widthReductionTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 22 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel6 this)) jm_addComponent_4 (JR.get-field f_heightReductionTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_writeOverOriginalJCheckBox this)) jm_addComponent_1 (JR.get-field f_generateJButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))))))
    (define/public (jm_writeOverOriginalJCheckBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_generateJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_process_0))))
    (define/public (jm_spriteTypeJComboBoxActionPerformed_1 _evt)
    (let ([_spriteSplitterUtil JR.null])
      (let/ec jreturn
        (set! _spriteSplitterUtil (SpriteSplitterUtil.jm_getInstance_0))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 (vector-ref (JR.get-field f_ANIMATIONS_LABELS _spriteSplitterUtil) (JR.send (JR.get-field f_spriteTypeJComboBox this) jm_getSelectedIndex_0)))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 (vector-ref (JR.get-field f_ANIMATIONS_LABELS _spriteSplitterUtil) (JR.i32 (+ (JR.send (JR.get-field f_spriteTypeJComboBox this) jm_getSelectedIndex_0) 1)))))))
    (define/public (jm_totalAnimationsJComboBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_totalFramesJComboBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_widthReductionTextFieldActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_increaseWidthTextFieldActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getImageProcessorInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageProcessorInput this)))))
    (define/public (jm_setImageProcessorInput_1 _imageProcessorInput)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput))))
    (define/public (jm_visit_3 _generatedBufferedImage _name _index)
    (let ([_file JR.null][_filePath JR.null][_extensionIndex JR.null][_isWritten JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_VISIT (JR.get-field f_commonStrings this)) this (JR.get-field f_VISIT (JR.get-field f_commonStrings this)))
        (JR.set-field! f_result this _generatedBufferedImage)
        (JR.send (JR.send this jm_getParent_0) jm_repaint_0)
        (set! _file (vector-ref (JR.send (JR.get-field f_imageProcessorInput this) jm_getFiles_0) _index))
        (when (not (JR.send (JR.get-field f_writeOverOriginalJCheckBox this) jm_isSelected_0))
            (begin
            (set! _filePath (JR.send _file jm_getAbsolutePath_0))
            (set! _extensionIndex (JR.indexOf _filePath (JR.get-field f_PNG_EXTENSION (JR.get-field f_imageStrings this))))
            (set! _filePath (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.substring _filePath 0 _extensionIndex)) jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))) jm_append_1 _name) jm_append_1 (JR.get-field f_PNG_EXTENSION (JR.get-field f_imageStrings this))) jm_toString_0))
            (set! _file (File.jnew_1 _filePath))))
        (set! _isWritten (ImageIO.jm_write_3 (JR.get-field f_result this) (JR.get-field f_PNG (JR.get-field f_imageStrings this)) _file))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "File: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _file)) jm_append_1 " Wrote: ") jm_appendboolean_1 _isWritten) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))))
(define (SpriteSplitterImageJPanel.jclassValue) SpriteSplitterImageJPanel%)
(JR.registerType "SpriteSplitterImageJPanel" SpriteSplitterImageJPanel%)

(define (SpriteSplitterImageJPanel.jinit_1 this _imageProcessorInput)
  (JR.superInit this 'jsuper_0)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_imageStrings this (ImageStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput))))
(define (SpriteSplitterImageJPanel.jnew_1 _imageProcessorInput)
  (define this (new SpriteSplitterImageJPanel% [jclass "SpriteSplitterImageJPanel"]))
  (SpriteSplitterImageJPanel.jinit_1 this _imageProcessorInput)
  this)



