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
;; package org.allbinary.business.user.modules.admin.store.web.view.editor

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../../org/allbinary/business/user/modules/User.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../org/allbinary/business/user/modules/User.rkt"))

(define ViewEditorWebStoreAdminUser%
  (class User%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUser")
    (define/override (jm_validateSession_1 _weblisketSession)
    (let ()
      (let/ec jreturn
        (super jm_validateSession_1 _weblisketSession)
        (JR.send this jm_updateSession_1 _weblisketSession))))
    (define/override (jm_updateSession_1 _weblisketSession)
    (let ()
      (let/ec jreturn
        (JR.send _weblisketSession jm_setStoreName_1 (JR.send this jm_getPermissions_0)))))))
(define (ViewEditorWebStoreAdminUser.jclassValue) ViewEditorWebStoreAdminUser%)
(JR.registerType "ViewEditorWebStoreAdminUser" ViewEditorWebStoreAdminUser%)

(JR.registerClass! ViewEditorWebStoreAdminUser% User% #f)

(define (ViewEditorWebStoreAdminUser.jinit_0 this)
  (User.jinit_0 this)
    (let ()
      (let/ec jreturn
        (void))))
(define (ViewEditorWebStoreAdminUser.jnew_0)
  (JR.clinitChain User%)
  (define this (new ViewEditorWebStoreAdminUser% [jclass "ViewEditorWebStoreAdminUser"]))
  (ViewEditorWebStoreAdminUser.jinit_0 this)
  this)

(define (ViewEditorWebStoreAdminUser.jinit_1 this _userHashMap)
  (User.jinit_1 this _userHashMap)
    (let ()
      (let/ec jreturn
        (void))))
(define (ViewEditorWebStoreAdminUser.jnew_1 _userHashMap)
  (JR.clinitChain User%)
  (define this (new ViewEditorWebStoreAdminUser% [jclass "ViewEditorWebStoreAdminUser"]))
  (ViewEditorWebStoreAdminUser.jinit_1 this _userHashMap)
  this)



