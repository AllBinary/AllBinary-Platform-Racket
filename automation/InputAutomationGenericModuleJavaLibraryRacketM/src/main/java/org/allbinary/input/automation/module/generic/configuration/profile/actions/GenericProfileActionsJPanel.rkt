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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./GenericProfileActionJPanel.rkt" (GenericProfileActionJPanel.jnew_0)])
(provide (all-defined-out))

(define GenericProfileActionsJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_genericProfileActions JR.null])
    (field [f_genericProfileActionJPanel JR.null])
    (field [f_blankGenericProfileActionJPanel JR.null])
    (field [f_deleteActionJButton JR.null])
    (field [f_genericProfileActionsJList JR.null])
    (field [f_genericProfileActionsJPanel JR.null])
    (field [f_genericProfileActionsJScrollPane JR.null])
    (field [f_newActionJButton JR.null])
    (field [f_newProfileActionJDialog JR.null])
    (field [f_newProfileActionJLabel JR.null])
    (field [f_newProfileActionJTextField JR.null])
    (field [f_okNewProfileActionJButton JR.null])
    (field [f_saveJButton JR.null])
    (define/public (jm_initComponents_0)
    (let ([_newProfileActionJDialogLayout JR.null][_blankGenericProfileActionJPanelLayout JR.null][_genericProfileActionsJPanelLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_newProfileActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_newProfileActionJLabel this (JLabel.jnew_0))
        (JR.set-field! f_okNewProfileActionJButton this (JButton.jnew_0))
        (JR.set-field! f_newProfileActionJTextField this (JTextField.jnew_0))
        (JR.set-field! f_genericProfileActionsJPanel this (JPanel.jnew_0))
        (JR.set-field! f_genericProfileActionsJScrollPane this (JScrollPane.jnew_0))
        (JR.set-field! f_genericProfileActionsJList this (JList.jnew_0))
        (JR.set-field! f_newActionJButton this (JButton.jnew_0))
        (JR.set-field! f_deleteActionJButton this (JButton.jnew_0))
        (JR.set-field! f_saveJButton this (JButton.jnew_0))
        (JR.set-field! f_blankGenericProfileActionJPanel this (JPanel.jnew_0))
        (JR.send (JR.get-field f_newProfileActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 250 150))
        (JR.send (JR.get-field f_newProfileActionJDialog this) jm_setResizable_1 #f)
        (JR.send (JR.get-field f_newProfileActionJLabel this) jm_setText_1 "New Action Name")
        (JR.send (JR.get-field f_okNewProfileActionJButton this) jm_setText_1 "Ok")
        (JR.send (JR.get-field f_okNewProfileActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okNewProfileActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _newProfileActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_newProfileActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_newProfileActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _newProfileActionJDialogLayout)
        (JR.send _newProfileActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _newProfileActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _newProfileActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 93 93 93) jm_addComponent_1 (JR.get-field f_okNewProfileActionJButton this))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 75 75 75) jm_addComponent_1 (JR.get-field f_newProfileActionJLabel this))) jm_addGroup_1 (JR.send (JR.send (JR.send _newProfileActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 29 29 29) jm_addComponent_4 (JR.get-field f_newProfileActionJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) 178 (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addContainerGap_2 34 (Short.jstatic_MAX_VALUE))))
        (JR.send _newProfileActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _newProfileActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _newProfileActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_newProfileActionJLabel this)) jm_addGap_3 21 21 21) jm_addComponent_4 (JR.get-field f_newProfileActionJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 20 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_okNewProfileActionJButton this)) jm_addContainerGap_0)))
        (JR.send (JR.get-field f_genericProfileActionsJPanel this) jm_setPreferredSize_1 (Dimension.jnew_2 10000 10000))
        (JR.send (JR.get-field f_genericProfileActionsJList this) jm_addListSelectionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_genericProfileActionsJListValueChanged_1 _evt))))]
      [janon (new (class ListSelectionListener% (super-new)
        (define/public (jm_valueChanged_1 _evt) (janon_m1 this _evt))) [jclass "ListSelectionListener"])])
    janon))
        (JR.send (JR.get-field f_genericProfileActionsJScrollPane this) jm_setViewportView_1 (JR.get-field f_genericProfileActionsJList this))
        (JR.send (JR.get-field f_newActionJButton this) jm_setText_1 "New")
        (JR.send (JR.get-field f_newActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_newActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_deleteActionJButton this) jm_setText_1 "Delete")
        (JR.send (JR.get-field f_deleteActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_deleteActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_saveJButton this) jm_setText_1 "Save")
        (JR.send (JR.get-field f_saveJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_saveJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_blankGenericProfileActionJPanel this) jm_setMinimumSize_1 (Dimension.jnew_2 500 300))
        (set! _blankGenericProfileActionJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_blankGenericProfileActionJPanel this)))
        (JR.send (JR.get-field f_blankGenericProfileActionJPanel this) jm_setLayout_1 _blankGenericProfileActionJPanelLayout)
        (JR.send _blankGenericProfileActionJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _blankGenericProfileActionJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 500 (Short.jstatic_MAX_VALUE)))
        (JR.send _blankGenericProfileActionJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _blankGenericProfileActionJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 296 (Short.jstatic_MAX_VALUE)))
        (set! _genericProfileActionsJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_genericProfileActionsJPanel this)))
        (JR.send (JR.get-field f_genericProfileActionsJPanel this) jm_setLayout_1 _genericProfileActionsJPanelLayout)
        (JR.send _genericProfileActionsJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_genericProfileActionsJScrollPane this) (GroupLayout.jstatic_PREFERRED_SIZE) 95 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_blankGenericProfileActionJPanel this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_newActionJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_deleteActionJButton this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_saveJButton this)) jm_addContainerGap_0)))
        (JR.send _genericProfileActionsJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_newActionJButton this)) jm_addComponent_1 (JR.get-field f_deleteActionJButton this)) jm_addComponent_1 (JR.get-field f_saveJButton this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _genericProfileActionsJPanelLayout jm_createParallelGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) #f) jm_addComponent_4 (JR.get-field f_blankGenericProfileActionJPanel this) 0 296 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_genericProfileActionsJScrollPane this) (GroupLayout.jstatic_DEFAULT_SIZE) 296 (Short.jstatic_MAX_VALUE))) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_genericProfileActionsJPanel this) (GroupLayout.jstatic_PREFERRED_SIZE) 596 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_genericProfileActionsJPanel this) (GroupLayout.jstatic_PREFERRED_SIZE) 336 (GroupLayout.jstatic_PREFERRED_SIZE))))))
    (define/public (jm_setModel_0)
    (let ([_defaultListModelHelper JR.null])
      (let/ec jreturn
        (set! _defaultListModelHelper (JR.send (JR.send this jm_getGenericProfileActions_0) jm_getDefaultListModelHelper_0))
        (when (> (JR.send (JR.send _defaultListModelHelper jm_getListModel_0) jm_getSize_0) 0)
            (begin
            (JR.send (JR.get-field f_genericProfileActionsJList this) jm_setModel_1 (JR.send _defaultListModelHelper jm_getListModel_0)))))))
    (define/public (jm_saveJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "saveJButtonActionPerformed" _e)))])
            (JR.send (JR.send this jm_getGenericProfileActions_0) jm_save_0)))))
    (define/public (jm_updateProfileActionUI_1 _profileActionNameString)
    (let ([_genericProfileAction JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_blankGenericProfileActionJPanel this) jm_removeAll_0)
        (when (not (JR.null? _profileActionNameString))
            (begin
            (set! _genericProfileAction (JR.send (JR.send this jm_getGenericProfileActions_0) jm_getAction_1 _profileActionNameString))
            (JR.send this jm_setGenericProfileActionJPanel_1 (GenericProfileActionJPanel.jnew_0))
            (JR.send (JR.send this jm_getGenericProfileActionJPanel_0) jm_setGenericProfileAction_1 _genericProfileAction)
            (JR.send (JR.send this jm_getGenericProfileActionJPanel_0) jm_updateProfileActionUI_0)
            (set! _layout (JR.send (JR.get-field f_blankGenericProfileActionJPanel this) jm_getLayout_0))
            (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 395 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.send this jm_getGenericProfileActionJPanel_0) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 256 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.send this jm_getGenericProfileActionJPanel_0) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Setting Configuration Profile Actions JPanel" this "genericProfileActionsJListValueChanged"))))))
    (define/public (jm_genericProfileActionsJListValueChanged_1 _evt)
    (let ([_profileActionNameString JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "genericProfileActionsJListValueChanged" _e)))])
            (set! _profileActionNameString (JR.send (JR.get-field f_genericProfileActionsJList this) jm_getSelectedValue_0))
            (JR.send this jm_updateProfileActionUI_1 _profileActionNameString)))))
    (define/public (jm_okNewProfileActionJButtonActionPerformed_1 _evt)
    (let ([_newActionName JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "okNewProfileActionJButtonActionPerformed" _e)))])
            (set! _newActionName (JR.send (JR.get-field f_newProfileActionJTextField this) jm_getText_0))
            (JR.send (JR.send this jm_getGenericProfileActions_0) jm_add_1 _newActionName)
            (JR.send this jm_setModel_0)
            (JR.send (JR.get-field f_genericProfileActionsJList this) jm_setSelectedValue_2 _newActionName #t)
            (JR.send (JR.get-field f_newProfileActionJDialog this) jm_setVisible_1 #f)
            (JR.send this jm_updateProfileActionUI_1 _newActionName)))))
    (define/public (jm_deleteActionJButtonActionPerformed_1 _evt)
    (let ([_anyType JR.null][_nextSelectedValueString JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "deleteActionJButtonActionPerformed" _e)))])
            (set! _anyType (JR.send (JR.get-field f_genericProfileActionsJList this) jm_getSelectedValues_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _anyType))
                    (let/ec jcontinue
                (set! _nextSelectedValueString (vector-ref _anyType _index))
                (JR.send (JR.send this jm_getGenericProfileActions_0) jm_remove_1 _nextSelectedValueString))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send this jm_selectFirstElement_0)))))
    (define/public (jm_selectFirstElement_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setModel_0)
        (if (> (JR.send (JR.send (JR.get-field f_genericProfileActionsJList this) jm_getModel_0) jm_getSize_0) 0)
            (begin
            (JR.send (JR.get-field f_genericProfileActionsJList this) jm_setSelectedValue_2 (JR.send (JR.send (JR.get-field f_genericProfileActionsJList this) jm_getModel_0) jm_getElementAt_1 0) #t)
            (JR.send this jm_updateProfileActionUI_1 (JR.send (JR.send (JR.get-field f_genericProfileActionsJList this) jm_getModel_0) jm_getElementAt_1 0)))
            (begin
            (JR.send (JR.get-field f_blankGenericProfileActionJPanel this) jm_removeAll_0)
            (JR.send (JR.get-field f_blankGenericProfileActionJPanel this) jm_repaint_0))))))
    (define/public (jm_getGenericProfileActionJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActionJPanel this)))))
    (define/public (jm_setGenericProfileActionJPanel_1 _genericProfileActionJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionJPanel this _genericProfileActionJPanel))))
    (define/public (jm_getGenericProfileActions_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActions this)))))
    (define/public (jm_setGenericProfileActions_1 _genericProfileActions)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActions this _genericProfileActions))))
    (define/public (jm_newActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_newProfileActionJDialog this) jm_setVisible_1 #t))))))
(define (GenericProfileActionsJPanel.jclassValue) GenericProfileActionsJPanel%)
(JR.registerType "GenericProfileActionsJPanel" GenericProfileActionsJPanel%)

(define (GenericProfileActionsJPanel.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (GenericProfileActionsJPanel.jnew_0)
  (define this (new GenericProfileActionsJPanel% [jclass "GenericProfileActionsJPanel"]))
  (GenericProfileActionsJPanel.jinit_0 this)
  this)



