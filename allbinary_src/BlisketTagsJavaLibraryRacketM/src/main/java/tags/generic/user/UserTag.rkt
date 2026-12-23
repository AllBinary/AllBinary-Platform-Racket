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
;; package tags.generic.user

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_NEW GLOBALS2.jstatic_VIEW GLOBALS2.jstatic_EDIT GLOBALS2.jstatic_BACKUP GLOBALS2.jstatic_RESTORE)])
(provide (all-defined-out))
(provide (all-from-out "../../../tags/StoreValidationTransformTag.rkt"))

(define UserTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.generic.user.UserTag")
    (field [f_role JR.null])
    (define/public (jm_setRole_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_role this _value)
        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (UserRoleData.jstatic_NAME) (JR.get-field f_role this)))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (when (not (JR.null? (JR.send this jm_getCommand_0)))
                (begin
                (when (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.concat (GLOBALS2.jstatic_EDIT) (GLOBALS2.jstatic_EDIT))) 0)
                    (begin
                    (JR.send this jm_setName_1 "Edit Session Validation User View - i.e. User Profile Edit")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.EditValidationView")))
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_NEW)) 0)
                    (begin
                    (JR.send this jm_setName_1 "New User View")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.NewUserView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (JR.send this jm_setName_1 "Add Validation User View")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.AddValidationUserView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_VIEW)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Validation User View")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.ViewValidationUserView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_EDIT)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Validation User View")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.EditValidationUserView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (JR.send this jm_setName_1 "Update Validation User View")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.UpdateValidationUserView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DELETE (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (JR.send this jm_setName_1 "Delete Validation User View")
                    (JR.send this jm_setObjectFile_1 "views.generic.user.DeleteValidationUserView"))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_BACKUP)) 0)
                    (begin
                    (raise (JR.newException "Exception" "View not implemented")))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_RESTORE)) 0)
                    (begin
                    (raise (JR.newException "Exception" "View not implemented")))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DROP (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (raise (JR.newException "Exception" "View not implemented")))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_CREATE (JR.get-field f_commonStrings this))) 0)
                    (begin
                    (raise (JR.newException "Exception" "View not implemented")))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (JR.send this jm_getCommand_0))))))))))))))))
                (jreturn (super jm_doStartTag_0))))
            (raise (JR.newException "Exception" "Command Null"))))))))
(define (UserTag.jclassValue) UserTag%)
(JR.registerType "UserTag" UserTag%)

(JR.registerClass! UserTag% StoreValidationTransformTag% #f)

(define (UserTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    
    (let ()
      (let/ec jreturn (void))))
(define (UserTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new UserTag% [jclass "UserTag"]))
  (UserTag.jinit_0 this)
  this)



