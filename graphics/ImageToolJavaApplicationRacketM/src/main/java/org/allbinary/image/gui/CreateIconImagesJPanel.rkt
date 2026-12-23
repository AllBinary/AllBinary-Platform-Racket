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
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImagePersistanceUtil.rkt" (ImagePersistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"))

(define CreateIconImagesJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.CreateIconImagesJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageProcessorInput JR.null])
    (field [f_aboveJButton JR.null])
    (define/public (jm_process_0)
    (let ([_logUtil JR.null][_imageUtil JR.null][_stringMaker JR.null][_imageProcessorInput JR.null][_files JR.null][_iconWidthList JR.null][_iconHeightList JR.null][_ANDROID JR.null][_IOS JR.null][_size JR.null][_width JR.null][_height JR.null][_generatedBufferedImageArray JR.null][_imagePersistanceUtil JR.null][_filePath JR.null][_endIndex JR.null][_path JR.null][_newFilePath JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (JR.send (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_imageUtil JR.null][_stringMaker JR.null][_imageProcessorInput JR.null][_files JR.null][_iconWidthList JR.null][_iconHeightList JR.null][_ANDROID JR.null][_IOS JR.null][_size JR.null][_width JR.null][_height JR.null][_generatedBufferedImageArray JR.null][_imagePersistanceUtil JR.null][_filePath JR.null][_endIndex JR.null][_path JR.null][_newFilePath JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_RUN (get-field f_commonStrings this)) _e)))])
                    (set! _imageUtil (ImageUtil.jm_getInstance_0))
                    (set! _stringMaker (StringMaker.jnew_0))
                    (set! _imageProcessorInput (send this jm_getImageProcessorInput_0))
                    (set! _files (send _imageProcessorInput jm_getFiles_0))
                    (set! _iconWidthList (BasicArrayListD.jnew_0))
                    (set! _iconHeightList (BasicArrayListD.jnew_0))
                    (send _iconWidthList jm_add_1 864)
                    (send _iconHeightList jm_add_1 864)
                    (set! _ANDROID "android-icon-")
                    (set! _IOS "ios-icon-")
                    (set! _size (send _iconWidthList jm_size_0))
                    (set! _width 0)
                    (set! _height 0)
                    (begin
                        (set! _index2 0)
                        (let/ec jbreak (let jloop () (when (< _index2 _size)
                            (let/ec jcontinue
                        (set! _width (JR.i32 (JR.toIntegral (send _iconWidthList jm_get_1 _index2))))
                        (set! _height (JR.i32 (JR.toIntegral (send _iconHeightList jm_get_1 _index2))))
                        (set! _generatedBufferedImageArray (send _imageUtil jm_createBufferedImage3_4 (send _imageProcessorInput jm_getBufferedImageArray_0) _width _height #t))
                        (set! _imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
                        (begin
                            (set! _index 0)
                            (let/ec jbreak (let jloop () (when (< _index (JR.length _generatedBufferedImageArray))
                                (let/ec jcontinue
                            (set! _filePath (send (vector-ref _files _index) jm_getAbsolutePath_0))
                            (set! _endIndex (JR.lastIndexOf _filePath 92))
                            (set! _path (JR.substring _filePath 0 (JR.i32 (+ _endIndex 1))))
                            (send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
                            (send (send (send (send _stringMaker jm_append_1 _path) jm_append_1 _ANDROID) jm_appendint_1 _width) jm_append_1 (get-field f__PNG (CanvasStrings.jm_getInstance_0)))
                            (set! _newFilePath (send _stringMaker jm_toString_0))
                            (send _imagePersistanceUtil jm_saveWithBatik_2 (AbFile.jm_createAbFile_1 _newFilePath) (vector-ref _generatedBufferedImageArray _index))
                            (send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
                            (send (send (send (send _stringMaker jm_append_1 _path) jm_append_1 _IOS) jm_appendint_1 _width) jm_append_1 (get-field f__PNG (CanvasStrings.jm_getInstance_0)))
                            (set! _newFilePath (send _stringMaker jm_toString_0))
                            (send _imagePersistanceUtil jm_saveWithBatik_2 (AbFile.jm_createAbFile_1 _newFilePath) (vector-ref _generatedBufferedImageArray _index)))
                                (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                            (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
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
        (JR.set-field! f_aboveJButton this (JButton.jnew_0))
        (JR.send (JR.get-field f_aboveJButton this) jm_setText_1 "Process")
        (JR.send (JR.get-field f_aboveJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_aboveJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_aboveJButton this)) jm_addGap_3 0 335 (Short.jstatic_MAX_VALUE))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_aboveJButton this)) jm_addContainerGap_2 286 (Short.jstatic_MAX_VALUE)))))))
    (define/public (jm_aboveJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_process_0))))))
(define (CreateIconImagesJPanel.jclassValue) CreateIconImagesJPanel%)
(JR.registerType "CreateIconImagesJPanel" CreateIconImagesJPanel%)

(define (CreateIconImagesJPanel.jinit_1 this _imageProcessorInput)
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
        (set! _araster (JR.send (vector-ref (JR.send (JR.get-field f_imageProcessorInput this) jm_getBufferedImageArray_0) 0) jm_getAlphaRaster_0))
        (if (JR.null? _araster)
            (begin
            (JR.println "there is no Alpha channel!!!!!!!!!"))
            (begin
            (JR.println "Alpha channel found !"))))))
(define (CreateIconImagesJPanel.jnew_1 _imageProcessorInput)
  (define this (new CreateIconImagesJPanel% [jclass "CreateIconImagesJPanel"]))
  (CreateIconImagesJPanel.jinit_1 this _imageProcessorInput)
  this)



