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
  "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"
  "../../../../java/awt/Dimension.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/awt/event/KeyAdapter.rkt"
  "../../../../java/awt/event/KeyEvent.rkt"
  "../../../../java/beans/PropertyChangeEvent.rkt"
  "../../../../java/beans/PropertyChangeListener.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFile_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImagePersistanceUtil.rkt" (ImagePersistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageStrings.rkt" (ImageStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageUnifierCell.rkt" (ImageUnifierCell.jnew_2)])
(lazy-require ["../../../../org/allbinary/media/image/ImageUnifierProperties.rkt" (ImageUnifierProperties.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageUnifierUtil.rkt" (ImageUnifierUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImagesRatioUtil.rkt" (ImagesRatioUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageIconUnique.rkt" (ImageIconUnique.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/image/ImageProcessorInputCompositeInterface.rkt"))

(define ImageUnifierJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.ImageUnifierJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageStrings JR.null])
    (field [f_imagesRatioUtil JR.null])
    (field [f_imageProcessorInput JR.null])
    (field [f_icon JR.null])
    (field [f_imageUnifierProperties JR.null])
    (field [f_result JR.null])
    (field [f_isImageFillIn #f])
    (field [f_avgRatioJTextField JR.null])
    (field [f_cellHeightJTextField JR.null])
    (field [f_cellRatioJTextField JR.null])
    (field [f_cellWidthJTextField JR.null])
    (field [f_columnsJTextField JR.null])
    (field [f_downJButton JR.null])
    (field [f_fudgeItJButton JR.null])
    (field [f_imageJList JR.null])
    (field [f_jButton1 JR.null])
    (field [f_jButton2 JR.null])
    (field [f_jButtonOrder JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jLabel4 JR.null])
    (field [f_jLabel5 JR.null])
    (field [f_jLabel6 JR.null])
    (field [f_jPanel1 JR.null])
    (field [f_jScrollPane1 JR.null])
    (field [f_jScrollPane2 JR.null])
    (field [f_rowsJTextField JR.null])
    (field [f_upJButton JR.null])
    (define/public (jm_init_0)
    (let ([_imageProcessorInput JR.null][_bufferedImageArray JR.null][_defaultListModel JR.null][_width JR.null][_height JR.null][_newWidth JR.null][_oldRatio JR.null][_newHeight JR.null][_iconBufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)))])
            (set! _imageProcessorInput (JR.send this jm_getImageProcessorInput_0))
            (set! _bufferedImageArray (JR.send _imageProcessorInput jm_getBufferedImageArray_0))
            (JR.set-field! f_icon this (JR.newArray JR.null (JR.length _bufferedImageArray)))
            (set! _defaultListModel (DefaultListModel.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                    (let/ec jcontinue
                (set! _width (JR.send (vector-ref _bufferedImageArray _index) jm_getWidth_0))
                (set! _height (JR.send (vector-ref _bufferedImageArray _index) jm_getHeight_0))
                (set! _newWidth 52)
                (set! _oldRatio (JR.fdiv _width _height))
                (set! _newHeight (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _newWidth) _oldRatio)))
                (set! _iconBufferedImage (JR.send (ImageUtil.jm_getInstance_0) jm_createBufferedImage_4 (vector-ref _bufferedImageArray _index) _newWidth _newHeight #t))
                (vector-set! (JR.get-field f_icon this) _index (ImageIconUnique.jnew_2 _iconBufferedImage _index))
                (JR.send _defaultListModel jm_addElement_1 (vector-ref (JR.get-field f_icon this) _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_imageJList this) jm_setModel_1 _defaultListModel)
            (JR.send this jm_updateOnPropertiesChange_0)))))
    (define/public (jm_updateImage_0)
    (let ([_bufferedImageArray JR.null][_tempBufferedImageArray JR.null][_indexedImageIcon JR.null][_bufferedImage JR.null][_index JR.null][_totalImages JR.null][_averageRatio JR.null][_averageRatioString JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "updateImage" _e)))])
            (set! _bufferedImageArray (JR.send (JR.send this jm_getImageProcessorInput_0) jm_getBufferedImageArray_0))
            (set! _tempBufferedImageArray (JR.newArray JR.null (JR.length _bufferedImageArray)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                    (let/ec jcontinue
                (set! _indexedImageIcon (JR.send (JR.send (JR.get-field f_imageJList this) jm_getModel_0) jm_getElementAt_1 _index))
                (set! _bufferedImage (JR.send (ImageUtil.jm_getInstance_0) jm_createBufferedImage_4 (vector-ref _bufferedImageArray (JR.send _indexedImageIcon jm_getId_0)) (JR.send (JR.send (JR.get-field f_imageUnifierProperties this) jm_getImageUnifierCell_0) jm_getWidth_0) (JR.send (JR.send (JR.get-field f_imageUnifierProperties this) jm_getImageUnifierCell_0) jm_getHeight_0) #f))
                (vector-set! _tempBufferedImageArray _index _bufferedImage))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _totalImages (JR.i32 (* (JR.send (JR.get-field f_imageUnifierProperties this) jm_getRows_0) (JR.send (JR.get-field f_imageUnifierProperties this) jm_getColumns_0))))
            (set! _averageRatio (JR.send (JR.get-field f_imagesRatioUtil this) jm_getAverage_2 _tempBufferedImageArray _totalImages))
            (set! _averageRatioString (JR.str _averageRatio))
            (when (> (string-length _averageRatioString) 4)
                (begin
                (set! _averageRatioString (JR.substring _averageRatioString 0 4))))
            (JR.send (JR.get-field f_avgRatioJTextField this) jm_setText_1 _averageRatioString)
            (JR.send (JR.get-field f_fudgeItJButton this) jm_setEnabled_1 #f)
            (when (not (JR.send (JR.get-field f_imagesRatioUtil this) jm_isEqual_2 _tempBufferedImageArray _totalImages))
                (begin
                (when (JR.get-field f_isImageFillIn this)
                    (begin
                    (JR.send (JR.get-field f_fudgeItJButton this) jm_setEnabled_1 #t)))))
            (JR.send this jm_updateImage_1 _tempBufferedImageArray)))))
    (define/public (jm_updateImageWithFudgedImages_0)
    (let ([_bufferedImageArray JR.null][_tempBufferedImageArray JR.null][_indexedImageIcon JR.null][_bufferedImage JR.null][_index JR.null][_totalImages JR.null][_averageRatio JR.null][_fudgedBufferedImageArray JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "updateImageWithFudgedImages" _e)))])
            (set! _bufferedImageArray (JR.send (JR.send this jm_getImageProcessorInput_0) jm_getBufferedImageArray_0))
            (set! _tempBufferedImageArray (JR.newArray JR.null (JR.length _bufferedImageArray)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                    (let/ec jcontinue
                (set! _indexedImageIcon (JR.send (JR.send (JR.get-field f_imageJList this) jm_getModel_0) jm_getElementAt_1 _index))
                (set! _bufferedImage (JR.send (ImageUtil.jm_getInstance_0) jm_createBufferedImage_4 (vector-ref _bufferedImageArray (JR.send _indexedImageIcon jm_getId_0)) (JR.send (JR.send (JR.get-field f_imageUnifierProperties this) jm_getImageUnifierCell_0) jm_getWidth_0) (JR.send (JR.send (JR.get-field f_imageUnifierProperties this) jm_getImageUnifierCell_0) jm_getHeight_0) #f))
                (vector-set! _tempBufferedImageArray _index _bufferedImage))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _totalImages (JR.i32 (* (JR.send (JR.get-field f_imageUnifierProperties this) jm_getRows_0) (JR.send (JR.get-field f_imageUnifierProperties this) jm_getColumns_0))))
            (set! _averageRatio (JR.send (JR.get-field f_imagesRatioUtil this) jm_getAverage_2 _tempBufferedImageArray _totalImages))
            (set! _fudgedBufferedImageArray (JR.send (JR.get-field f_imagesRatioUtil this) jm_fudge_3 _tempBufferedImageArray _totalImages _averageRatio))
            (JR.send this jm_updateImage_1 _fudgedBufferedImageArray)))))
    (define/public (jm_updateImage_1 _tempBufferedImageArray)
    (let ([_image JR.null][_label JR.null])
      (let/ec jreturn
        (JR.set-field! f_result this (JR.send (ImageUnifierUtil.jm_getInstance_0) jm_getImage_2 _tempBufferedImageArray (JR.get-field f_imageUnifierProperties this)))
        (set! _image (ImageIcon.jnew_1 (JR.get-field f_result this)))
        (set! _label (JLabel.jnew_1 _image))
        (JR.send (JR.send (JR.get-field f_jScrollPane2 this) jm_getViewport_0) jm_add_1 _label)
        (JR.send this jm_updateUI_0))))
    (define/public (jm_updateOnPropertiesChange_0)
    (let ([_imageUnifierCell JR.null][_cellRatio JR.null][_cellRatioString JR.null])
      (let/ec jreturn
        (when (and (and (and (> (JR.valueCall (JR.send (JR.get-field f_rowsJTextField this) jm_getText_0) 'jm_length_0) 0) (> (JR.valueCall (JR.send (JR.get-field f_columnsJTextField this) jm_getText_0) 'jm_length_0) 0)) (> (JR.valueCall (JR.send (JR.get-field f_cellWidthJTextField this) jm_getText_0) 'jm_length_0) 0)) (> (JR.valueCall (JR.send (JR.get-field f_cellHeightJTextField this) jm_getText_0) 'jm_length_0) 0))
            (begin
            (JR.set-field! f_imageUnifierProperties this (ImageUnifierProperties.jnew_0))
            (JR.send (JR.get-field f_imageUnifierProperties this) jm_setRows_1 (JR.send (JR.get-field f_rowsJTextField this) jm_getText_0))
            (JR.send (JR.get-field f_imageUnifierProperties this) jm_setColumns_1 (JR.send (JR.get-field f_columnsJTextField this) jm_getText_0))
            (set! _imageUnifierCell (ImageUnifierCell.jnew_2 (JR.send (JR.get-field f_cellWidthJTextField this) jm_getText_0) (JR.send (JR.get-field f_cellHeightJTextField this) jm_getText_0)))
            (JR.send (JR.get-field f_imageUnifierProperties this) jm_setImageUnifierCell_1 _imageUnifierCell)
            (set! _cellRatio (JR.fdiv (JR.toDouble (JR.send _imageUnifierCell jm_getWidth_0)) (JR.send _imageUnifierCell jm_getHeight_0)))
            (set! _cellRatioString (JR.str _cellRatio))
            (when (> (string-length _cellRatioString) 4)
                (begin
                (set! _cellRatioString (JR.substring _cellRatioString 0 4))))
            (JR.send (JR.get-field f_cellRatioJTextField this) jm_setText_1 _cellRatioString)
            (JR.send this jm_updateImage_0))))))
    (define/public (jm_initComponents_0)
    (let ([_commonPhoneStrings JR.null][_jPanel1Layout JR.null][_layout JR.null])
      (let/ec jreturn
        (set! _commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (JR.set-field! f_jScrollPane1 this (JScrollPane.jnew_0))
        (JR.set-field! f_imageJList this (JList.jnew_0))
        (JR.set-field! f_jScrollPane2 this (JScrollPane.jnew_0))
        (JR.set-field! f_jPanel1 this (JPanel.jnew_0))
        (JR.set-field! f_jButton1 this (JButton.jnew_0))
        (JR.set-field! f_upJButton this (JButton.jnew_0))
        (JR.set-field! f_downJButton this (JButton.jnew_0))
        (JR.set-field! f_fudgeItJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_columnsJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_rowsJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_cellWidthJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel4 this (JLabel.jnew_0))
        (JR.set-field! f_cellHeightJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel5 this (JLabel.jnew_0))
        (JR.set-field! f_cellRatioJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel6 this (JLabel.jnew_0))
        (JR.set-field! f_avgRatioJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jButton2 this (JButton.jnew_0))
        (JR.set-field! f_jButtonOrder this (JButton.jnew_0))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 500 375))
        (JR.send this jm_setPreferredSize_1 (Dimension.jnew_2 0 0))
        (JR.send (JR.get-field f_imageJList this) jm_setMinimumSize_1 (Dimension.jnew_2 50 0))
        (JR.send (JR.get-field f_jScrollPane1 this) jm_setViewportView_1 (JR.get-field f_imageJList this))
        (JR.send (JR.get-field f_jButton1 this) jm_setText_1 "Save")
        (JR.send (JR.get-field f_jButton1 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButton1ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_upJButton this) jm_setText_1 "Up")
        (JR.send (JR.get-field f_upJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_upJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_downJButton this) jm_setText_1 "Down")
        (JR.send (JR.get-field f_downJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_downJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_fudgeItJButton this) jm_setText_1 "Fudge It!")
        (JR.send (JR.get-field f_fudgeItJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_fudgeItJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Columns:")
        (JR.send (JR.get-field f_columnsJTextField this) jm_setText_1 (JR.get-field f_TWO _commonPhoneStrings))
        (JR.send (JR.get-field f_columnsJTextField this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_columnsJTextFieldActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_columnsJTextField this) jm_addPropertyChangeListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_columnsJTextFieldPropertyChange_1 _evt))))]
      [janon (new (class PropertyChangeListener% (super-new)
        (define/public (jm_propertyChange_1 _evt) (janon_m1 this _evt))) [jclass "PropertyChangeListener"])])
    janon))
        (JR.send (JR.get-field f_columnsJTextField this) jm_addKeyListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_columnsJTextFieldKeyPressed_1 _evt))))]
      [janon_m2 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_columnsJTextFieldKeyTyped_1 _evt))))]
      [janon (new (class KeyAdapter% (super-new)
        (define/public (jm_keyPressed_1 _evt) (janon_m1 this _evt))
        (define/public (jm_keyTyped_1 _evt) (janon_m2 this _evt))) [jclass "KeyAdapter"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Rows:")
        (JR.send (JR.get-field f_rowsJTextField this) jm_setText_1 (JR.get-field f_TWO _commonPhoneStrings))
        (JR.send (JR.get-field f_rowsJTextField this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_rowsJTextFieldActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Cell Width:")
        (JR.send (JR.get-field f_cellWidthJTextField this) jm_setText_1 "200")
        (JR.send (JR.get-field f_cellWidthJTextField this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_cellWidthJTextFieldActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel4 this) jm_setText_1 "Cell Height:")
        (JR.send (JR.get-field f_cellHeightJTextField this) jm_setText_1 "150")
        (JR.send (JR.get-field f_cellHeightJTextField this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_cellHeightJTextFieldActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel5 this) jm_setText_1 "Cell Ratio:")
        (JR.send (JR.get-field f_cellRatioJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_jLabel6 this) jm_setText_1 "Avg Image Ratio:")
        (JR.send (JR.get-field f_avgRatioJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_jButton2 this) jm_setText_1 (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)))
        (JR.send (JR.get-field f_jButton2 this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButton2ActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jButtonOrder this) jm_setText_1 "Order")
        (JR.send (JR.get-field f_jButtonOrder this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_jButtonOrderActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _jPanel1Layout (GroupLayout.jnew_1 (JR.get-field f_jPanel1 this)))
        (JR.send (JR.get-field f_jPanel1 this) jm_setLayout_1 _jPanel1Layout)
        (JR.send _jPanel1Layout jm_setHorizontalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_jButton1 this) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_upJButton this) (GroupLayout.jstatic_PREFERRED_SIZE) 71 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 10 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_downJButton this) (GroupLayout.jstatic_PREFERRED_SIZE) 70 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addComponent_5 (JR.get-field f_fudgeItJButton this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 99 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 96 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addComponent_5 (JR.get-field f_avgRatioJTextField this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_jLabel6 this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_cellRatioJTextField this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_jLabel5 this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_cellHeightJTextField this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_cellWidthJTextField this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_jButton2 this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) jm_addGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_1 (JR.get-field f_jLabel1 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_rowsJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 103 (Short.jstatic_MAX_VALUE)) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_columnsJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 102 (Short.jstatic_MAX_VALUE)) jm_addGap_3 1 1 1)))) jm_addComponent_4 (JR.get-field f_jButtonOrder this) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE))) jm_addContainerGap_0)))
        (JR.send _jPanel1Layout jm_setVerticalGroup_1 (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _jPanel1Layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_jButton1 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_upJButton this)) jm_addComponent_1 (JR.get-field f_downJButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jButtonOrder this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_fudgeItJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_4 (JR.get-field f_columnsJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _jPanel1Layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_4 (JR.get-field f_rowsJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_cellWidthJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_cellHeightJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jButton2 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_cellRatioJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addGap_3 7 7 7) jm_addComponent_1 (JR.get-field f_jLabel6 this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_avgRatioJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addGap_3 66 66 66)))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_jScrollPane1 this) (GroupLayout.jstatic_PREFERRED_SIZE) 84 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_jPanel1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_jScrollPane2 this) (GroupLayout.jstatic_DEFAULT_SIZE) 527 (Short.jstatic_MAX_VALUE))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_jPanel1 this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) 0 445 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_jScrollPane2 this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 445 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_jScrollPane1 this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 445 (Short.jstatic_MAX_VALUE))) jm_addContainerGap_0))))))
    (define/public (jm_jButton2ActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateOnPropertiesChange_0))))
    (define/public (jm_columnsJTextFieldKeyPressed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_columnsJTextFieldKeyTyped_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_columnsJTextFieldPropertyChange_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_fudgeItJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateImageWithFudgedImages_0))))
    (define/public (jm_cellHeightJTextFieldActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateOnPropertiesChange_0))))
    (define/public (jm_cellWidthJTextFieldActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateOnPropertiesChange_0))))
    (define/public (jm_columnsJTextFieldActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateOnPropertiesChange_0))))
    (define/public (jm_rowsJTextFieldActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateOnPropertiesChange_0))))
    (define/public (jm_jButton1ActionPerformed_1 _evt)
    (let ([_fileArray JR.null][_file JR.null][_filePath JR.null][_extensionIndex JR.null][_outputFile JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "jButton1ActionPerformed" _e)))])
            (set! _fileArray (JR.send (JR.get-field f_imageProcessorInput this) jm_getFiles_0))
            (set! _file (vector-ref _fileArray 0))
            (set! _filePath (JR.send _file jm_getAbsolutePath_0))
            (set! _extensionIndex (JR.indexOf _filePath (JR.get-field f_PNG_EXTENSION (JR.get-field f_imageStrings this))))
            (set! _filePath (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.substring _filePath 0 _extensionIndex)) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 (JR.send (JR.get-field f_imageUnifierProperties this) jm_getColumns_0)) jm_append_1 "_By_") jm_appendint_1 (JR.send (JR.get-field f_imageUnifierProperties this) jm_getRows_0)) jm_append_1 "_Unified") jm_append_1 (JR.get-field f_PNG_EXTENSION (JR.get-field f_imageStrings this))) jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "New File Path: " _filePath) this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (set! _outputFile (File.jnew_1 _filePath))
            (JR.send (ImagePersistanceUtil.jm_getInstance_0) jm_saveWithBatik_2 (FileWrapperUtil.jm_wrapFile_1 _outputFile) (JR.get-field f_result this))))))
    (define/public (jm_downJButtonActionPerformed_1 _evt)
    (let ([_index JR.null][_defaultListModel JR.null][_indexedImageIcon JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_imageJList this) jm_getSelectedIndex_0))
        (set! _defaultListModel (JR.send (JR.get-field f_imageJList this) jm_getModel_0))
        (when (and (>= _index 0) (< (JR.i32 (+ _index 1)) (JR.send _defaultListModel jm_size_0)))
            (begin
            (set! _indexedImageIcon (JR.send _defaultListModel jm_remove_1 _index))
            (JR.send _defaultListModel jm_insertElementAt_2 _indexedImageIcon (JR.i32 (+ _index 1)))
            (JR.send (JR.get-field f_imageJList this) jm_setSelectedIndex_1 (JR.i32 (+ _index 1)))
            (JR.send this jm_updateImage_0))))))
    (define/public (jm_upJButtonActionPerformed_1 _evt)
    (let ([_index JR.null][_defaultListModel JR.null][_indexedImageIcon JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_imageJList this) jm_getSelectedIndex_0))
        (when (> _index 0)
            (begin
            (set! _defaultListModel (JR.send (JR.get-field f_imageJList this) jm_getModel_0))
            (set! _indexedImageIcon (JR.send _defaultListModel jm_remove_1 _index))
            (JR.send _defaultListModel jm_insertElementAt_2 _indexedImageIcon (JR.i32 (- _index 1)))
            (JR.send (JR.get-field f_imageJList this) jm_setSelectedIndex_1 (JR.i32 (- _index 1)))
            (JR.send this jm_updateImage_0))))))
    (define/public (jm_jButtonOrderActionPerformed_1 _evt)
    (let ([_defaultListModel JR.null][_size JR.null][_last JR.null][_indexedImageIcon JR.null][_index JR.null])
      (let/ec jreturn
        (set! _defaultListModel (JR.send (JR.get-field f_imageJList this) jm_getModel_0))
        (set! _size (JR.send _defaultListModel jm_size_0))
        (set! _last (JR.i32 (- _size 1)))
        (begin
            (set! _index _last)
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _indexedImageIcon (JR.send _defaultListModel jm_remove_1 _last))
            (JR.send _defaultListModel jm_insertElementAt_2 _indexedImageIcon (JR.i32 (- _last _index))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (when (> _size 0)
            (begin
            (JR.send (JR.get-field f_imageJList this) jm_setSelectedIndex_1 0)
            (JR.send this jm_updateImage_0))))))
    (define/public (jm_getImageProcessorInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageProcessorInput this)))))
    (define/public (jm_setImageProcessorInput_1 _imageProcessorInput)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageProcessorInput this _imageProcessorInput)
        (JR.send this jm_init_0))))))
(define (ImageUnifierJPanel.jclassValue) ImageUnifierJPanel%)
(JR.registerType "ImageUnifierJPanel" ImageUnifierJPanel%)

(define (ImageUnifierJPanel.jinit_1 this _imageProcessorInput)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_imageStrings this (ImageStrings.jm_getInstance_0))
    (set-field! f_imagesRatioUtil this (ImagesRatioUtil.jm_getInstance_0))
    
    
    
    
    (set-field! f_isImageFillIn this #t)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.send this jm_setImageProcessorInput_1 _imageProcessorInput))))
(define (ImageUnifierJPanel.jnew_1 _imageProcessorInput)
  (define this (new ImageUnifierJPanel% [jclass "ImageUnifierJPanel"]))
  (ImageUnifierJPanel.jinit_1 this _imageProcessorInput)
  this)



