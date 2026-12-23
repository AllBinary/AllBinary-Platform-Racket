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
;; package views.admin.user

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./UsersView.rkt")
(lazy-require ["../../../org/allbinary/business/user/role/UserRoleB.rkt" (UserRoleB.jm_getRole_1)])
(lazy-require ["../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./UsersView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define UsersValidationView%
  (class UsersView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.user.UsersValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (if (> (JR.send (JR.get-field f_userVector this) jm_size_0) 0)
                (begin
                (jreturn #t))
                (begin
                (jreturn #f)))))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (jreturn "No Users")))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (UsersValidationView.jclassValue) UsersValidationView%)
(JR.registerType "UsersValidationView" UsersValidationView%)

(JR.registerClass! UsersValidationView% UsersView% #f)

(define (UsersValidationView.jinit_1 this _transformInfoInterface)
  (UsersView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_httpTransformInfoInterface JR.null][_role JR.null][_userRole JR.null])
      (let/ec jreturn
        (void)
        (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
        (set! _role (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_get_1 (JR.toString (UserRoleData.jstatic_NAME))))
        (set! _userRole (UserRoleB.jm_getRole_1 _role))
        (JR.set-field! f_userVector this (JR.send (UserEntityFactory.jm_getInstance_0) jm_getUsersWithRole_1 _userRole)))))
(define (UsersValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain UsersView%)
  (define this (new UsersValidationView% [jclass "UsersValidationView"]))
  (UsersValidationView.jinit_1 this _transformInfoInterface)
  this)



