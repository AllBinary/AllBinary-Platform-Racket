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
;; package org.allbinary.business.user.modules.admin.store.web.workflow.editor

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../../org/allbinary/business/user/UserFactoryInterface.rkt")
(lazy-require ["./WorkflowEditorWebStoreAdminUser.rkt" (WorkflowEditorWebStoreAdminUser.jnew_0 WorkflowEditorWebStoreAdminUser.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../org/allbinary/business/user/UserFactoryInterface.rkt"))

(define WorkflowEditorWebStoreAdminUserFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WorkflowEditorWebStoreAdminUser.jnew_0)))))
    (define/public (jm_getInstance_1 _hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (WorkflowEditorWebStoreAdminUser.jnew_1 _hashMap)))))))
(define (WorkflowEditorWebStoreAdminUserFactory.jclassValue) WorkflowEditorWebStoreAdminUserFactory%)
(JR.registerType "WorkflowEditorWebStoreAdminUserFactory" WorkflowEditorWebStoreAdminUserFactory%)

(define (WorkflowEditorWebStoreAdminUserFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WorkflowEditorWebStoreAdminUserFactory.jnew_0)
  (define this (new WorkflowEditorWebStoreAdminUserFactory% [jclass "WorkflowEditorWebStoreAdminUserFactory"]))
  (WorkflowEditorWebStoreAdminUserFactory.jinit_0 this)
  this)



