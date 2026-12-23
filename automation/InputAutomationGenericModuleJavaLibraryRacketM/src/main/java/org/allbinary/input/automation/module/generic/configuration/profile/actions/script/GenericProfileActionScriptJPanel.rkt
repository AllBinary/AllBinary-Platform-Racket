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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/awt/event/MouseEvent.rkt"
  "../../../../../../../../../../org/allbinary/input/automation/actions/script/JTreeInterface.rkt"
  "../../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../../java/awt/GridLayout.rkt"
  "../../../../../../../../../../java/awt/event/MouseAdapter.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface.rkt" (CustomTreeNodeInterface.jclassValue)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../org/allbinary/input/automation/actions/script/JTreeInterface.rkt"))

(define GenericProfileActionScriptJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_defaultMutableTreeNode JR.null])
    (field [f_genericProfileActionScript JR.null])
    (field [f_actionScriptJTree JR.null])
    (field [f_jScrollPane1 JR.null])
    (define/public (jm_updateJTree_0)
    (let ([_defaultTreeModel JR.null])
      (let/ec jreturn
        (set! _defaultTreeModel (DefaultTreeModel.jnew_1 (JR.send this jm_getGenericProfileActionScript_0)))
        (JR.send (JR.send this jm_getActionScriptJTree_0) jm_setModel_1 _defaultTreeModel)
        (JR.send this jm_repaint_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Updated UI" this "updateJTree"))))
    (define/public (jm_getGenericProfileActionScript_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActionScript this)))))
    (define/public (jm_setGenericProfileActionScript_1 _genericProfileActionScript)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionScript this _genericProfileActionScript))))
    (define/public (jm_getActionScriptJTree_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_actionScriptJTree this)))))
    (define/public (jm_setActionScriptJTree_1 _actionScriptJTree)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_actionScriptJTree this _actionScriptJTree))))
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jScrollPane1 this (JScrollPane.jnew_0))
        (JR.set-field! f_actionScriptJTree this (JTree.jnew_0))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.get-field f_actionScriptJTree this) jm_setPreferredSize_1 (Dimension.jnew_2 500 500))
        (JR.send (JR.get-field f_actionScriptJTree this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_actionScriptJTreeMouseClicked_1 _evt))))]
      [janon_m2 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_actionScriptJTreeMouseReleased_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mouseClicked_1 _evt) (janon_m1 this _evt))
        (define/public (jm_mouseReleased_1 _evt) (janon_m2 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_jScrollPane1 this) jm_setViewportView_1 (JR.get-field f_actionScriptJTree this))
        (JR.send this jm_add_1 (JR.get-field f_jScrollPane1 this)))))
    (define/public (jm_actionScriptJTreeMouseReleased_1 _evt)
    (let ([_button JR.null][_treePath JR.null][_anyType JR.null][_customTreeNodeInterface JR.null][_jPopupMenu JR.null])
      (let/ec jreturn
        (set! _button (JR.send _evt jm_getButton_0))
        (when (= _button (MouseEvent.jstatic_BUTTON3))
            (begin
            (set! _treePath (JR.send (JR.send this jm_getActionScriptJTree_0) jm_getSelectionPath_0))
            (when (not (JR.null? _treePath))
                (begin
                (set! _anyType (JR.send _treePath jm_getLastPathComponent_0))
                (when (is-a? _anyType (CustomTreeNodeInterface.jclassValue))
                    (begin
                    (set! _customTreeNodeInterface _anyType)
                    (set! _jPopupMenu (JR.send _customTreeNodeInterface jm_getJPopupMenu_0))
                    (JR.send _jPopupMenu jm_show_3 (JR.send _evt jm_getSource_0) (JR.send _evt jm_getX_0) (JR.send _evt jm_getY_0)))))))))))
    (define/public (jm_actionScriptJTreeMouseClicked_1 _evt)
    (let ()
      (let/ec jreturn (void))))))
(define (GenericProfileActionScriptJPanel.jclassValue) GenericProfileActionScriptJPanel%)
(JR.registerType "GenericProfileActionScriptJPanel" GenericProfileActionScriptJPanel%)

(define (GenericProfileActionScriptJPanel.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_defaultMutableTreeNode this (DefaultMutableTreeNode.jnew_1 "Root"))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0))))
(define (GenericProfileActionScriptJPanel.jnew_0)
  (define this (new GenericProfileActionScriptJPanel% [jclass "GenericProfileActionScriptJPanel"]))
  (GenericProfileActionScriptJPanel.jinit_0 this)
  this)



