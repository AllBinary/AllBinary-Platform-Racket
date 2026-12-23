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
  "../../../../java/awt/Graphics.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/awt/image/RenderedImage.rkt"
  "../../../../java/io/File.rkt"
  "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageJ2SERotationUtil.rkt" (ImageJ2SERotationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageStrings.rkt" (ImageStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/jdesktop/layout/GroupLayout.rkt" (GroupLayout.jnew_1 GroupLayout.jstatic_BASELINE GroupLayout.jstatic_TRAILING GroupLayout.jstatic_LEADING GroupLayout.jstatic_PREFERRED_SIZE GroupLayout.jstatic_DEFAULT_SIZE)])
(lazy-require ["../../../../org/jdesktop/layout/LayoutStyle.rkt" (LayoutStyle.jstatic_UNRELATED LayoutStyle.jstatic_RELATED)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"))

(define RotationSpriteImageJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.RotationSpriteImageJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageStrings JR.null])
    (field [f_imageProcessorInput JR.null])
    (field [f_result JR.null])
    (field [f_generateJButton JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_jPanel2 JR.null])
    (field [f_jPanel3 JR.null])
    (field [f_totalAngleJComboBox JR.null])
    (field [f_totalFramesJComboBox JR.null])
    (field [f_writeOverOriginalJCheckBox JR.null])
    (define/public (jm_process_0)
    (let ([_logUtil JR.null][_generatedBufferedImageArray JR.null][_imageProcessorInput JR.null][_bufferedImageArray JR.null][_totalFrames JR.null][_totalAngle JR.null][_file JR.null][_filePath JR.null][_extensionIndex JR.null][_isWritten JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_generatedBufferedImageArray JR.null][_imageProcessorInput JR.null][_bufferedImageArray JR.null][_totalFrames JR.null][_totalAngle JR.null][_file JR.null][_filePath JR.null][_extensionIndex JR.null][_isWritten JR.null][_index JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _generatedBufferedImageArray JR.null)
                    (set! _imageProcessorInput (send this jm_getImageProcessorInput_0))
                    (set! _bufferedImageArray (send _imageProcessorInput jm_getBufferedImageArray_0))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                            (let/ec jcontinue
                        (set! _totalFrames (Integer.jm_valueOf_1 (send (get-field f_totalFramesJComboBox this) jm_getSelectedItem_0)))
                        (set! _totalAngle (Integer.jm_valueOf_1 (send (get-field f_totalAngleJComboBox this) jm_getSelectedItem_0)))
                        (set! _generatedBufferedImageArray (send (ImageJ2SERotationUtil.jm_getInstance_0) jm_getRotatedImages_3 (vector-ref _bufferedImageArray _index) _totalFrames _totalAngle))
                        (set-field! f_result this (send (ImageJ2SERotationUtil.jm_getInstance_0) jm_createSpriteImage_1 _generatedBufferedImageArray))
                        (send (send this jm_getParent_0) jm_repaint_0)
                        (set! _file (vector-ref (send _imageProcessorInput jm_getFiles_0) _index))
                        (when (not (send (get-field f_writeOverOriginalJCheckBox this) jm_isSelected_0))
                            (begin
                            (set! _filePath (send _file jm_getAbsolutePath_0))
                            (set! _extensionIndex (JR.indexOf _filePath (get-field f_PNG_EXTENSION (get-field f_imageStrings this))))
                            (set! _filePath (send (send (send (send (send (StringMaker.jnew_0) jm_append_1 (JR.substring _filePath 0 _extensionIndex)) jm_append_1 (get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_append_1 "sprite") jm_append_1 (get-field f_PNG_EXTENSION (get-field f_imageStrings this))) jm_toString_0))
                            (send _logUtil jm_putF_3 (JR.concat "New File Path: " _filePath) janonSelf (get-field f_RUN (get-field f_commonStrings this)))
                            (set! _file (File.jnew_1 _filePath))))
                        (set! _isWritten (ImageIO.jm_write_3 (get-field f_result this) (get-field f_PNG (get-field f_imageStrings this)) _file))
                        (send _logUtil jm_putF_3 (JR.concat (JR.concat (JR.concat "File: " (JR.str _file)) " Wrote: ") (JR.boolean _isWritten)) janonSelf (get-field f_RUN (get-field f_commonStrings this))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))]
      [janon (new (class Thread% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "Thread"])])
    janon) jm_start_0))))
    (define/public (jm_initComponents_0)
    (let ([_jPanel1Layout JR.null][_jPanel2Layout JR.null][_jPanel3Layout JR.null][_layout JR.null])
      (let/ec jreturn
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
        (JR.set-field! f_jPanel2 this (JPanel.jnew_0))
        (JR.set-field! f_totalFramesJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_generateJButton this (JButton.jnew_0))
        (JR.set-field! f_totalAngleJComboBox this (JComboBox.jnew_0))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_writeOverOriginalJCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_jPanel3 this (JPanel.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (set! _jPanel1Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel1 this)))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 _jPanel1Layout)
        (JR.send _jPanel1Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_3 0 436 (Short.jstatic_MAX_VALUE)))
        (JR.send _jPanel1Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_3 0 227 (Short.jstatic_MAX_VALUE)))
        (JR.send (JR.get-field f_totalFramesJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector (JR.get-field f_FOUR (CommonPhoneStrings.jm_getInstance_0)) (JR.get-field f_NINE (CommonPhoneStrings.jm_getInstance_0)) "18" "20" "36")))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Total Frames:")
        (JR.send (JR.get-field f_generateJButton this) jm_setText_1 "Generate")
        (JR.send (JR.get-field f_generateJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_generateJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_totalAngleJComboBox this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector "360" "90")))
        (JR.send (JR.get-field f_totalAngleJComboBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_totalAngleJComboBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Total Angle:")
        (JR.send (JR.get-field f_writeOverOriginalJCheckBox this) jm_setText_1 "Write Over Original")
        (set! _jPanel2Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel2 this)))
        (JR.send (JR.get-field f_jPanel2 this) jm_setLayout_1 _jPanel2Layout)
        (JR.send _jPanel2Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel2Layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel2Layout jm_createSequentialGroup_0) jm_add_3 8 8 8) jm_add_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_4 (JR.get-field f_totalFramesJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.get-field f_jLabel3 this)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_4 (JR.get-field f_totalAngleJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.get-field f_writeOverOriginalJCheckBox this)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_1 (JR.get-field f_generateJButton this)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send _jPanel2Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel2Layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel2Layout jm_createParallelGroup_1 (GroupLayout.jstatic_BASELINE)) jm_add_1 (JR.get-field f_jLabel1 this)) jm_add_4 (JR.get-field f_totalFramesJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_add_1 (JR.get-field f_generateJButton this)) jm_add_4 (JR.get-field f_totalAngleJComboBox this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_add_1 (JR.get-field f_jLabel3 this)) jm_add_1 (JR.get-field f_writeOverOriginalJCheckBox this))))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Results:")
        (set! _jPanel3Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel3 this)))
        (JR.send (JR.get-field f_jPanel3 this) jm_setLayout_1 _jPanel3Layout)
        (JR.send _jPanel3Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel3Layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send _jPanel3Layout jm_createSequentialGroup_0) jm_add_1 (JR.get-field f_jLabel2 this)) jm_addContainerGap_2 377 (Short.jstatic_MAX_VALUE))))
        (JR.send _jPanel3Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel3Layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.get-field f_jLabel2 this)))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_5 (GroupLayout.jstatic_TRAILING) (JR.get-field f_jPanel2 this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_add_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_add_4 (JR.get-field f_jPanel3 this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addContainerGap_0)) jm_add_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (GroupLayout.jstatic_LEADING)) jm_add_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_add_4 (JR.get-field f_jPanel2 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (LayoutStyle.jstatic_UNRELATED)) jm_add_4 (JR.get-field f_jPanel3 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (LayoutStyle.jstatic_RELATED)) jm_add_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))))))
    (define/public (jm_generateJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_process_0))))
    (define/public (jm_totalAngleJComboBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getImageProcessorInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageProcessorInput this)))))
    (define/public (jm_setImageProcessorInput_1 _imageProcessorInput)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput))))))
(define (RotationSpriteImageJPanel.jclassValue) RotationSpriteImageJPanel%)
(JR.registerType "RotationSpriteImageJPanel" RotationSpriteImageJPanel%)

(define (RotationSpriteImageJPanel.jinit_1 this _imageProcessorInput)
  (JR.superInit this 'jsuper_0)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_imageStrings this (ImageStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput))))
(define (RotationSpriteImageJPanel.jnew_1 _imageProcessorInput)
  (define this (new RotationSpriteImageJPanel% [jclass "RotationSpriteImageJPanel"]))
  (RotationSpriteImageJPanel.jinit_1 this _imageProcessorInput)
  this)



