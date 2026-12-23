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
(lazy-require ["../../../../org/allbinary/business/init/db/DbConnectionInfo.rkt" (DbConnectionInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./DynamicInitDb.rkt" (DynamicInitDb.jnew_2)])
(lazy-require ["./InitializerData.rkt" (InitializerData.jm_getInstance_0)])
(provide (all-defined-out))

(define InitializerDatabase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.InitializerDatabase")
    (field [f_logUtil JR.null])
    (field [f_adminDbUserName JR.null])
    (field [f_adminDbPassword JR.null])
    (field [f_adminJdbcDriver JR.null])
    (field [f_adminSchema JR.null])
    (field [f_adminServer JR.null])
    (field [f_adminPort JR.null])
    (field [f_initDb JR.null])
    (define/public (jm_getFormData_2 _abeClientInformation _hashMap)
    (let ([_initializerData JR.null][_dbConnectionInfo JR.null][_adminDbName JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to get form data" this "getFormData()" _e)))])
            (set! _initializerData (InitializerData.jm_getInstance_0))
            (JR.send this jm_setAdminDbUserName_1 (JR.send _hashMap jm_get_1 (JR.get-field f_DBUSER _initializerData)))
            (JR.send this jm_setAdminDbPassword_1 (JR.send _hashMap jm_get_1 (JR.get-field f_DBPASSWORD _initializerData)))
            (JR.send this jm_setAdminJdbcDriver_1 (JR.send _hashMap jm_get_1 (JR.get-field f_ADMINJDBCDRIVER _initializerData)))
            (JR.send this jm_setAdminSchema_1 (JR.send _hashMap jm_get_1 (JR.get-field f_ADMINSCHEMA _initializerData)))
            (JR.send this jm_setAdminServer_1 (JR.send _hashMap jm_get_1 (JR.get-field f_ADMINSERVER _initializerData)))
            (JR.send this jm_setAdminPort_1 (JR.send _hashMap jm_get_1 (JR.get-field f_ADMINPORT _initializerData)))
            (set! _dbConnectionInfo (DbConnectionInfo.jnew_0))
            (set! _adminDbName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (JR.send _dbConnectionInfo jm_setJdbcDriver_1 (JR.send this jm_getAdminJdbcDriver_0))
            (JR.send _dbConnectionInfo jm_setName_1 _adminDbName)
            (JR.send _dbConnectionInfo jm_setUserName_1 (JR.send this jm_getAdminDbUserName_0))
            (JR.send _dbConnectionInfo jm_setPassword_1 (JR.send this jm_getAdminDbPassword_0))
            (JR.send _dbConnectionInfo jm_setSchema_1 (JR.send this jm_getAdminSchema_0))
            (JR.send _dbConnectionInfo jm_setServer_1 (JR.send this jm_getAdminServer_0))
            (JR.send _dbConnectionInfo jm_setPort_1 (JR.send this jm_getAdminPort_0))
            (JR.set-field! f_initDb this (DynamicInitDb.jnew_2 _abeClientInformation _dbConnectionInfo))))))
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
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_adminJdbcDriver this)))
            (begin
            (set! _isValid #f)))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_adminDbUserName this) (InitializerDatabase.jstatic_MIN) (InitializerDatabase.jstatic_MAX)))
            (begin
            (set! _isValid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_adminDbPassword this) (InitializerDatabase.jstatic_MINPASSWORD) (InitializerDatabase.jstatic_MAX)))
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
    (define/public (jm_getInvalidInfo_0)
    (let ([_isValid JR.null][_isJdbcDriversValid JR.null][_stringBuffer JR.null][_stringValidationUtil JR.null])
      (let/ec jreturn
        (set! _isValid #t)
        (set! _isJdbcDriversValid #t)
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (not (JR.send this jm_isJdbcDriverValid_1 (JR.get-field f_adminJdbcDriver this)))
            (begin
            (set! _isJdbcDriversValid #f)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getJdbcDriverValidationInfo_1 (JR.send this jm_getAdminJdbcDriver_0)))))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_adminDbUserName this) (InitializerDatabase.jstatic_MIN) (InitializerDatabase.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Admin username should be < " (JR.str (InitializerDatabase.jstatic_MAX))) " and > ") (JR.str (InitializerDatabase.jstatic_MIN))) " characters in length.<br />"))))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_adminDbPassword this) (InitializerDatabase.jstatic_MINPASSWORD) (InitializerDatabase.jstatic_MAX)))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat (JR.concat (JR.concat "Admin password should be < " (JR.str (InitializerDatabase.jstatic_MAX))) " and > ") (JR.str (InitializerDatabase.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (when (not _isJdbcDriversValid)
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.send (InitializerData.jm_getInstance_0) jm_getJdbcDriverSolutionInfo_0))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createUsers_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to Create Users" this "createUsers()" _e)
            (jreturn #f)))])
            (JR.send (JR.get-field f_initDb this) jm_addUsers_0)
            (jreturn #t)))))
    (define/public (jm_createDatabases_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to Create Databases" this "createDatabases()" _e)
            (jreturn #f)))])
            (JR.send (JR.get-field f_initDb this) jm_addDatabases_0)
            (jreturn #t)))))
    (define/public (jm_createTables_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to Create Tables" this "createTables()" _e)
            (jreturn #f)))])
            (JR.send (JR.get-field f_initDb this) jm_addTables_0)
            (jreturn #t)))))
    (define/public (jm_getAdminDbUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_adminDbUserName this)))))
    (define/public (jm_setAdminDbUserName_1 _adminDbUserName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adminDbUserName this _adminDbUserName))))
    (define/public (jm_getAdminDbPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_adminDbPassword this)))))
    (define/public (jm_setAdminDbPassword_1 _adminDbPassword)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adminDbPassword this _adminDbPassword))))
    (define/public (jm_getAdminJdbcDriver_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_adminJdbcDriver this)))))
    (define/public (jm_setAdminJdbcDriver_1 _adminJdbcDriver)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adminJdbcDriver this _adminJdbcDriver))))
    (define/public (jm_getAdminSchema_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_adminSchema this)))))
    (define/public (jm_setAdminSchema_1 _adminSchema)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adminSchema this _adminSchema))))
    (define/public (jm_getAdminServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_adminServer this)))))
    (define/public (jm_setAdminServer_1 _adminServer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adminServer this _adminServer))))
    (define/public (jm_getAdminPort_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_adminPort this)))))
    (define/public (jm_setAdminPort_1 _adminPort)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adminPort this _adminPort))))))
(define (InitializerDatabase.jclassValue) InitializerDatabase%)
(JR.registerType "InitializerDatabase" InitializerDatabase%)

(define InitializerDatabase.jcell_MAXDB 'jnone)
(define (InitializerDatabase.jstatic_MAXDB)
  (when (eq? InitializerDatabase.jcell_MAXDB 'jnone) (set! InitializerDatabase.jcell_MAXDB 30))
  InitializerDatabase.jcell_MAXDB)
(define (InitializerDatabase.jsetstatic_MAXDB value) (set! InitializerDatabase.jcell_MAXDB value))

(define InitializerDatabase.jcell_MAX 'jnone)
(define (InitializerDatabase.jstatic_MAX)
  (when (eq? InitializerDatabase.jcell_MAX 'jnone) (set! InitializerDatabase.jcell_MAX 16))
  InitializerDatabase.jcell_MAX)
(define (InitializerDatabase.jsetstatic_MAX value) (set! InitializerDatabase.jcell_MAX value))

(define InitializerDatabase.jcell_MIN 'jnone)
(define (InitializerDatabase.jstatic_MIN)
  (when (eq? InitializerDatabase.jcell_MIN 'jnone) (set! InitializerDatabase.jcell_MIN 4))
  InitializerDatabase.jcell_MIN)
(define (InitializerDatabase.jsetstatic_MIN value) (set! InitializerDatabase.jcell_MIN value))

(define InitializerDatabase.jcell_MINPASSWORD 'jnone)
(define (InitializerDatabase.jstatic_MINPASSWORD)
  (when (eq? InitializerDatabase.jcell_MINPASSWORD 'jnone) (set! InitializerDatabase.jcell_MINPASSWORD 0))
  InitializerDatabase.jcell_MINPASSWORD)
(define (InitializerDatabase.jsetstatic_MINPASSWORD value) (set! InitializerDatabase.jcell_MINPASSWORD value))

(define (InitializerDatabase.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (JR.namedInstance? jp2 "Map"))
         ((lambda (_abeClientInformation _map)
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
        (JR.send this jm_getFormData_2 _abeClientInformation _hashMap)))) jp1 jp2)]
        [else
         ((lambda (_abeClientInformation _initHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_2 _abeClientInformation _initHashMap)))) jp1 jp2)]))

(define (InitializerDatabase.jnew_2 jp1 jp2)
  (define this (new InitializerDatabase% [jclass "InitializerDatabase"]))
  (InitializerDatabase.jinit_2 this jp1 jp2)
  this)



