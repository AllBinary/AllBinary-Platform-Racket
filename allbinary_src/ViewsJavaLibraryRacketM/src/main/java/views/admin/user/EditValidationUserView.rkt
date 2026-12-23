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
  "../../../java/util/HashMap.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./UserView.rkt")
(lazy-require ["../../../org/allbinary/business/user/username/UserName.rkt" (UserName.jnew_1 UserName.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./UserView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define EditValidationUserView%
  (class UserView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.user.EditValidationUserView")
    (field [f_userName JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (if (eq? (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.get-field f_userName this)) #t)
                (begin
                (JR.set-field! f_user this (JR.send (UserEntityFactory.jm_getInstance_0) jm_getUser_1 (JR.get-field f_userName this)))
                (when (JR.null? (JR.get-field f_user this))
                    (begin
                    (jreturn #f))))
                (begin
                (jreturn #f)))
            (jreturn (JR.send (JR.get-field f_user this) jm_isValid_0))))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (if (eq? (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.get-field f_userName this)) #t)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "User Name is valid" this "validationInfo()")))
                (JR.set-field! f_user this (JR.send (UserEntityFactory.jm_getInstance_0) jm_getUser_1 (JR.get-field f_userName this)))
                (when (JR.null? (JR.get-field f_user this))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "User does not exist.<br />")
                    (jreturn (JR.send _stringBuffer jm_toString_0)))))
                (begin
                (JR.send _stringBuffer jm_append_1 "User Name is not valid.<br />")
                (jreturn (JR.send _stringBuffer jm_toString_0))))
            (when (eq? (JR.send (JR.get-field f_user this) jm_isValid_0) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "User exists but is invalid - Probably manually modified" this "validationInfo()")))
                (JR.send _stringBuffer jm_append_1 "User data is not valid - Please call administrator.<br />")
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
(define (EditValidationUserView.jclassValue) EditValidationUserView%)
(JR.registerType "EditValidationUserView" EditValidationUserView%)

(JR.registerClass! EditValidationUserView% UserView% #f)

(define (EditValidationUserView.jinit_1 this _transformInfoInterface)
  (UserView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_httpServletRequest JR.null][_hashMap JR.null])
      (let/ec jreturn
        (void)
        (set! _httpServletRequest (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0))
        (set! _hashMap (JR.send (RequestParams.jnew_1 _httpServletRequest) jm_toHashMap_0))
        (JR.set-field! f_userName this (JR.send (UserName.jnew_1 _hashMap) jm_get_0)))))
(define (EditValidationUserView.jnew_1 _transformInfoInterface)
  (JR.clinitChain UserView%)
  (define this (new EditValidationUserView% [jclass "EditValidationUserView"]))
  (EditValidationUserView.jinit_1 this _transformInfoInterface)
  this)



