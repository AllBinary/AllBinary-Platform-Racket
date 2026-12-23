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
  "../../java/util/HashMap.rkt"
  "../../java/lang/Boolean.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_MAINEMAIL)])
(lazy-require ["../../org/allbinary/business/user/password/Password.rkt" (Password.jnew_1)])
(lazy-require ["../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_LOGINSUCCESS)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD WeblisketSessionData.jstatic_REMOVABLEUSERNAME WeblisketSessionData.jstatic_REMOVABLEPASSWORD)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/email/NewPasswordEmail.rkt" (NewPasswordEmail.jnew_3)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define AuthenticationRequestHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AuthenticationRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_request JR.null])
    (define/public (jm_generateNewPassword_0)
    (let ([_startIndex JR.null])
      (let/ec jreturn
        (if (and (not (JR.null? (JR.get-field f_weblisketSession this))) (not (JR.null? (JR.send (JR.get-field f_weblisketSession this) jm_getId_0))))
            (begin
            (set! _startIndex (JR.valueCall (JR.send (JR.get-field f_weblisketSession this) jm_getId_0) 'jm_length_0))
            (if (>= _startIndex 8)
                (begin
                (jreturn (JR.send (JR.send (JR.get-field f_weblisketSession this) jm_getId_0) jm_substring_1 (JR.i32 (- _startIndex 8)))))
                (begin
                (raise (JR.newException "Exception" "Error Generating New Password")))))
            (begin
            (raise (JR.newException "Exception" "No Session Available For Generating New Password")))))))
    (define/public (jm_newPassword_0)
    (let ([_userName JR.null][_email JR.null][_userEntityInterface JR.null][_userInterface JR.null][_newPassword JR.null][_newPasswordHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "newPassword()" _e)))
            (jreturn #f)))])
            (set! _userName (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))
            (set! _email (JR.send (JR.get-field f_request this) jm_getParameter_1 (UserData.jstatic_MAINEMAIL)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Generating New Password For: " _userName) this "newPassword()")))
            (set! _userEntityInterface (UserEntityFactory.jm_getInstance_0))
            (set! _userInterface (JR.send _userEntityInterface jm_getUser_1 _userName))
            (when (not (eq? (JR.send (JR.send _userInterface jm_getMainEmail_0) jm_compareTo_1 _email) 0))
                (begin
                (when (and (not (JR.null? (JR.send _userInterface jm_getSecondaryEmail_0))) (not (eq? (JR.send (JR.send _userInterface jm_getSecondaryEmail_0) jm_compareTo_1 _email) 0)))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Requested Email Is Not In User Profile" this "newPassword()")))
                    (jreturn #f)))))
            (set! _newPassword (JR.send this jm_generateNewPassword_0))
            (JR.send _userInterface jm_setPassword_1 _newPassword)
            (set! _newPasswordHashMap (JR.send _userInterface jm_toPasswordHashMap_0))
            (JR.send (UserEntityFactory.jm_getInstance_0) jm_update_2 _userName _newPasswordHashMap)
            (JR.send (NewPasswordEmail.jnew_3 (JR.get-field f_abeClientInformation this) _userInterface _newPassword) jm_process_0)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Generated New Password For: " _userName) this "newPassword()")))
            (jreturn #t)))))
    (define/public (jm_changePassword_0)
    (let ([_userName JR.null][_passwordString JR.null][_newPassword JR.null][_newReenteredPassword JR.null][_password JR.null][_sessionPassword JR.null][_userEntityInterface JR.null][_userInterface JR.null][_login JR.null][_newPasswordHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Authentication Failed" this "changePassword()" _e)))
            (jreturn #f)))])
            (set! _userName (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))
            (set! _passwordString (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)))
            (set! _newPassword (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD)))
            (set! _newReenteredPassword (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Changing Password For User: " _userName) this "changePassword()")))
            (set! _password (Password.jnew_1 _newPassword))
            (when (not (JR.valueCall (JR.send _password jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New Password Is Not Valid" this "changePassword()")))
                (jreturn #f)))
            (when (not (eq? (JR.compareTo _newPassword _newReenteredPassword) 0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New Password Fields Do Not Match" this "changePassword()")))
                (jreturn #f)))
            (set! _sessionPassword (JR.send (JR.get-field f_weblisketSession this) jm_getPassword_0))
            (set! _userEntityInterface (UserEntityFactory.jm_getInstance_0))
            (set! _userInterface (JR.send _userEntityInterface jm_getUser_1 _userName))
            (set! _login (JR.send _userEntityInterface jm_login_2 _userName _passwordString))
            (when (eq? (JR.compareTo _login (GLOBALS2.jstatic_LOGINSUCCESS)) 0)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Authentication Successful" this "changePassword()")))
                (set! _newPasswordHashMap (JR.send _password jm_toHashMap_1 JR.null))
                (JR.send (UserEntityFactory.jm_getInstance_0) jm_update_2 _userName _newPasswordHashMap)
                (JR.send (NewPasswordEmail.jnew_3 (JR.get-field f_abeClientInformation this) _userInterface _newPassword) jm_process_0)
                (jreturn #t)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Authentication Failed" this "changePassword()")))
            (jreturn #f)))))
    (define/public (jm_isRoleValid_3 _userName _password _roles)
    (let ([_userEntityInterface JR.null][_userInterface JR.null][_basicUserRoleArray JR.null][_size JR.null][_nextRole JR.null][_index JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isRoleValid()" _e)))
            (jreturn #f)))])
            (set! _userEntityInterface (UserEntityFactory.jm_getInstance_0))
            (set! _userInterface (JR.send _userEntityInterface jm_getUser_1 _userName))
            (when (JR.null? (JR.send _userInterface jm_getRole_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Role is null: " (JR.str (JR.send _userInterface jm_getRole_0))) " Valid Roles: ") (JR.send _roles jm_toString_0)) this "isRoleValid()")))
                (jreturn #f)))
            (set! _basicUserRoleArray (JR.send _roles jm_toArray_0))
            (set! _size (JR.length _basicUserRoleArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _nextRole (vector-ref _basicUserRoleArray _index))
                (when (JR.equals (JR.send (JR.send _userInterface jm_getRole_0) jm_getBasicUserRole_0) _nextRole)
                    (begin
                    (JR.send _userInterface jm_validateSession_1 (JR.get-field f_weblisketSession this))
                    (JR.send (JR.get-field f_request this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME))
                    (JR.send (JR.get-field f_request this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_REMOVABLEPASSWORD))
                    (jreturn #t))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Role is not valid: ")
                (JR.send _stringBuffer jm_append_1 (JR.toString (JR.send _userInterface jm_getRole_0)))
                (JR.send _stringBuffer jm_append_1 " Valid Roles: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _roles jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "isRoleValid()")))
            (jreturn #f)))))))
(define (AuthenticationRequestHelper.jclassValue) AuthenticationRequestHelper%)
(JR.registerType "AuthenticationRequestHelper" AuthenticationRequestHelper%)

(JR.registerClass! AuthenticationRequestHelper% TagHelper% #f)

(define (AuthenticationRequestHelper.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "PageContext"))
         ((lambda (_hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))))) jp1 jp2)]
        [else
         ((lambda (_hashMap _httpServletRequest)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _httpServletRequest))
        (JR.set-field! f_request this _httpServletRequest)))) jp1 jp2)]))

(define (AuthenticationRequestHelper.jnew_2 jp1 jp2)
  (JR.clinitChain TagHelper%)
  (define this (new AuthenticationRequestHelper% [jclass "AuthenticationRequestHelper"]))
  (AuthenticationRequestHelper.jinit_2 this jp1 jp2)
  this)



