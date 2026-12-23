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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/Calendar.rkt"
  "../../java/util/HashMap.rkt"
  "../../java/lang/Integer.rkt"
  "../../java/lang/Boolean.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/user/role/UserRoleFactory.rkt" (UserRoleFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_LOGINSUCCESS)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/java/bool/BooleanUtil.rkt" (BooleanUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define AuthenticationHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AuthenticationHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_authenticated JR.null])
    (field [f_sessionUserName JR.null])
    (field [f_role JR.null])
    (field [f_timeout JR.null])
    (field [f_attemptsInteger JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_authenticated this (JR.send (JR.get-field f_weblisketSession this) jm_getAuthentication_0))
        (JR.set-field! f_sessionUserName this (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0))
        (JR.set-field! f_role this (JR.send (JR.get-field f_weblisketSession this) jm_getRole_0))
        (JR.set-field! f_attemptsInteger this (JR.send (JR.get-field f_weblisketSession this) jm_getAttempts_0))
        (JR.set-field! f_timeout this (JR.send (JR.get-field f_weblisketSession this) jm_getTimeout_0)))))
    (define/public (jm_invalidateSession_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidateSession()" _e)))
            (jreturn JR.null)))])
            (JR.send (JR.get-field f_weblisketSession this) jm_clear_0)
            (jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))))
    (define/public (jm_isSessionOld_0)
    (let ([_timeCreated JR.null][_sessionTimout JR.null][_calendar JR.null][_timeFirst JR.null][_stringBuffer JR.null])
      (let/ec jreturn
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
                (jreturn #t))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role Is Not In Session" this "isSessionOld()")))))
        (jreturn (JR.send this jm_isRarelyUsedSession_0)))))
    (define/public (jm_isRarelyUsedSession_0)
    (let ([_timeCreated JR.null][_lastAccess JR.null][_inactivityAllowed JR.null][_calendar JR.null][_timeFirst JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (if (not (JR.null? (JR.get-field f_role this)))
            (begin
            (set! _timeCreated (JR.send (JR.get-field f_weblisketSession this) jm_getCreationTime_0))
            (set! _lastAccess (JR.send (JR.get-field f_weblisketSession this) jm_getLastAccessedTime_0))
            (set! _inactivityAllowed (JR.send (JR.get-field f_role this) jm_getSessionInactivityTimeout_0))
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
                (JR.send _stringBuffer jm_appendlong_1 _inactivityAllowed)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "isRarelyUsedSession()"))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role Is Not In Session" this "isRarelyUsedSession()")))))
        (jreturn #f))))
    (define/public (jm_validRole_0)
    (let ([_stringBuffer JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set valid role")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "validRole()" _e)))
            (jreturn _error)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Trying New login<p/>")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_invalidRole_0)
    (let ([_stringBuffer JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set role invalid")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "invalidRole()" _e)))
            (jreturn _error)))])
            (JR.send (JR.get-field f_weblisketSession this) jm_setAuthenticated_1 #f)
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Sorry your username and password is invalid on this page. ")
            (JR.send _stringBuffer jm_append_1 "Trying New login<p/>")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_isAuthenticated_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 (JR.get-field f_authenticated this))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isAuthenticationSessionValid_1 _roles)
    (let ([_basicUserRole JR.null][_basicUserRoleArray JR.null][_size JR.null][_mustBeOfRole JR.null][_userEntityInterface JR.null][_userInterface JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isAuthenticatedSessionValid()" _e)))
            (jreturn #f)))])
            (if (not (JR.null? (JR.get-field f_role this)))
                (begin
                (when (JR.send this jm_isAuthenticated_0)
                    (begin
                    (when (not (JR.null? (JR.get-field f_sessionUserName this)))
                        (begin
                        (set! _basicUserRole (JR.send (JR.get-field f_role this) jm_getBasicUserRole_0))
                        (set! _basicUserRoleArray (JR.send _roles jm_toArray_0))
                        (set! _size (JR.length _basicUserRoleArray))
                        (begin
                            (set! _index 0)
                            (let/ec jbreak (let jloop () (when (< _index _size)
                                (let/ec jcontinue
                            (set! _mustBeOfRole (vector-ref _basicUserRoleArray _index))
                            (when (JR.send _basicUserRole jm_equals_1 _mustBeOfRole)
                                (begin
                                (when (JR.send _basicUserRole jm_equals_1 (JR.get-field f_CUSTOMER (UserRoleFactory.jm_getInstance_0)))
                                    (begin
                                    (set! _userEntityInterface (UserEntityFactory.jm_getInstance_0))
                                    (set! _userInterface (JR.send _userEntityInterface jm_getUser_1 (JR.get-field f_sessionUserName this)))
                                    (when (not (JR.valueCall (JR.send _userInterface jm_isSessionValid_0) 'jm_booleanValue_0))
                                        (begin
                                        (jreturn #f)))))
                                (jreturn #t))))
                                (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
                    (jreturn #f))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Role Is Not In Session" this "isAuthenticationSessionValid()")))))
            (jreturn #f)))))
    (define/public (jm_nextAttempt_0)
    (let ()
      (let/ec jreturn
        (if (and (not (JR.null? (JR.get-field f_attemptsInteger this))) (> (JR.i32 (JR.toIntegral (JR.get-field f_attemptsInteger this))) 0))
            (begin
            (JR.send (JR.get-field f_weblisketSession this) jm_setAttempts_1 (JR.i32 (+ (JR.i32 (JR.toIntegral (JR.get-field f_attemptsInteger this))) 1))))
            (begin
            (JR.send (JR.get-field f_weblisketSession this) jm_setAttempts_1 1))))))
    (define/public (jm_processIfNewLogin_2 _userName _password)
    (let ([_login JR.null][_userEntityInterface JR.null][_userInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processIfNewLogin()" _e)))
            (jreturn #f)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Starting: " _userName) this "processIfNewLogin()")))
            (when (and (and (and (not (JR.null? _userName)) (not (eq? (JR.compareTo _userName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0))) (not (JR.null? _password))) (not (eq? (JR.compareTo _password (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0)))
                (begin
                (set! _login JR.null)
                (set! _userEntityInterface (UserEntityFactory.jm_getInstance_0))
                (set! _login (JR.send _userEntityInterface jm_login_2 _userName _password))
                (when (eq? (JR.compareTo _login (GLOBALS2.jstatic_LOGINSUCCESS)) 0)
                    (begin
                    (set! _userInterface (JR.send _userEntityInterface jm_getUser_1 _userName))
                    (when (JR.valueCall (JR.send _userInterface jm_isSessionValid_0) 'jm_booleanValue_0)
                        (begin
                        (JR.send (JR.get-field f_weblisketSession this) jm_setAttempts_1 0)
                        (jreturn #t)))))
                (JR.send this jm_nextAttempt_0)
                (jreturn #f)))
            (JR.send this jm_nextAttempt_0)
            (jreturn #f)))))
    (define/public (jm_processInvalidation_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATIONERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processInvalidation()" _e)))
            (jreturn #f)))])
            (when (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 (JR.get-field f_timeout this))
                (begin
                (JR.send this jm_invalidateSession_0)
                (jreturn #t)))
            (begin
                (JR.send (JR.get-field f_weblisketSession this) jm_setTimeout_1 (JR.get-field f_TRUE_STRING (BooleanFactory.jm_getInstance_0)))
                (jreturn #f))))))
    (define/public (jm_outputSessionInfo_0)
    (let ([_calendar JR.null][_timeCreated JR.null][_stringBuffer JR.null][_lastAccess JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn "Error")))])
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _timeCreated (JR.send (JR.get-field f_weblisketSession this) jm_getCreationTime_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _lastAccess (JR.send (JR.get-field f_weblisketSession this) jm_getLastAccessedTime_0))
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Time Since Last Access: " (JR.str (JR.i64 (- (JR.send _calendar jm_getTimeInMillis_0) _lastAccess)))) "<br/>\n"))
            (if (not (JR.null? (JR.get-field f_role this)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Auth: ")
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_authenticated this))
                (JR.send _stringBuffer jm_append_1 " UserName: ")
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_sessionUserName this))
                (JR.send _stringBuffer jm_append_1 " Role: ")
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_role this) jm_toString_0))
                (JR.send _stringBuffer jm_append_1 "<br/>\n")
                (JR.send _stringBuffer jm_append_1 "Time Left: ")
                (JR.send _stringBuffer jm_appendlong_1 (JR.i64 (- (JR.send (JR.get-field f_role this) jm_getSessionTimeout_0) (JR.i64 (- (JR.send _calendar jm_getTimeInMillis_0) _timeCreated)))))
                (JR.send _stringBuffer jm_append_1 "<br/>\n")
                (JR.send _stringBuffer jm_append_1 "Inactivity Time Allowed: ")
                (JR.send _stringBuffer jm_appendlong_1 (JR.send (JR.get-field f_role this) jm_getSessionTimeout_0))
                (JR.send _stringBuffer jm_append_1 "<br/>\n")
                (JR.send _stringBuffer jm_append_1 "Inactivity Time Allowed: ")
                (JR.send _stringBuffer jm_appendlong_1 (JR.send (JR.get-field f_role this) jm_getSessionInactivityTimeout_0))
                (JR.send _stringBuffer jm_append_1 "<br/>\n"))
                (begin
                (JR.send _stringBuffer jm_append_1 "Role Is Not Set<br/>\n")))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_getRole_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_role this)))))))
(define (AuthenticationHelper.jclassValue) AuthenticationHelper%)
(JR.registerType "AuthenticationHelper" AuthenticationHelper%)

(JR.registerClass! AuthenticationHelper% TagHelper% #f)

(define (AuthenticationHelper.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "PageContext"))
         ((lambda (_hashMap _pageContext)
  (AuthenticationHelper.jinit_2 this _hashMap (JR.send _pageContext jm_getRequest_0))
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]
        [else
         ((lambda (_hashMap _httpServletRequest)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _httpServletRequest))
        (JR.send this jm_getFormData_0)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_AUTHENTICATION (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_outputSessionInfo_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))) jp1 jp2)]))

(define (AuthenticationHelper.jnew_2 jp1 jp2)
  (JR.clinitChain TagHelper%)
  (define this (new AuthenticationHelper% [jclass "AuthenticationHelper"]))
  (AuthenticationHelper.jinit_2 this jp1 jp2)
  this)



