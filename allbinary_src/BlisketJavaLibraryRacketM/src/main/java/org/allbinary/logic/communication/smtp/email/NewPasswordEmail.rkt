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
;; package org.allbinary.logic.communication.smtp.email

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.rkt" (UserEmailEventNameData.jstatic_NEWPASSWORD)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.rkt" (AdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/event/handler/factory/UserEmailEventHandlerSingletons.rkt" (UserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/info/AdminEmailInfo.rkt" (AdminEmailInfo.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/info/EmailInfo.rkt" (EmailInfo.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define NewPasswordEmail%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.email.NewPasswordEmail")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_userInterface JR.null])
    (field [f_newPassword JR.null])
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_notifyStoreAdmin_0)
        (JR.send this jm_notifyUser_0))))
    (define/public (jm_notifyStoreAdmin_0)
    (let ([_emailSubject JR.null][_emailBody JR.null][_basicEmailInfo JR.null][_emailInfo JR.null][_adminUserEmailEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "emailAdmin" _e)))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "notifyStoreAdmin" this "notifyStoreAdmin")))
            (set! _emailSubject (JR.concat "New Password For User: " (JR.send (JR.get-field f_userInterface this) jm_getUserName_0)))
            (set! _emailBody (JR.concat "New Password: " (JR.get-field f_newPassword this)))
            (set! _basicEmailInfo (AdminEmailInfo.jnew_2 _emailSubject _emailBody))
            (set! _emailInfo (EmailInfo.jnew_1 _basicEmailInfo))
            (set! _adminUserEmailEventHandler (JR.send (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_NEWPASSWORD)))
            (JR.send _adminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_NEWPASSWORD) _emailInfo)))))
    (define/public (jm_notifyUser_0)
    (let ([_subject JR.null][_body JR.null][_basicEmailInfo JR.null][_emailInfo JR.null][_userEmailEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "notifyUser" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Email User" this "notifyUser()")))
            (set! _subject "New Password")
            (set! _body (JR.concat "New Password: " (JR.get-field f_newPassword this)))
            (set! _basicEmailInfo (AdminEmailInfo.jnew_2 _subject _body))
            (set! _emailInfo (EmailInfo.jnew_1 _basicEmailInfo))
            (set! _userEmailEventHandler (JR.send (UserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_NEWPASSWORD) (JR.get-field f_userInterface this)))
            (JR.send _userEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_NEWPASSWORD) _emailInfo)))))))
(define (NewPasswordEmail.jclassValue) NewPasswordEmail%)
(JR.registerType "NewPasswordEmail" NewPasswordEmail%)

(define (NewPasswordEmail.jinit_3 this _abeClientInformation _userInterface _newPassword)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_userInterface this _userInterface)
        (JR.set-field! f_newPassword this _newPassword))))
(define (NewPasswordEmail.jnew_3 _abeClientInformation _userInterface _newPassword)
  (define this (new NewPasswordEmail% [jclass "NewPasswordEmail"]))
  (NewPasswordEmail.jinit_3 this _abeClientInformation _userInterface _newPassword)
  this)



