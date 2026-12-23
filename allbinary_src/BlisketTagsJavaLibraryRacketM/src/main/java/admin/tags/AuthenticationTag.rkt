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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "../../tags/CustomTagSupport.rkt"
  "../../java/lang/Integer.rkt"
  "../../java/lang/Boolean.rkt")
(lazy-require ["../../admin/taghelpers/AuthenticationHelperFactory.rkt" (AuthenticationHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/AuthenticationRequestHelperFactory.rkt" (AuthenticationRequestHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_INVALIDATESESSION)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_NEWPASSWORD GLOBALS2.jstatic_CHANGEPASSWORD GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define AuthenticationTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.AuthenticationTag")
    (field [f_logUtil JR.null])
    (field [f_command JR.null])
    (field [f_userName JR.null])
    (field [f_password JR.null])
    (field [f_newPassword JR.null])
    (field [f_roles JR.null])
    (field [f_propertiesHashMap JR.null])
    (define/public (jm_setCommand_1 _command)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command))))
    (define/public (jm_setUserName_1 _userName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this _userName))))
    (define/public (jm_setPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_password this _value))))
    (define/public (jm_setNewPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newPassword this _value))))
    (define/public (jm_setRoles_1 _values)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_roles this _values))))
    (define/public (jm_changePassword_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "changePassword()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "changePassword" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_newPassword_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "newPassword()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "newPassword" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_invalidateSession_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_resultInteger JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidateSession()" _e)))
            (jreturn (TagSupport.jstatic_SKIP_BODY))))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "invalidateSession" JR.null))
            (set! _resultInteger (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn (JR.i32 (JR.toIntegral _resultInteger)))))))
    (define/public (jm_isSessionOld_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_resultBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isSessionOld()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 "isSessionOld" JR.null))
            (set! _resultBoolean (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _resultBoolean)))))
    (define/public (jm_isRoleValid_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_methodParams JR.null][_method JR.null][_methodArgs JR.null][_resultBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isRoleValid()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _methodParams (vector (JR.javaClass (JR.get-field f_userName this)) (JR.javaClass (JR.get-field f_password this)) (JR.javaClass (JR.get-field f_roles this))))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "isRoleValid" _methodParams))
            (set! _methodArgs (vector (JR.get-field f_userName this) (JR.get-field f_password this) (JR.get-field f_roles this)))
            (set! _resultBoolean (JR.send _method jm_invoke_2 _anyType _methodArgs))
            (jreturn _resultBoolean)))))
    (define/public (jm_validRole_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set valid role")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "validRole()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "validRole" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_invalidRole_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set role invalid")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidRole()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "invalidRole" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_isAuthenticationSessionValid_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_methodParams JR.null][_method JR.null][_methodArgs JR.null][_resultBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isAuthenticationSessionValid()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _methodParams (vector (JR.javaClass (JR.get-field f_roles this))))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "isAuthenticationSessionValid" _methodParams))
            (set! _methodArgs (vector (JR.get-field f_roles this)))
            (set! _resultBoolean (JR.send _method jm_invoke_2 _anyType _methodArgs))
            (jreturn _resultBoolean)))))
    (define/public (jm_processIfNewLogin_0)
    (let ([_anyType JR.null][_helperClass JR.null][_methodParams JR.null][_method JR.null][_methodArgs JR.null][_resultBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processIfNewLogin()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _methodParams (vector (JR.javaClass (JR.get-field f_userName this)) (JR.javaClass (JR.get-field f_password this))))
            (set! _method (JR.send _helperClass jm_getMethod_2 "processIfNewLogin" _methodParams))
            (set! _methodArgs (vector (JR.get-field f_userName this) (JR.get-field f_password this)))
            (set! _resultBoolean (JR.send _method jm_invoke_2 _anyType _methodArgs))
            (jreturn _resultBoolean)))))
    (define/public (jm_processInvalidation_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_resultBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isSetToInvalidate()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (AuthenticationHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "processInvalidation" JR.null))
            (set! _resultBoolean (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _resultBoolean)))))
    (define/public (jm_doStartTag_0)
    (let ([_stringUtil JR.null][_request JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))])
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _request (JR.send (JR.get-field f_pageContext this) jm_getRequest_0))
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 " Request URI: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _request jm_getRequestURI_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (when (not (JR.null? (JR.get-field f_command this)))
                (begin
                (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
                (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_NEWPASSWORD)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New Password" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                    (if (not (JR.send this jm_newPassword_0))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "New Password Request Failed.<p/>")
                        (jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "New Password Was Sent.<p/>")
                        (jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_CHANGEPASSWORD)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Change Password" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                    (if (not (JR.send this jm_changePassword_0))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Password Change Attempt Failed.<p/>")
                        (jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Password Changed Successfully.<p/>")
                        (jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (WeblisketSessionData.jstatic_INVALIDATESESSION)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "INVALIDATESESSION" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                    (jreturn (JR.send this jm_invalidateSession_0)))
                    (begin
                    (when (JR.send this jm_isSessionOld_0)
                        (begin
                        (if (JR.send this jm_processInvalidation_0)
                            (begin
                            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                                (begin
                                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing Invalidation" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Please login again.<p>")
                            (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (begin
                                (jreturn (TagSupport.jstatic_SKIP_BODY)))
                                (begin
                                (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))))
                            (begin
                            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                                (begin
                                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Preparing session for invalidation" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                            (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (begin
                                (jreturn (TagSupport.jstatic_SKIP_BODY)))
                                (begin
                                (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))))))
                    (when (and (and (and (or (JR.null? (JR.get-field f_userName this)) (eq? (JR.compareTo (JR.get-field f_userName this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0)) (or (JR.null? (JR.get-field f_password this)) (eq? (JR.compareTo (JR.get-field f_password this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0))) (not (JR.null? (JR.get-field f_roles this)))) (JR.send this jm_isAuthenticationSessionValid_0))
                        (begin
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Authenticated session is valid" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                        (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                            (begin
                            (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))
                            (begin
                            (jreturn (TagSupport.jstatic_SKIP_BODY))))))
                    (if (and (and (not (JR.null? (JR.get-field f_userName this))) (not (JR.null? (JR.get-field f_password this)))) (JR.send this jm_processIfNewLogin_0))
                        (begin
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing new login." this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                        (if (JR.send this jm_isRoleValid_0)
                            (begin
                            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                                (begin
                                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role is valid - Processing new login" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_validRole_0))
                            (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (begin
                                (jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                                (begin
                                (jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))
                            (begin
                            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                                (begin
                                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role is not valid - Processing new login" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.send this jm_invalidRole_0))
                            (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (begin
                                (jreturn (CustomTagSupport.jstatic_SKIP_BODY)))
                                (begin
                                (jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))))))
                        (begin
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Invalid Login" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                        (when (and (and (and (not (JR.null? (JR.get-field f_userName this))) (not (eq? (JR.compareTo (JR.get-field f_userName this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0))) (not (JR.null? (JR.get-field f_password this)))) (not (eq? (JR.compareTo (JR.get-field f_password this) (JR.get-field f_EMPTY_STRING _stringUtil)) 0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Sorry your username and/or password is invalid.<p/>")))))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Major authentication error - userName: ") jm_append_1 (JR.get-field f_userName this)) jm_append_1 " Password: ") jm_append_1 (JR.get-field f_password this)) jm_append_1 " Command: ") jm_append_1 (JR.get-field f_command this)) jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                        (begin
                        (jreturn (TagSupport.jstatic_SKIP_BODY)))
                        (begin
                        (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))))))))
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))))))
(define (AuthenticationTag.jclassValue) AuthenticationTag%)
(JR.registerType "AuthenticationTag" AuthenticationTag%)

(JR.registerClass! AuthenticationTag% CustomTagSupport% #f)

(define (AuthenticationTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.set-field! f_userName this (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.set-field! f_password this (JR.get-field f_EMPTY_STRING _stringUtil)))))
(define (AuthenticationTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new AuthenticationTag% [jclass "AuthenticationTag"]))
  (AuthenticationTag.jinit_0 this)
  this)



