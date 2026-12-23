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
;; package views.generic.user

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./UserView.rkt")
(lazy-require ["../../../org/allbinary/business/user/username/UserName.rkt" (UserName.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./UserView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define EditValidationView%
  (class UserView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.user.EditValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (when (eq? (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Failed to validate username" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (JR.set-field! f_user this (JR.send (UserEntityFactory.jm_getInstance_0) jm_getUser_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
            (when (JR.null? (JR.get-field f_user this))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "User does not exist" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (when (eq? (JR.send (JR.get-field f_user this) jm_isValid_0) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "User exists but is invalid - Probably manually modified" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (jreturn #t)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (eq? (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Failed to validate username" this "validationInfo()")))
                (JR.send _stringBuffer jm_append_1 "Session User Name is not valid - Your session data has been logged!")))
            (when (JR.null? (JR.get-field f_user this))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "User does not exist" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (JR.send _stringBuffer jm_append_1 "User profile does not exist - Your session data has been logged!")))
            (when (eq? (JR.send (JR.get-field f_user this) jm_isValid_0) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "User exists but is invalid - Probably manually modified" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_user this) jm_validationInfo_0))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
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
(define (EditValidationView.jclassValue) EditValidationView%)
(JR.registerType "EditValidationView" EditValidationView%)

(JR.registerClass! EditValidationView% UserView% #f)

(define (EditValidationView.jinit_1 this _transformInfoInterface)
  (UserView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (EditValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain UserView%)
  (define this (new EditValidationView% [jclass "EditValidationView"]))
  (EditValidationView.jinit_1 this _transformInfoInterface)
  this)



