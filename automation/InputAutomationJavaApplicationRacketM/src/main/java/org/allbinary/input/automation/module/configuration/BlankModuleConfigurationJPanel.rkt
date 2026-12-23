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
;; package org.allbinary.input.automation.module.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Short.rkt")
(provide (all-defined-out))

(define BlankModuleConfigurationJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel")
    (field [f_jLabel1 JR.null])
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "No Configuration Available")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_2 231 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addGap_3 225 225 225)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addContainerGap_2 362 (Short.jstatic_MAX_VALUE)))))))))
(define (BlankModuleConfigurationJPanel.jclassValue) BlankModuleConfigurationJPanel%)
(JR.registerType "BlankModuleConfigurationJPanel" BlankModuleConfigurationJPanel%)

(define (BlankModuleConfigurationJPanel.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0))))
(define (BlankModuleConfigurationJPanel.jnew_0)
  (define this (new BlankModuleConfigurationJPanel% [jclass "BlankModuleConfigurationJPanel"]))
  (BlankModuleConfigurationJPanel.jinit_0 this)
  this)



