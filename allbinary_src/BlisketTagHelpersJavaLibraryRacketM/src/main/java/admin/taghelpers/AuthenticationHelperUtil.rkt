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
  "../../allbinary_java.rkt")
(lazy-require ["../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/file/upload/HttpFilePermissions.rkt" (HttpFilePermissions.jnew_1)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/HttpRequestUtil.rkt" (HttpRequestUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define AuthenticationHelperUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AuthenticationHelperUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_isAuthorized_2 _authenticationHelper _filePath)
    (let ([_endIndex JR.null][_fullPath JR.null][_downloadFilePermissions JR.null][_userRoles JR.null][_userRole JR.null][_basicUserRole JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) _filePath) this "isAuthorized()")))
        (set! _endIndex (JR.send (HttpRequestUtil.jm_getInstance_0) jm_getLastSeparatorIndex_1 _filePath))
        (set! _fullPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.substring _filePath 0 _endIndex)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _downloadFilePermissions (HttpFilePermissions.jnew_1 _fullPath))
        (set! _userRoles (JR.send _downloadFilePermissions jm_getUserRoles_0))
        (set! _userRole (JR.send _authenticationHelper jm_getRole_0))
        (set! _basicUserRole (JR.send _userRole jm_getBasicUserRole_0))
        (if (JR.send _userRoles jm_contains_1 _basicUserRole)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Authorized" this "isAuthorized()")))
            (jreturn #t))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Not Authorized: " (JR.send _basicUserRole jm_toString_0)) this "isAuthorized()")))
            (jreturn #f))))))))
(define (AuthenticationHelperUtil.jclassValue) AuthenticationHelperUtil%)
(JR.registerType "AuthenticationHelperUtil" AuthenticationHelperUtil%)

(define AuthenticationHelperUtil.jcell_instance 'jnone)
(define (AuthenticationHelperUtil.jstatic_instance)
  (when (eq? AuthenticationHelperUtil.jcell_instance 'jnone) (set! AuthenticationHelperUtil.jcell_instance (AuthenticationHelperUtil.jnew_0)))
  AuthenticationHelperUtil.jcell_instance)
(define (AuthenticationHelperUtil.jsetstatic_instance value) (set! AuthenticationHelperUtil.jcell_instance value))

(define (AuthenticationHelperUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (AuthenticationHelperUtil.jnew_0)
  (define this (new AuthenticationHelperUtil% [jclass "AuthenticationHelperUtil"]))
  (AuthenticationHelperUtil.jinit_0 this)
  this)

(define (AuthenticationHelperUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AuthenticationHelperUtil.jstatic_instance)))))



