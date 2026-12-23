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
  "../../java/util/Calendar.rkt"
  "../../tags/CustomTagSupport.rkt"
  "../../java/lang/Integer.rkt"
  "../../java/lang/Boolean.rkt")
(lazy-require ["../../org/allbinary/business/init/InstallerInfo.rkt" (InstallerInfo.jnew_0)])
(lazy-require ["../../org/allbinary/business/user/role/BasicUserRoleFactory.rkt" (BasicUserRoleFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/BasicWeblisketSession.rkt" (BasicWeblisketSession.jnew_1)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_REMOVABLEUSERNAME WeblisketSessionData.jstatic_REMOVABLEPASSWORD WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD WeblisketSessionData.jstatic_INVALIDATESESSION)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/java/bool/BooleanUtil.rkt" (BooleanUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_LOGINFAILED GLOBALS2.jstatic_LOGINSUCCESS GLOBALS2.jstatic_CHANGEPASSWORD GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define FileAuthenticationTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.FileAuthenticationTag")
    (field [f_logUtil JR.null])
    (field [f_attemptsInteger JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_request JR.null])
    (field [f_command JR.null])
    (field [f_userName JR.null])
    (field [f_password JR.null])
    (field [f_newPassword JR.null])
    (field [f_authenticated JR.null])
    (field [f_sessionUserName JR.null])
    (field [f_role JR.null])
    (field [f_timeout JR.null])
    (field [f_roles JR.null])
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
    (define/public (jm_makeSessionValid_2 _storedRole _userName)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_weblisketSession this) jm_setAuthenticated_0)
        (JR.send (JR.get-field f_weblisketSession this) jm_setRole_1 _storedRole)
        (JR.send (JR.get-field f_weblisketSession this) jm_setUserName_1 _userName)
        (JR.send (JR.get-field f_request this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME))
        (JR.send (JR.get-field f_request this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)))))
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_authenticated this (JR.send (JR.get-field f_weblisketSession this) jm_getAuthentication_0))
        (JR.set-field! f_sessionUserName this (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0))
        (JR.set-field! f_role this (JR.send (JR.get-field f_weblisketSession this) jm_getRole_0))
        (JR.set-field! f_attemptsInteger this (JR.send (JR.get-field f_weblisketSession this) jm_getAttempts_0))
        (JR.set-field! f_timeout this (JR.send (JR.get-field f_weblisketSession this) jm_getTimeout_0)))))
    (define/public (jm_nextAttempt_0)
    (let ()
      (let/ec jreturn
        (if (and (not (JR.null? (JR.get-field f_attemptsInteger this))) (> (JR.i32 (JR.toIntegral (JR.get-field f_attemptsInteger this))) 0))
            (begin
            (JR.send (JR.get-field f_weblisketSession this) jm_setAttempts_1 (JR.i32 (+ (JR.i32 (JR.toIntegral (JR.get-field f_attemptsInteger this))) 1))))
            (begin
            (JR.send (JR.get-field f_weblisketSession this) jm_setAttempts_1 1))))))
    (define/public (jm_changePassword_0)
    (let ([_userName JR.null][_password JR.null][_newPassword JR.null][_newReenteredPassword JR.null][_installerInfo JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidateSession()" _e)))
            (jreturn #f)))])
            (set! _userName (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))
            (set! _password (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)))
            (set! _newPassword (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD)))
            (set! _newReenteredPassword (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD)))
            (when (not (eq? (JR.compareTo _newPassword _newReenteredPassword) 0))
                (begin
                (jreturn #f)))
            (set! _installerInfo (InstallerInfo.jnew_0))
            (when (JR.send _installerInfo jm_isValid_2 _userName _password)
                (begin
                (JR.send _installerInfo jm_setPassword_1 _newPassword)
                (JR.send _installerInfo jm_write_0)
                (JR.send (JR.get-field f_weblisketSession this) jm_setUserName_1 _userName)
                (JR.send (JR.get-field f_weblisketSession this) jm_setPassword_1 _newPassword)
                (jreturn #t)))
            (jreturn #f)))))
    (define/public (jm_invalidateSession_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidateSession()" _e)))
            (jreturn (TagSupport.jstatic_SKIP_BODY))))])
            (JR.send (JR.get-field f_weblisketSession this) jm_clear_0)
            (jreturn (JR.i32 (JR.toIntegral (TagSupport.jstatic_EVAL_BODY_INCLUDE))))))))
    (define/public (jm_isSessionOld_0)
    (let ([_timeCreated JR.null][_sessionTimout JR.null][_calendar JR.null][_timeFirst JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isSessionOld()" _e)))
            (jreturn #f)))])
            (if (not (JR.null? (JR.get-field f_role this)))
                (begin
                (set! _timeCreated (JR.send (JR.get-field f_weblisketSession this) jm_getCreationTime_0))
                (set! _sessionTimout (JR.send (JR.get-field f_role this) jm_getSessionTimeout_0))
                (set! _calendar (Calendar.jm_getInstance_0))
                (set! _timeFirst (JR.i64 (- (JR.send _calendar jm_getTimeInMillis_0) _sessionTimout)))
                (when (> _timeFirst _timeCreated)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Session Is Old - Timeout: ")
                        (JR.send _stringBuffer jm_appendlong_1 _sessionTimout)
                        (JR.send _stringBuffer jm_append_1 " Eval: ")
                        (JR.send _stringBuffer jm_appendlong_1 _timeFirst)
                        (JR.send _stringBuffer jm_append_1 " > ")
                        (JR.send _stringBuffer jm_appendlong_1 _timeCreated)
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "isSessionOld()")))
                    (jreturn (JR.valueCall #t 'jm_booleanValue_0)))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role Is Not In Session" this "isSessionOld()")))))
            (jreturn (JR.send this jm_isRarelyUsedSession_0))))))
    (define/public (jm_isRarelyUsedSession_0)
    (let ([_timeCreated JR.null][_lastAccess JR.null][_timePassed JR.null][_calendar JR.null][_timeFirst JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (if (not (JR.null? (JR.get-field f_role this)))
            (begin
            (set! _timeCreated (JR.send (JR.get-field f_weblisketSession this) jm_getCreationTime_0))
            (set! _lastAccess (JR.send (JR.get-field f_weblisketSession this) jm_getLastAccessedTime_0))
            (set! _timePassed (JR.send (JR.get-field f_role this) jm_getSessionInactivityTimeout_0))
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _timeFirst (JR.i64 (- (JR.send _calendar jm_getTimeInMillis_0) _lastAccess)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Session Is Rarely Used - Timeout: ")
                (JR.send _stringBuffer jm_appendlong_1 _lastAccess)
                (JR.send _stringBuffer jm_append_1 " Eval: ")
                (JR.send _stringBuffer jm_appendlong_1 _timeFirst)
                (JR.send _stringBuffer jm_append_1 " > ")
                (JR.send _stringBuffer jm_appendlong_1 _timePassed)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "isRarelyUsedSession()"))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role Is Not In Session" this "isRarelyUsedSession()")))))
        (jreturn #f))))
    (define/public (jm_isRoleValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isRoleValid()" _e)))
            (jreturn #f)))])
            (JR.send this jm_makeSessionValid_2 (JR.get-field f_INSTALLER (BasicUserRoleFactory.jm_getInstance_0)) (JR.get-field f_userName this))
            (jreturn (JR.valueCall #t 'jm_booleanValue_0))))))
    (define/public (jm_validRole_0)
    (let ([_stringBuffer JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set valid role")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "validRole()" _e)))
            (jreturn _error)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Trying New login<p>")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_invalidRole_0)
    (let ([_stringBuffer JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set role invalid")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidRole()" _e)))
            (jreturn _error)))])
            (JR.send (JR.get-field f_weblisketSession this) jm_setAuthenticated_1 #f)
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Sorry your username and password is invalid on this page.")
            (JR.send _stringBuffer jm_append_1 "Trying New login<p>")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_isAuthenticationSessionValid_0)
    (let ([_size JR.null][_mustBeOfRole JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isAuthenticationSessionValid()" _e)))
            (jreturn #f)))])
            (when (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 (JR.get-field f_authenticated this))
                (begin
                (set! _size (JR.send (JR.get-field f_roles this) jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _mustBeOfRole (JR.send (JR.get-field f_roles this) jm_get_1 _index))
                    (when (and (not (JR.null? (JR.get-field f_sessionUserName this))) (JR.send (JR.get-field f_role this) jm_equals_1 _mustBeOfRole))
                        (begin
                        (jreturn (JR.valueCall #t 'jm_booleanValue_0)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (jreturn (JR.valueCall #f 'jm_booleanValue_0))))
            (jreturn (JR.valueCall #f 'jm_booleanValue_0))))))
    (define/public (jm_processIfNewLogin_0)
    (let ([_login JR.null][_installerInfo JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processIfNewLogin()" _e)))
            (jreturn #f)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Starting for User: " (JR.get-field f_userName this)) " Attempt: ") (JR.str (JR.send (JR.get-field f_weblisketSession this) jm_getAttempts_0))) this "processIfNewLogin()")))
            (when (and (and (and (not (JR.null? (JR.get-field f_userName this))) (not (eq? (JR.compareTo (JR.get-field f_userName this) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0))) (not (JR.null? (JR.get-field f_password this)))) (not (eq? (JR.compareTo (JR.get-field f_password this) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0)))
                (begin
                (set! _login JR.null)
                (set! _installerInfo (InstallerInfo.jnew_0))
                (if (JR.send _installerInfo jm_isValid_2 (JR.get-field f_userName this) (JR.get-field f_password this))
                    (begin
                    (set! _login (GLOBALS2.jstatic_LOGINSUCCESS)))
                    (begin
                    (set! _login (GLOBALS2.jstatic_LOGINFAILED))))
                (when (eq? (JR.compareTo _login (GLOBALS2.jstatic_LOGINSUCCESS)) 0)
                    (begin
                    (JR.send (JR.get-field f_weblisketSession this) jm_setAttempts_1 0)
                    (jreturn (JR.valueCall #t 'jm_booleanValue_0))))
                (JR.send this jm_nextAttempt_0)
                (jreturn (JR.valueCall #f 'jm_booleanValue_0))))
            (JR.send this jm_nextAttempt_0)
            (jreturn (JR.valueCall #f 'jm_booleanValue_0))))))
    (define/public (jm_processInvalidation_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isSetToInvalidate()" _e)))
            (jreturn #f)))])
            (when (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 (JR.get-field f_timeout this))
                (begin
                (JR.send this jm_invalidateSession_0)
                (jreturn (JR.valueCall #t 'jm_booleanValue_0))))
            (begin
                (JR.send (JR.get-field f_weblisketSession this) jm_setTimeout_1 (JR.get-field f_TRUE_STRING (BooleanFactory.jm_getInstance_0)))
                (jreturn (JR.valueCall #f 'jm_booleanValue_0)))))))
    (define/public (jm_doStartTag_0)
    (let ([_stringUtil JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))])
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (JR.set-field! f_request this (JR.send (JR.get-field f_pageContext this) jm_getRequest_0))
            (JR.set-field! f_weblisketSession this (BasicWeblisketSession.jnew_1 (JR.get-field f_pageContext this)))
            (JR.send this jm_getFormData_0)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Started" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (when (not (JR.null? (JR.get-field f_command this)))
                (begin
                (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_CHANGEPASSWORD)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Change Password" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                    (if (not (JR.send this jm_changePassword_0))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Password Change Attempt Failed.<p>")
                        (jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Password Changed Successfully.<p>")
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
                        (when (and (and (and (not (JR.null? (JR.get-field f_userName this))) (not (eq? (JR.compareTo (JR.get-field f_userName this) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0))) (not (JR.null? (JR.get-field f_password this)))) (not (eq? (JR.compareTo (JR.get-field f_password this) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 "Sorry your username and/or password is invalid.<p>")))))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Major authentication error - userName: ")
                        (JR.send _stringBuffer jm_append_1 (JR.get-field f_userName this))
                        (JR.send _stringBuffer jm_append_1 " Password: ")
                        (JR.send _stringBuffer jm_append_1 (JR.get-field f_password this))
                        (JR.send _stringBuffer jm_append_1 " Command: ")
                        (JR.send _stringBuffer jm_append_1 (JR.get-field f_command this))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                        (begin
                        (jreturn (TagSupport.jstatic_SKIP_BODY)))
                        (begin
                        (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))))))))
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))))))
(define (FileAuthenticationTag.jclassValue) FileAuthenticationTag%)
(JR.registerType "FileAuthenticationTag" FileAuthenticationTag%)

(JR.registerClass! FileAuthenticationTag% CustomTagSupport% #f)

(define (FileAuthenticationTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (FileAuthenticationTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new FileAuthenticationTag% [jclass "FileAuthenticationTag"]))
  (FileAuthenticationTag.jinit_0 this)
  this)



