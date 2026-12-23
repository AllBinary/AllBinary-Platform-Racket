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
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/awt/image/Raster.rkt"
  "../../../../java/io/File.rkt"
  "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"
  "../../../../java/awt/Dimension.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Float.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFile_1)])
(lazy-require ["../../../../org/allbinary/media/image/ImagePersistanceUtil.rkt" (ImagePersistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"))

(define ResizeImageJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.ResizeImageJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageProcessorInput JR.null])
    (field [f_aboveJButton JR.null])
    (field [f_adjustFor16AboveJButton JR.null])
    (field [f_adjustFor16BelowJButton JR.null])
    (field [f_floatPercentJTextField JR.null])
    (field [f_jComboBox1 JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jTextField1 JR.null])
    (field [f_jTextField2 JR.null])
    (field [f_updateJButton JR.null])
    (define/public (jm_process_0)
    (let ([_logUtil JR.null][_imageUtil JR.null][_percent JR.null][_percentAsFloat JR.null][_imageProcessorInput JR.null][_files JR.null][_generatedBufferedImageArray JR.null][_width JR.null][_height JR.null][_araster JR.null][_imagePersistanceUtil JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_imageUtil JR.null][_percent JR.null][_percentAsFloat JR.null][_imageProcessorInput JR.null][_files JR.null][_generatedBufferedImageArray JR.null][_width JR.null][_height JR.null][_araster JR.null][_imagePersistanceUtil JR.null][_index JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _imageUtil (ImageUtil.jm_getInstance_0))
                    (set! _percent (Integer.jm_valueOf_1 (send (get-field f_jComboBox1 this) jm_getSelectedItem_0)))
                    (set! _percentAsFloat (Float.jm_parseFloat_1 (send (get-field f_floatPercentJTextField this) jm_getText_0)))
                    (set! _imageProcessorInput (send this jm_getImageProcessorInput_0))
                    (set! _files (send _imageProcessorInput jm_getFiles_0))
                    (set! _generatedBufferedImageArray JR.null)
                    (if (not (eq? (JR.i32 (JR.toIntegral _percentAsFloat)) (JR.i32 (- 1))))
                        (begin
                        (set! _generatedBufferedImageArray (send _imageUtil jm_createBufferedImage2_3 (send _imageProcessorInput jm_getBufferedImageArray_0) _percentAsFloat #t)))
                        (if (not (eq? (JR.i32 (JR.toIntegral _percent)) (JR.i32 (- 1))))
                        (begin
                        (set! _generatedBufferedImageArray (send _imageUtil jm_createBufferedImageForResize_3 (send _imageProcessorInput jm_getBufferedImageArray_0) _percent #t)))
                        (begin
                        (set! _width (Integer.jm_valueOf_1 (send (get-field f_jTextField1 this) jm_getText_0)))
                        (set! _height (Integer.jm_valueOf_1 (send (get-field f_jTextField2 this) jm_getText_0)))
                        (set! _generatedBufferedImageArray (send _imageUtil jm_createBufferedImage3_4 (send _imageProcessorInput jm_getBufferedImageArray_0) _width _height #t)))))
                    (set! _araster (send (vector-ref _generatedBufferedImageArray 0) jm_getAlphaRaster_0))
                    (if (JR.null? _araster)
                        (begin
                        (JR.println "No Alpha Channel In Result"))
                        (begin
                        (JR.println "Found Alpha Channel In Result")))
                    (set! _imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index (JR.length _generatedBufferedImageArray))
                            (let/ec jcontinue
                        (send _imagePersistanceUtil jm_saveWithBatik_2 (FileWrapperUtil.jm_wrapFile_1 (vector-ref _files _index)) (vector-ref _generatedBufferedImageArray _index)))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send (send this jm_getParent_0) jm_repaint_0)))))]
      [janon (new (class Thread% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "Thread"])])
    janon) jm_start_0))))
    (define/public (jm_update_0)
    (let ([_logUtil JR.null][_imageProcessorInput JR.null][_size JR.null][_bufferedImageArray JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_imageProcessorInput JR.null][_size JR.null][_bufferedImageArray JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _imageProcessorInput (send this jm_getImageProcessorInput_0))
                    (set! _size (JR.length (send _imageProcessorInput jm_getBufferedImageArray_0)))
                    (set! _bufferedImageArray (send _imageProcessorInput jm_getBufferedImageArray_0))
                    (set! _bufferedImage JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index _size)
                            (let/ec jcontinue
                        (set! _bufferedImage (vector-ref _bufferedImageArray 0))
                        (send (get-field f_jTextField1 this) jm_setText_1 (JR.str (send _bufferedImage jm_getWidth_0)))
                        (send (get-field f_jTextField2 this) jm_setText_1 (JR.str (send _bufferedImage jm_getHeight_0))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send (send this jm_getParent_0) jm_repaint_0)))))]
      [janon (new (class Thread% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "Thread"])])
    janon) jm_start_0))))
    (define/public (jm_updateFor16Above_0)
    (let ([_logUtil JR.null][_imageProcessorInput JR.null][_size JR.null][_bufferedImageArray JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_imageProcessorInput JR.null][_size JR.null][_bufferedImageArray JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _imageProcessorInput (send this jm_getImageProcessorInput_0))
                    (set! _size (JR.length (send _imageProcessorInput jm_getBufferedImageArray_0)))
                    (set! _bufferedImageArray (send _imageProcessorInput jm_getBufferedImageArray_0))
                    (set! _bufferedImage JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index _size)
                            (let/ec jcontinue
                        (set! _bufferedImage (vector-ref _bufferedImageArray 0))
                        (send (get-field f_jTextField1 this) jm_setText_1 (JR.str (JR.i32 (* (JR.idiv (send _bufferedImage jm_getWidth_0) 16) 16))))
                        (send (get-field f_jTextField2 this) jm_setText_1 (JR.str (JR.i32 (* (JR.idiv (send _bufferedImage jm_getHeight_0) 16) 16)))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send (send this jm_getParent_0) jm_repaint_0)))))]
      [janon (new (class Thread% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "Thread"])])
    janon) jm_start_0))))
    (define/public (jm_updateFor16Below_0)
    (let ([_logUtil JR.null][_imageProcessorInput JR.null][_size JR.null][_bufferedImageArray JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_imageProcessorInput JR.null][_size JR.null][_bufferedImageArray JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _imageProcessorInput (send this jm_getImageProcessorInput_0))
                    (set! _size (JR.length (send _imageProcessorInput jm_getBufferedImageArray_0)))
                    (set! _bufferedImageArray (send _imageProcessorInput jm_getBufferedImageArray_0))
                    (set! _bufferedImage JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index _size)
                            (let/ec jcontinue
                        (set! _bufferedImage (vector-ref _bufferedImageArray 0))
                        (send (get-field f_jTextField1 this) jm_setText_1 (JR.str (JR.i32 (* (JR.i32 (+ (JR.idiv (send _bufferedImage jm_getWidth_0) 16) 1)) 16))))
                        (send (get-field f_jTextField2 this) jm_setText_1 (JR.str (JR.i32 (* (JR.i32 (+ (JR.idiv (send _bufferedImage jm_getHeight_0) 16) 1)) 16)))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send (send this jm_getParent_0) jm_repaint_0)))))]
      [janon (new (class Thread% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "Thread"])])
    janon) jm_start_0))))
    (define/public (jm_getImageProcessorInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageProcessorInput this)))))
    (define/public (jm_setImageProcessorInput_1 _imageProcessorInput)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput))))
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_jComboBox1 this (JComboBox.jnew_0))
        (JR.set-field! f_aboveJButton this (JButton.jnew_0))
        (JR.set-field! f_jTextField1 this (JTextField.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_jTextField2 this (JTextField.jnew_0))
        (JR.set-field! f_updateJButton this (JButton.jnew_0))
        (JR.set-field! f_floatPercentJTextField this (JTextField.jnew_0))
        (JR.set-field! f_adjustFor16AboveJButton this (JButton.jnew_0))
        (JR.set-field! f_adjustFor16BelowJButton this (JButton.jnew_0))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Percent:")
        (JR.send (JR.get-field f_jComboBox1 this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector "Item 1" "Item 2" "Item 3" "Item 4")))
        (JR.send (JR.get-field f_aboveJButton this) jm_setText_1 "Process")
        (JR.send (JR.get-field f_aboveJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_aboveJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Width:")
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Height:")
        (JR.send (JR.get-field f_updateJButton this) jm_setText_1 "Update")
        (JR.send (JR.get-field f_updateJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_updateJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_floatPercentJTextField this) jm_setText_1 "-1.000000")
        (JR.send (JR.get-field f_floatPercentJTextField this) jm_setMinimumSize_1 (Dimension.jnew_2 120 22))
        (JR.send (JR.get-field f_adjustFor16AboveJButton this) jm_setText_1 "Adjust for 16 Above")
        (JR.send (JR.get-field f_adjustFor16AboveJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_adjustFor16AboveJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_adjustFor16BelowJButton this) jm_setText_1 "Adjust for 16 Below")
        (JR.send (JR.get-field f_adjustFor16BelowJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_adjustFor16BelowJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_1 (JR.get-field f_jLabel3 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) #f) jm_addComponent_4 (JR.get-field f_jComboBox1 this) 0 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_jTextField1 this)) jm_addComponent_1 (JR.get-field f_jTextField2 this))) jm_addPreferredGap_1 (JR.get-field f_UNRELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_floatPercentJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_adjustFor16AboveJButton this)) jm_addComponent_1 (JR.get-field f_adjustFor16BelowJButton this))) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_updateJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_aboveJButton this)) jm_addGap_3 0 250 (Short.jstatic_MAX_VALUE))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_4 (JR.get-field f_jComboBox1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_floatPercentJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_jTextField1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_1 (JR.get-field f_adjustFor16AboveJButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addComponent_4 (JR.get-field f_jTextField2 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_adjustFor16BelowJButton this))) jm_addGap_3 18 18 18) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_aboveJButton this)) jm_addComponent_1 (JR.get-field f_updateJButton this))) jm_addContainerGap_2 175 (Short.jstatic_MAX_VALUE)))))))
    (define/public (jm_aboveJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_process_0))))
    (define/public (jm_updateJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_update_0))))
    (define/public (jm_adjustFor16AboveJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateFor16Above_0))))
    (define/public (jm_adjustFor16BelowJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateFor16Below_0))))))
(define (ResizeImageJPanel.jclassValue) ResizeImageJPanel%)
(JR.registerType "ResizeImageJPanel" ResizeImageJPanel%)

(define (ResizeImageJPanel.jinit_1 this _imageProcessorInput)
  (JR.superInit this 'jsuper_0)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_numberStringArray JR.null][_index JR.null][_araster JR.null])
      (let/ec jreturn
        (void)
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput)
        (set! _numberStringArray (JR.newArray JR.null 101))
        (vector-set! _numberStringArray 0 (JR.str (JR.i32 (- 1))))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index 100)
                (let/ec jcontinue
            (vector-set! _numberStringArray _index (JR.str _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_jComboBox1 this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 _numberStringArray))
        (set! _araster (JR.send (vector-ref (JR.send (JR.get-field f_imageProcessorInput this) jm_getBufferedImageArray_0) 0) jm_getAlphaRaster_0))
        (if (JR.null? _araster)
            (begin
            (JR.println "there is no Alpha channel!!!!!!!!!"))
            (begin
            (JR.println "Alpha channel found !"))))))
(define (ResizeImageJPanel.jnew_1 _imageProcessorInput)
  (define this (new ResizeImageJPanel% [jclass "ResizeImageJPanel"]))
  (ResizeImageJPanel.jinit_1 this _imageProcessorInput)
  this)



