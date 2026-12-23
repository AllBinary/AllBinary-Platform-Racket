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
;; package org.allbinary.business.installer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Map.rkt"
  "../../../../java/util/Set.rkt")
(lazy-require ["../../../../org/allbinary/business/init/db/HistoryDbInitInfo.rkt" (HistoryDbInitInfo.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/init/db/InventoryDbInitInfo.rkt" (InventoryDbInitInfo.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/init/db/LogDbInitInfo.rkt" (LogDbInitInfo.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/init/db/StaticPagesDbInitInfo.rkt" (StaticPagesDbInitInfo.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InitializerData.rkt" (InitializerData.jm_getInstance_0)])
(provide (all-defined-out))

(define Initializer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.Initializer")
    (field [f_logUtil JR.null])
    (field [f_userJdbcDriver JR.null])
    (field [f_userName JR.null])
    (field [f_userUserName JR.null])
    (field [f_userPassword JR.null])
    (field [f_userSchema JR.null])
    (field [f_userServer JR.null])
    (field [f_userPort JR.null])
    (field [f_historyJdbcDriver JR.null])
    (field [f_historyName JR.null])
    (field [f_historyUserName JR.null])
    (field [f_historyPassword JR.null])
    (field [f_historySchema JR.null])
    (field [f_historyServer JR.null])
    (field [f_historyPort JR.null])
    (field [f_logJdbcDriver JR.null])
    (field [f_logName JR.null])
    (field [f_logUserName JR.null])
    (field [f_logPassword JR.null])
    (field [f_logSchema JR.null])
    (field [f_logServer JR.null])
    (field [f_logPort JR.null])
    (field [f_inventoryJdbcDriver JR.null])
    (field [f_inventoryName JR.null])
    (field [f_inventoryUserName JR.null])
    (field [f_inventoryPassword JR.null])
    (field [f_inventorySchema JR.null])
    (field [f_inventoryServer JR.null])
    (field [f_inventoryPort JR.null])
    (field [f_staticPagesJdbcDriver JR.null])
    (field [f_staticPagesName JR.null])
    (field [f_staticPagesUserName JR.null])
    (field [f_staticPagesPassword JR.null])
    (field [f_staticPagesSchema JR.null])
    (field [f_staticPagesServer JR.null])
    (field [f_staticPagesPort JR.null])
    (define/public (jm_getFormData_1 _hashMap)
    (let ([_initializerData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to get form data" this "getFormData()" _e)))])
            (set! _initializerData (InitializerData.jm_getInstance_0))
            (JR.set-field! f_userJdbcDriver this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERJDBCDRIVER _initializerData)))
            (JR.set-field! f_userName this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERNAME _initializerData)))
            (JR.set-field! f_userUserName this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERUSERNAME _initializerData)))
            (JR.set-field! f_userPassword this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERPASSWORD _initializerData)))
            (JR.set-field! f_userSchema this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERSCHEMA _initializerData)))
            (JR.set-field! f_userServer this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERSERVER _initializerData)))
            (JR.set-field! f_userPort this (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMERPORT _initializerData)))
            (JR.set-field! f_historyJdbcDriver this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYJDBCDRIVER _initializerData)))
            (JR.set-field! f_historyName this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYNAME _initializerData)))
            (JR.set-field! f_historyUserName this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYUSERNAME _initializerData)))
            (JR.set-field! f_historyPassword this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYPASSWORD _initializerData)))
            (JR.set-field! f_historySchema this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYSCHEMA _initializerData)))
            (JR.set-field! f_historyServer this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYSERVER _initializerData)))
            (JR.set-field! f_historyPort this (JR.send _hashMap jm_get_1 (JR.get-field f_HISTORYPORT _initializerData)))
            (JR.set-field! f_logJdbcDriver this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGJDBCDRIVER _initializerData)))
            (JR.set-field! f_logName this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGNAME _initializerData)))
            (JR.set-field! f_logUserName this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGUSERNAME _initializerData)))
            (JR.set-field! f_logPassword this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGPASSWORD _initializerData)))
            (JR.set-field! f_logSchema this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGSCHEMA _initializerData)))
            (JR.set-field! f_logServer this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGSERVER _initializerData)))
            (JR.set-field! f_logPort this (JR.send _hashMap jm_get_1 (JR.get-field f_LOGPORT _initializerData)))
            (JR.set-field! f_inventoryJdbcDriver this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYJDBCDRIVER _initializerData)))
            (JR.set-field! f_inventoryName this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYNAME _initializerData)))
            (JR.set-field! f_inventoryUserName this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYUSERNAME _initializerData)))
            (JR.set-field! f_inventoryPassword this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYPASSWORD _initializerData)))
            (JR.set-field! f_inventorySchema this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYSCHEMA _initializerData)))
            (JR.set-field! f_inventoryServer this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYSERVER _initializerData)))
            (JR.set-field! f_inventoryPort this (JR.send _hashMap jm_get_1 (JR.get-field f_INVENTORYPORT _initializerData)))
            (JR.set-field! f_staticPagesJdbcDriver this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESJDBCDRIVER _initializerData)))
            (JR.set-field! f_staticPagesName this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESNAME _initializerData)))
            (JR.set-field! f_staticPagesUserName this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESUSERNAME _initializerData)))
            (JR.set-field! f_staticPagesPassword this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESPASSWORD _initializerData)))
            (JR.set-field! f_staticPagesSchema this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESSCHEMA _initializerData)))
            (JR.set-field! f_staticPagesServer this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESSERVER _initializerData)))
            (JR.set-field! f_staticPagesPort this (JR.send _hashMap jm_get_1 (JR.get-field f_STATICPAGESPORT _initializerData)))))))
    (define/public (jm_isJdbcDriverValid_1 _jdbcDriverClassPathString)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_IS_VALID _commonStrings) _e)))
            (jreturn #f)))])
            (JR.classCall (Class.jm_forName_1 _jdbcDriverClassPathString) 'jm_newInstance_0)
            (jreturn #t)))))
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null][_stringValidationUtil JR.null])
      (let/ec jreturn
        (set! _isValid #t)
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_userJdbcDriver this)))
            (begin
            (set! _isValid #f)))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_userName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_userUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_userPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_historyJdbcDriver this)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_historyName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_historyUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_historyPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_logJdbcDriver this)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_logName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_logUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_logPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_inventoryJdbcDriver this)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_inventoryName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_inventoryUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_inventoryPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_staticPagesJdbcDriver this)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_staticPagesName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_staticPagesUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_staticPagesPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (jreturn _isValid))))
    (define/public (jm_getJdbcDriverValidationInfo_1 _jdbcDriver)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "The JDBC driver (")
        (JR.send _stringBuffer jm_append_1 _jdbcDriver)
        (JR.send _stringBuffer jm_append_1 ") you have provided is not valid.<br/>")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getJdbcDriverSolutionInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        (JR.send _stringBuffer jm_append_1 "1. A JDBC driver you specified is not in your classpath.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        (JR.send _stringBuffer jm_append_1 "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        (JR.send _stringBuffer jm_append_1 "2. The JDBC driver you specified does not exit.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution: Get a JDBC driver. <br/>")
        (JR.send _stringBuffer jm_append_1 "3. The JDBC driver you specified is not valid.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution: Use a valid JDBC driver.<p/>")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getInvalidInfo_0)
    (let ([_isJdbcDriversValid JR.null][_stringBuffer JR.null][_stringValidationUtil JR.null])
      (let/ec jreturn
        (set! _isJdbcDriversValid #t)
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_userJdbcDriver this)))
            (begin
            (set! _isJdbcDriversValid #f)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverValidationInfo_1 (JR.get-field f_userJdbcDriver this)))))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_userName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "User db name should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_userUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "User db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_userPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "User DB password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_historyJdbcDriver this)))
            (begin
            (set! _isJdbcDriversValid #f)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverValidationInfo_1 (JR.get-field f_historyJdbcDriver this)))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_historyName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "History db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_historyUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "History db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_historyPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "History db password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_logJdbcDriver this)))
            (begin
            (set! _isJdbcDriversValid #f)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverValidationInfo_1 (JR.get-field f_logJdbcDriver this)))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_logName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Log db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_logUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Log db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_logPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Log db password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_inventoryJdbcDriver this)))
            (begin
            (set! _isJdbcDriversValid #f)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverValidationInfo_1 (JR.get-field f_inventoryJdbcDriver this)))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_inventoryName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Inventory db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_inventoryUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Inventory db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_inventoryPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Inventory DB password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_staticPagesJdbcDriver this)))
            (begin
            (set! _isJdbcDriversValid #f)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverValidationInfo_1 (JR.get-field f_staticPagesJdbcDriver this)))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_staticPagesName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Static Pages db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_staticPagesUserName this) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Static Pages db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_staticPagesPassword this) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Static Pages DB password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (when (not _isJdbcDriversValid)
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverSolutionInfo_0))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_set_0)
    (let ([_userDbInitInfo JR.null][_historyDbInitInfo JR.null][_logDbInitInfo JR.null][_staticPagesDbInitInfo JR.null][_inventoryDbInitInfo JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Creating DB connection files" this "set()")
        (set! _userDbInitInfo (UserDbInitInfo.jnew_1 #f))
        (JR.send _userDbInitInfo jm_setJdbcDriver_1 (JR.get-field f_userJdbcDriver this))
        (JR.send _userDbInitInfo jm_setName_1 (JR.get-field f_userName this))
        (JR.send _userDbInitInfo jm_setUserName_1 (JR.get-field f_userUserName this))
        (JR.send _userDbInitInfo jm_setPassword_1 (JR.get-field f_userPassword this))
        (JR.send _userDbInitInfo jm_setSchema_1 (JR.get-field f_userSchema this))
        (JR.send _userDbInitInfo jm_setServer_1 (JR.get-field f_userServer this))
        (JR.send _userDbInitInfo jm_setPort_1 (JR.get-field f_userPort this))
        (JR.send _userDbInitInfo jm_setHasRead_1 #t)
        (JR.send _userDbInitInfo jm_write_0)
        (set! _historyDbInitInfo (HistoryDbInitInfo.jnew_1 #f))
        (JR.send _historyDbInitInfo jm_setJdbcDriver_1 (JR.get-field f_historyJdbcDriver this))
        (JR.send _historyDbInitInfo jm_setName_1 (JR.get-field f_historyName this))
        (JR.send _historyDbInitInfo jm_setUserName_1 (JR.get-field f_historyUserName this))
        (JR.send _historyDbInitInfo jm_setPassword_1 (JR.get-field f_historyPassword this))
        (JR.send _historyDbInitInfo jm_setSchema_1 (JR.get-field f_historySchema this))
        (JR.send _historyDbInitInfo jm_setServer_1 (JR.get-field f_historyServer this))
        (JR.send _historyDbInitInfo jm_setPort_1 (JR.get-field f_historyPort this))
        (JR.send _historyDbInitInfo jm_setHasRead_1 #t)
        (JR.send _historyDbInitInfo jm_write_0)
        (set! _logDbInitInfo (LogDbInitInfo.jnew_1 #f))
        (JR.send _logDbInitInfo jm_setJdbcDriver_1 (JR.get-field f_logJdbcDriver this))
        (JR.send _logDbInitInfo jm_setName_1 (JR.get-field f_logName this))
        (JR.send _logDbInitInfo jm_setUserName_1 (JR.get-field f_logUserName this))
        (JR.send _logDbInitInfo jm_setPassword_1 (JR.get-field f_logPassword this))
        (JR.send _logDbInitInfo jm_setSchema_1 (JR.get-field f_logSchema this))
        (JR.send _logDbInitInfo jm_setServer_1 (JR.get-field f_logServer this))
        (JR.send _logDbInitInfo jm_setPort_1 (JR.get-field f_logPort this))
        (JR.send _logDbInitInfo jm_setHasRead_1 #t)
        (JR.send _logDbInitInfo jm_write_0)
        (set! _staticPagesDbInitInfo (StaticPagesDbInitInfo.jnew_1 #f))
        (JR.send _staticPagesDbInitInfo jm_setJdbcDriver_1 (JR.get-field f_staticPagesJdbcDriver this))
        (JR.send _staticPagesDbInitInfo jm_setName_1 (JR.get-field f_staticPagesName this))
        (JR.send _staticPagesDbInitInfo jm_setUserName_1 (JR.get-field f_staticPagesUserName this))
        (JR.send _staticPagesDbInitInfo jm_setPassword_1 (JR.get-field f_staticPagesPassword this))
        (JR.send _staticPagesDbInitInfo jm_setSchema_1 (JR.get-field f_staticPagesSchema this))
        (JR.send _staticPagesDbInitInfo jm_setServer_1 (JR.get-field f_staticPagesServer this))
        (JR.send _staticPagesDbInitInfo jm_setPort_1 (JR.get-field f_staticPagesPort this))
        (JR.send _staticPagesDbInitInfo jm_setHasRead_1 #t)
        (JR.send _staticPagesDbInitInfo jm_write_0)
        (set! _inventoryDbInitInfo (InventoryDbInitInfo.jnew_1 #f))
        (JR.send _inventoryDbInitInfo jm_setJdbcDriver_1 (JR.get-field f_inventoryJdbcDriver this))
        (JR.send _inventoryDbInitInfo jm_setName_1 (JR.get-field f_inventoryName this))
        (JR.send _inventoryDbInitInfo jm_setUserName_1 (JR.get-field f_inventoryUserName this))
        (JR.send _inventoryDbInitInfo jm_setPassword_1 (JR.get-field f_inventoryPassword this))
        (JR.send _inventoryDbInitInfo jm_setSchema_1 (JR.get-field f_inventorySchema this))
        (JR.send _inventoryDbInitInfo jm_setServer_1 (JR.get-field f_inventoryServer this))
        (JR.send _inventoryDbInitInfo jm_setPort_1 (JR.get-field f_inventoryPort this))
        (JR.send _inventoryDbInitInfo jm_setHasRead_1 #t)
        (JR.send _inventoryDbInitInfo jm_write_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Created DB connection files" this "set()"))))))
(define (Initializer.jclassValue) Initializer%)
(JR.registerType "Initializer" Initializer%)

(define Initializer.jcell_MAXDB 'jnone)
(define (Initializer.jstatic_MAXDB)
  (when (eq? Initializer.jcell_MAXDB 'jnone) (set! Initializer.jcell_MAXDB 30))
  Initializer.jcell_MAXDB)
(define (Initializer.jsetstatic_MAXDB value) (set! Initializer.jcell_MAXDB value))

(define Initializer.jcell_MAX 'jnone)
(define (Initializer.jstatic_MAX)
  (when (eq? Initializer.jcell_MAX 'jnone) (set! Initializer.jcell_MAX 16))
  Initializer.jcell_MAX)
(define (Initializer.jsetstatic_MAX value) (set! Initializer.jcell_MAX value))

(define Initializer.jcell_MIN 'jnone)
(define (Initializer.jstatic_MIN)
  (when (eq? Initializer.jcell_MIN 'jnone) (set! Initializer.jcell_MIN 4))
  Initializer.jcell_MIN)
(define (Initializer.jsetstatic_MIN value) (set! Initializer.jcell_MIN value))

(define Initializer.jcell_MINPASSWORD 'jnone)
(define (Initializer.jstatic_MINPASSWORD)
  (when (eq? Initializer.jcell_MINPASSWORD 'jnone) (set! Initializer.jcell_MINPASSWORD 0))
  Initializer.jcell_MINPASSWORD)
(define (Initializer.jsetstatic_MINPASSWORD value) (set! Initializer.jcell_MINPASSWORD value))

(define (Initializer.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Map"))
         ((lambda (_map)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_stringBuffer JR.null][_hashMap JR.null][_keys JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_values JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _keys (JR.send _map jm_keySet_0))
        (set! _keyArray (JR.send _keys jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _key (vector-ref _keyArray _index))
            (set! _values (JR.send _map jm_get_1 _key))
            (JR.send _hashMap jm_put_2 (JR.copyString _key) (JR.copyString (vector-ref _values 0)))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 "key: ")
            (JR.send _stringBuffer jm_append_1 _key)
            (JR.send _stringBuffer jm_append_1 " Value: ")
            (JR.send _stringBuffer jm_append_1 (vector-ref _values 0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "getFormData()"))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_getFormData_1 _hashMap)))) jp1)]
        [else
         ((lambda (_initHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 _initHashMap)))) jp1)]))

(define (Initializer.jnew_1 jp1)
  (define this (new Initializer% [jclass "Initializer"]))
  (Initializer.jinit_1 this jp1)
  this)



