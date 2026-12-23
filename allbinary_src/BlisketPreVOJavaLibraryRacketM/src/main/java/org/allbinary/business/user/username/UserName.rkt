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
;; package org.allbinary.business.user.username

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME UserData.jstatic_MAXLEN)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define UserName%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.username.UserName")
    (field [f_logUtil JR.null])
    (field [f_userName JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this "isUserNameValid()" _e)))
            (jreturn #f)))])
            (jreturn (JR.send this jm_isValid_1 (JR.get-field f_userName this)))))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_isValid_1 _aUserName)
    (let ([_commonStrings JR.null][_booleanFactory JR.null][_valid JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID _commonStrings) _e)))
            (jreturn #f)))])
            (set! _booleanFactory (BooleanFactory.jm_getInstance_0))
            (set! _valid (JR.get-field f_TRUE _booleanFactory))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VALIDATION (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "UserName: " _aUserName) this (JR.get-field f_IS_VALID _commonStrings))))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 _aUserName 5 (UserData.jstatic_MAXLEN)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VALIDATION (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "UserName is invalid" this (JR.get-field f_IS_VALID _commonStrings))))
                (set! _valid (JR.get-field f_FALSE _booleanFactory))))
            (jreturn _valid)))))))
(define (UserName.jclassValue) UserName%)
(JR.registerType "UserName" UserName%)

(define UserName.jcell_instance 'jnone)
(define (UserName.jstatic_instance)
  (when (eq? UserName.jcell_instance 'jnone) (set! UserName.jcell_instance (UserName.jnew_0)))
  UserName.jcell_instance)
(define (UserName.jsetstatic_instance value) (set! UserName.jcell_instance value))

(define (UserName.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn (void))))
(define (UserName.jnew_0)
  (define this (new UserName% [jclass "UserName"]))
  (UserName.jinit_0 this)
  this)

(define (UserName.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this (JR.send _hashMap jm_get_1 (UserData.jstatic_USERNAME))))))
(define (UserName.jnew_1 _hashMap)
  (define this (new UserName% [jclass "UserName"]))
  (UserName.jinit_1 this _hashMap)
  this)

(define (UserName.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (UserName.jstatic_instance)))))

(define (UserName.jm_getValidationInfo_1 _aUserName)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 _aUserName 5 (UserData.jstatic_MAXLEN)))
            (begin
            (jreturn "Please enter a User Name with more than 5 characters.<br/>")))
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))



