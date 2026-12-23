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
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Float.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageAnalysisResultsJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.ImageAnalysisResultsJPanel")
    (field [f_avgBlueJTextField JR.null])
    (field [f_avgGreenJTextField JR.null])
    (field [f_avgRedJTextField JR.null])
    (field [f_jComboBox1 JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jLabel10 JR.null])
    (field [f_jLabel11 JR.null])
    (field [f_jLabel12 JR.null])
    (field [f_jLabel13 JR.null])
    (field [f_jLabel2 JR.null])
    (field [f_jLabel3 JR.null])
    (field [f_jLabel4 JR.null])
    (field [f_jLabel5 JR.null])
    (field [f_jLabel6 JR.null])
    (field [f_jLabel7 JR.null])
    (field [f_jLabel8 JR.null])
    (field [f_jLabel9 JR.null])
    (field [f_matchingPixelsJTextField JR.null])
    (field [f_maxBlueJTextField JR.null])
    (field [f_maxGreenJTextField JR.null])
    (field [f_maxRedJTextField JR.null])
    (field [f_minBlueJTextField JR.null])
    (field [f_minGreenJTextField JR.null])
    (field [f_minRedJTextField JR.null])
    (field [f_percentMatchingJTextField JR.null])
    (field [f_totalPixelsJTextField JR.null])
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel2 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel3 this (JLabel.jnew_0))
        (JR.set-field! f_percentMatchingJTextField this (JTextField.jnew_0))
        (JR.set-field! f_totalPixelsJTextField this (JTextField.jnew_0))
        (JR.set-field! f_matchingPixelsJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jComboBox1 this (JComboBox.jnew_0))
        (JR.set-field! f_jLabel4 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel5 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel6 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel7 this (JLabel.jnew_0))
        (JR.set-field! f_avgRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_avgGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_avgBlueJTextField this (JTextField.jnew_0))
        (JR.set-field! f_minGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel8 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel9 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel10 this (JLabel.jnew_0))
        (JR.set-field! f_minRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_minBlueJTextField this (JTextField.jnew_0))
        (JR.set-field! f_jLabel11 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel12 this (JLabel.jnew_0))
        (JR.set-field! f_jLabel13 this (JLabel.jnew_0))
        (JR.set-field! f_maxRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxBlueJTextField this (JTextField.jnew_0))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Matching Pixels:")
        (JR.send (JR.get-field f_jLabel2 this) jm_setText_1 "Total Pixels:")
        (JR.send (JR.get-field f_jLabel3 this) jm_setText_1 "Percent Matching:")
        (JR.send (JR.get-field f_percentMatchingJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_totalPixelsJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_matchingPixelsJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_jComboBox1 this) jm_setModel_1 (DefaultComboBoxModel.jnew_1 (vector (JR.get-field f_ONE (CommonPhoneStrings.jm_getInstance_0)))))
        (JR.send (JR.get-field f_jComboBox1 this) jm_setEnabled_1 #f)
        (JR.send (JR.get-field f_jLabel4 this) jm_setText_1 "Image:")
        (JR.send (JR.get-field f_jLabel5 this) jm_setText_1 "Average Red:")
        (JR.send (JR.get-field f_jLabel6 this) jm_setText_1 "Average Green:")
        (JR.send (JR.get-field f_jLabel7 this) jm_setText_1 "Average Blue:")
        (JR.send (JR.get-field f_avgRedJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_avgGreenJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_avgBlueJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_minGreenJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_jLabel8 this) jm_setText_1 "Min Red:")
        (JR.send (JR.get-field f_jLabel9 this) jm_setText_1 "Min Green:")
        (JR.send (JR.get-field f_jLabel10 this) jm_setText_1 "Min Blue:")
        (JR.send (JR.get-field f_minRedJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_minBlueJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_jLabel11 this) jm_setText_1 "Max Red:")
        (JR.send (JR.get-field f_jLabel12 this) jm_setText_1 "Max Green:")
        (JR.send (JR.get-field f_jLabel13 this) jm_setText_1 "Max Blue:")
        (JR.send (JR.get-field f_maxRedJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_maxGreenJTextField this) jm_setEditable_1 #f)
        (JR.send (JR.get-field f_maxBlueJTextField this) jm_setEditable_1 #f)
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addComponent_1 (JR.get-field f_jLabel6 this)) jm_addComponent_1 (JR.get-field f_jLabel7 this)) jm_addComponent_1 (JR.get-field f_jLabel4 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_jComboBox1 this) (GroupLayout.jstatic_PREFERRED_SIZE) 81 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_avgBlueJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_avgGreenJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_avgRedJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_totalPixelsJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_percentMatchingJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_matchingPixelsJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel12 this)) jm_addComponent_1 (JR.get-field f_jLabel13 this)) jm_addComponent_1 (JR.get-field f_jLabel8 this)) jm_addComponent_1 (JR.get-field f_jLabel9 this)) jm_addComponent_1 (JR.get-field f_jLabel10 this)) jm_addComponent_1 (JR.get-field f_jLabel11 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_minRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_maxGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_minGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_minBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_maxRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_maxBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addContainerGap_2 18 (Short.jstatic_MAX_VALUE))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel4 this)) jm_addComponent_4 (JR.get-field f_jComboBox1 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_4 (JR.get-field f_matchingPixelsJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel8 this)) jm_addComponent_4 (JR.get-field f_minRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel2 this)) jm_addComponent_4 (JR.get-field f_totalPixelsJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel9 this)) jm_addComponent_4 (JR.get-field f_minGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel3 this)) jm_addComponent_4 (JR.get-field f_percentMatchingJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel10 this)) jm_addComponent_4 (JR.get-field f_minBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel5 this)) jm_addComponent_4 (JR.get-field f_avgRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel11 this)) jm_addComponent_4 (JR.get-field f_maxRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel6 this)) jm_addComponent_4 (JR.get-field f_avgGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_4 (JR.get-field f_maxGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel12 this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel7 this)) jm_addComponent_4 (JR.get-field f_avgBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_jLabel13 this)) jm_addComponent_4 (JR.get-field f_maxBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))))))))
    (define/public (jm_updateImageColorRangeResults_1 _imageAnalysisResults)
    (let ([_imageColorRangeResults JR.null][_imageColorResults JR.null])
      (let/ec jreturn
        (set! _imageColorRangeResults (JR.send _imageAnalysisResults jm_getImageColorRangeResults_0))
        (JR.send (JR.get-field f_matchingPixelsJTextField this) jm_setText_1 (JR.str (JR.send _imageColorRangeResults jm_getMatchingPixelsChecked_0)))
        (JR.send (JR.get-field f_totalPixelsJTextField this) jm_setText_1 (JR.str (JR.send _imageColorRangeResults jm_getTotalPixelsChecked_0)))
        (JR.send (JR.get-field f_percentMatchingJTextField this) jm_setText_1 (JR.str (JR.send _imageColorRangeResults jm_getPercent_0)))
        (set! _imageColorResults (JR.send _imageAnalysisResults jm_getImageColorResults_0))
        (JR.send (JR.get-field f_avgRedJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorAverage_0) jm_getAvgRed_0)))
        (JR.send (JR.get-field f_avgGreenJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorAverage_0) jm_getAvgGreen_0)))
        (JR.send (JR.get-field f_avgBlueJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorAverage_0) jm_getAvgBlue_0)))
        (JR.send (JR.get-field f_minRedJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMinRed_0)))
        (JR.send (JR.get-field f_minGreenJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMinGreen_0)))
        (JR.send (JR.get-field f_minBlueJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMinBlue_0)))
        (JR.send (JR.get-field f_maxRedJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMaxRed_0)))
        (JR.send (JR.get-field f_maxGreenJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMaxGreen_0)))
        (JR.send (JR.get-field f_maxBlueJTextField this) jm_setText_1 (JR.str (JR.send (JR.send _imageColorResults jm_getColorRange_0) jm_getMaxBlue_0))))))))
(define (ImageAnalysisResultsJPanel.jclassValue) ImageAnalysisResultsJPanel%)
(JR.registerType "ImageAnalysisResultsJPanel" ImageAnalysisResultsJPanel%)

(define (ImageAnalysisResultsJPanel.jinit_1 this _imageAnalysisResultsArray)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_imageAnalysisResults JR.null])
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (set! _imageAnalysisResults (vector-ref _imageAnalysisResultsArray 0))
        (JR.send this jm_updateImageColorRangeResults_1 _imageAnalysisResults))))
(define (ImageAnalysisResultsJPanel.jnew_1 _imageAnalysisResultsArray)
  (define this (new ImageAnalysisResultsJPanel% [jclass "ImageAnalysisResultsJPanel"]))
  (ImageAnalysisResultsJPanel.jinit_1 this _imageAnalysisResultsArray)
  this)



