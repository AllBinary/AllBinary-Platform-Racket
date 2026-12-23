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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../../java/awt/Insets.rkt"
  "../../../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/input/media/image/InputImageType.rkt" (InputImageType.jm_getAllAsVector_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageTypes.rkt" (ImageTypes.jm_valueOf_1)])
(provide (all-defined-out))

(define ImageActionScriptOutputJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_capturedImageActionScriptOutputInterface JR.null])
    (field [f_capturedImageActionJButton JR.null])
    (field [f_capturedImageActionJDialog JR.null])
    (field [f_displayJCheckBox JR.null])
    (field [f_itemTypesJList JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_jScrollPane1 JR.null])
    (field [f_okJButton JR.null])
    (field [f_saveJCheckBox JR.null])
    (field [f_titleJLabel JR.null])
    (define/public (jm_set_0)
    (let ([_imageTypes JR.null][_vector JR.null][_selectedArray JR.null][_size JR.null][_imageType JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_setImageTypeJlistModel_0)
        (set! _imageTypes (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_getImageTypes_0))
        (set! _vector (JR.send _imageTypes jm_getVector_0))
        (set! _selectedArray (JR.newTypedArray #\I 0 (JR.send _vector jm_size_0)))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _imageType (JR.send _vector jm_get_1 _index))
            (vector-set! _selectedArray (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (JR.send _imageType jm_getIndex_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_itemTypesJList this) jm_setSelectedIndices_1 _selectedArray)
        (when (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_isSaved_0)
            (begin
            (JR.send (JR.get-field f_saveJCheckBox this) jm_setSelected_1 #t)))
        (when (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_isSaved_0)
            (begin
            (JR.send (JR.get-field f_displayJCheckBox this) jm_setSelected_1 #t)))
        (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_log_0))))
    (define/public (jm_update_0)
    (let ([_anyType JR.null][_imageTypes JR.null])
      (let/ec jreturn
        (set! _anyType (JR.send (JR.get-field f_itemTypesJList this) jm_getSelectedValues_0))
        (set! _imageTypes (ImageTypes.jm_valueOf_1 _anyType))
        (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_setImageTypes_1 _imageTypes)
        (if (JR.send (JR.get-field f_saveJCheckBox this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_setSaved_1 #t))
            (begin
            (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_setSaved_1 #f)))
        (if (JR.send (JR.get-field f_displayJCheckBox this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_setDisplay_1 #t))
            (begin
            (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_setDisplay_1 #f)))
        (JR.send (JR.get-field f_capturedImageActionScriptOutputInterface this) jm_log_0))))
    (define/public (jm_setImageTypeJlistModel_0)
    (let ([_defaultListModel JR.null][_vector JR.null][_size JR.null][_imageType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _defaultListModel (DefaultListModel.jnew_0))
        (set! _vector (InputImageType.jm_getAllAsVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _imageType (JR.send _vector jm_get_1 _index))
            (JR.send _defaultListModel jm_addElement_1 (JR.send _imageType jm_getName_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_itemTypesJList this) jm_setModel_1 _defaultListModel))))
    (define/public (jm_getCapturedImageActionJDialog_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_capturedImageActionJDialog this)))))
    (define/public (jm_setCapturedImageActionJDialog_1 _capturedImageActionJDialog)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_capturedImageActionJDialog this _capturedImageActionJDialog))))
    (define/public (jm_initComponents_0)
    (let ([_capturedImageActionJDialogLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_capturedImageActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_saveJCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_displayJCheckBox this (JCheckBox.jnew_0))
        (JR.set-field! f_jScrollPane1 this (JScrollPane.jnew_0))
        (JR.set-field! f_itemTypesJList this (JList.jnew_0))
        (JR.set-field! f_capturedImageActionJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_capturedImageActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 250 250))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "Image Output Options")
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_saveJCheckBox this) jm_setText_1 "Save To File")
        (JR.send (JR.get-field f_saveJCheckBox this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_saveJCheckBox this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_displayJCheckBox this) jm_setText_1 "Display")
        (JR.send (JR.get-field f_displayJCheckBox this) jm_setBorder_1 (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (JR.send (JR.get-field f_displayJCheckBox this) jm_setMargin_1 (Insets.jnew_4 0 0 0 0))
        (JR.send (JR.get-field f_displayJCheckBox this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_displayJCheckBoxActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_itemTypesJList this) jm_setModel_1 (let* (
      [_strings (vector "Item 1" "Item 2" "Item 3" "Item 4" "Item 5")]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (jreturn (JR.length _strings)))))]
      [janon_m2 (lambda (janonSelf _i)
    (let ()
      (let/ec jreturn
                (jreturn (vector-ref _strings _i)))))]
      [janon (new (class AbstractListModel% (super-new)
        (define/public (jm_getSize_0) (janon_m1 this))
        (define/public (jm_getElementAt_1 _i) (janon_m2 this _i))) [jclass "AbstractListModel"])])
    janon))
        (JR.send (JR.get-field f_jScrollPane1 this) jm_setViewportView_1 (JR.get-field f_itemTypesJList this))
        (set! _capturedImageActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_capturedImageActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_capturedImageActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _capturedImageActionJDialogLayout)
        (JR.send _capturedImageActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _capturedImageActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 61 61 61) jm_addComponent_1 (JR.get-field f_titleJLabel this))) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_displayJCheckBox this)) jm_addComponent_2 (JR.get-field f_saveJCheckBox this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)))) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 84 84 84) jm_addComponent_1 (JR.get-field f_okJButton this))))) jm_addGroup_1 (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_4 (JR.get-field f_jScrollPane1 this) (GroupLayout.jstatic_DEFAULT_SIZE) 216 (Short.jstatic_MAX_VALUE)))) jm_addContainerGap_0)))
        (JR.send _capturedImageActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _capturedImageActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _capturedImageActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addGap_3 5 5 5) jm_addComponent_4 (JR.get-field f_jScrollPane1 this) (GroupLayout.jstatic_DEFAULT_SIZE) 105 (Short.jstatic_MAX_VALUE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_saveJCheckBox this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_displayJCheckBox this)) jm_addGap_3 9 9 9) jm_addComponent_1 (JR.get-field f_okJButton this)) jm_addContainerGap_0)))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 100 0))
        (JR.send (JR.get-field f_capturedImageActionJButton this) jm_setText_1 "Edit")
        (JR.send (JR.get-field f_capturedImageActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_capturedImageActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Capture Image:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_capturedImageActionJButton this))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_capturedImageActionJButton this)))))))
    (define/public (jm_displayJCheckBoxActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_update_0)
        (JR.send (JR.send this jm_getCapturedImageActionJDialog_0) jm_setVisible_1 #f))))
    (define/public (jm_capturedImageActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getCapturedImageActionJDialog_0) jm_setVisible_1 #t))))))
(define (ImageActionScriptOutputJPanel.jclassValue) ImageActionScriptOutputJPanel%)
(JR.registerType "ImageActionScriptOutputJPanel" ImageActionScriptOutputJPanel%)

(define (ImageActionScriptOutputJPanel.jinit_1 this _capturedImageActionScriptOutputInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_capturedImageActionScriptOutputInterface this _capturedImageActionScriptOutputInterface)
        (JR.send this jm_set_0))))
(define (ImageActionScriptOutputJPanel.jnew_1 _capturedImageActionScriptOutputInterface)
  (define this (new ImageActionScriptOutputJPanel% [jclass "ImageActionScriptOutputJPanel"]))
  (ImageActionScriptOutputJPanel.jinit_1 this _capturedImageActionScriptOutputInterface)
  this)



