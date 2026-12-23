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
  "../../../../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../../../../java/awt/GridLayout.rkt"
  "../../../../../../../../../../java/lang/Short.rkt")
(provide (all-defined-out))

(define ActionScriptItemJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel")
    (field [f_childActionScriptConditionJPanel JR.null])
    (field [f_newActionScriptConditionJPanel JR.null])
    (field [f_newActionScriptInputJPanel JR.null])
    (field [f_removeJPanel JR.null])
    (field [f_scriptItemJPanel JR.null])
    (define/public (jm_getNewActionScriptInputJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_newActionScriptInputJPanel this)))))
    (define/public (jm_setNewActionScriptInputJPanel_1 _newActionScriptInputJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newActionScriptInputJPanel this _newActionScriptInputJPanel))))
    (define/public (jm_getRemoveJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_removeJPanel this)))))
    (define/public (jm_setRemoveJPanel_1 _removeJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_removeJPanel this _removeJPanel))))
    (define/public (jm_getScriptItemJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_scriptItemJPanel this)))))
    (define/public (jm_setScriptItemJPanel_1 _scriptItemJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scriptItemJPanel this _scriptItemJPanel))))
    (define/public (jm_getNewActionScriptConditionJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_newActionScriptConditionJPanel this)))))
    (define/public (jm_setNewActionScriptConditionJPanel_1 _newActionScriptConditionJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newActionScriptConditionJPanel this _newActionScriptConditionJPanel))))
    (define/public (jm_getChildActionScriptConditionJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_childActionScriptConditionJPanel this)))))
    (define/public (jm_setChildActionScriptConditionJPanel_1 _childActionScriptConditionJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_childActionScriptConditionJPanel this _childActionScriptConditionJPanel))))
    (define/public (jm_initComponents_0)
    (let ([_childActionScriptConditionJPanelLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_newActionScriptInputJPanel this (JPanel.jnew_0))
        (JR.set-field! f_childActionScriptConditionJPanel this (JPanel.jnew_0))
        (JR.set-field! f_newActionScriptConditionJPanel this (JPanel.jnew_0))
        (JR.set-field! f_scriptItemJPanel this (JPanel.jnew_0))
        (JR.set-field! f_removeJPanel this (JPanel.jnew_0))
        (JR.send (JR.get-field f_newActionScriptInputJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (set! _childActionScriptConditionJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_childActionScriptConditionJPanel this)))
        (JR.send (JR.get-field f_childActionScriptConditionJPanel this) jm_setLayout_1 _childActionScriptConditionJPanelLayout)
        (JR.send _childActionScriptConditionJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _childActionScriptConditionJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 229 (Short.jstatic_MAX_VALUE)))
        (JR.send _childActionScriptConditionJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _childActionScriptConditionJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 8 (Short.jstatic_MAX_VALUE)))
        (JR.send (JR.get-field f_newActionScriptConditionJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.get-field f_scriptItemJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (JR.send (JR.get-field f_removeJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (JR.send (JR.get-field f_removeJPanel this) jm_setMinimumSize_1 (Dimension.jnew_2 30 20))
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_scriptItemJPanel this) (GroupLayout.jstatic_PREFERRED_SIZE) 167 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_removeJPanel this) (GroupLayout.jstatic_DEFAULT_SIZE) 56 (Short.jstatic_MAX_VALUE))) jm_addComponent_4 (JR.get-field f_newActionScriptInputJPanel this) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_newActionScriptConditionJPanel this) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_childActionScriptConditionJPanel this) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_scriptItemJPanel this) (GroupLayout.jstatic_DEFAULT_SIZE) 31 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_removeJPanel this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 31 (Short.jstatic_MAX_VALUE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_childActionScriptConditionJPanel this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_newActionScriptConditionJPanel this) (GroupLayout.jstatic_PREFERRED_SIZE) 28 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_newActionScriptInputJPanel this) (GroupLayout.jstatic_PREFERRED_SIZE) 30 (GroupLayout.jstatic_PREFERRED_SIZE)))))))))
(define (ActionScriptItemJPanel.jclassValue) ActionScriptItemJPanel%)
(JR.registerType "ActionScriptItemJPanel" ActionScriptItemJPanel%)

(define (ActionScriptItemJPanel.jinit_0 this)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (ActionScriptItemJPanel.jnew_0)
  (define this (new ActionScriptItemJPanel% [jclass "ActionScriptItemJPanel"]))
  (ActionScriptItemJPanel.jinit_0 this)
  this)



