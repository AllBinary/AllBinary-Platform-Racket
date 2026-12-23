#lang racket/base
;; 
;; To change this license header, choose License Headers in Project Properties. 
;; To change this template file, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.logic.communication.sql

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/net/InetAddress.rkt"
  "../../../../../java/lang/Boolean.rkt"
  "./AbSqlBean.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbSqlBean.rkt"))

(define AbDatabaseManagement%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbDatabaseManagement")
    (inherit/super jm_executeSQLStatement_1)
    (field [f_sqlCommandLog JR.null])
    (field [f_GRANT_ALL JR.null])
    (field [f_DOT_STAR JR.null])
    (field [f_TO JR.null])
    (field [f_AT_LOCALHOST JR.null])
    (field [f_IDENTIFIED_BY JR.null])
    (field [f_WITH_GRANT_OPTION JR.null])
    (field [f_FAILED JR.null])
    (field [f_GET_HOST_NAME JR.null])
    (field [f_METHOD_ADD_USER JR.null])
    (field [f_METHOD_ADD_USERS JR.null])
    (field [f_METHOD_ADD_DB JR.null])
    (field [f_METHOD_ADD_DATABASES JR.null])
    (field [f_METHOD_ADD_TABLES JR.null])
    (field [f_UNABLE_TO_CREATE_USER JR.null])
    (field [f_UNABLE_TO_CREATE_DATABASE JR.null])
    (field [f_UNABLE_TO_CREATE_TABLES JR.null])
    (field [f_ADD_TABLES_RESULTS_LABEL JR.null])
    (define/public (jm_getHostName_0)
    (let ([_addr JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILED this) this (JR.get-field f_GET_HOST_NAME this) _e)
            (jreturn JR.null)))])
            (set! _addr (InetAddress.jm_getLocalHost_0))
            (jreturn (JR.send _addr jm_getHostName_0))))))
    (define/public (jm_addDbUser_4 _hostName _db _userName _password)
    (let ([_stringBuffer JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_GRANT_ALL this))
        (JR.send _stringBuffer jm_append_1 _db)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DOT_STAR this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TO this))
        (JR.send _stringBuffer jm_append_1 _userName)
        (JR.send _stringBuffer jm_append_1 _hostName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IDENTIFIED_BY this))
        (JR.send _stringBuffer jm_append_1 _password)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WITH_GRANT_OPTION this))
        (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
        (JR.send (JR.get-field f_sqlCommandLog this) jm_append_1 _sqlStatement)
        (JR.send (JR.get-field f_sqlCommandLog this) jm_append_1 (JR.get-field f_NEW_LINE (JR.get-field f_commonSeps this)))
        (super jm_executeSQLStatement_1 _sqlStatement)
        (jreturn #t))))
    (define/public (jm_addDbUser_3 _db _userName _password)
    (let ([_hostName JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_UNABLE_TO_CREATE_USER this) _userName) this (JR.get-field f_METHOD_ADD_USER this) _e)
            (jreturn #f)))])
            (JR.send this jm_addDbUser_4 (JR.get-field f_AT_LOCALHOST this) _db _userName _password)
            (set! _hostName (JR.send this jm_getHostName_0))
            (when (not (JR.null? _hostName))
                (begin
                (JR.send this jm_addDbUser_4 _hostName _db _userName _password)))
            (jreturn #t)))))
    (define/public (jm_addDb_1 _db)
    (let ([_sqlStatement JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_UNABLE_TO_CREATE_DATABASE this) _db) this (JR.get-field f_METHOD_ADD_DB this) _e)
            (jreturn #f)))])
            (set! _sqlStatement (JR.concat (JR.get-field f_CREATE_DATABASE (JR.get-field f_sqlStrings this)) _db))
            (JR.send (JR.get-field f_sqlCommandLog this) jm_append_1 _sqlStatement)
            (JR.send (JR.get-field f_sqlCommandLog this) jm_append_1 (JR.get-field f_NEW_LINE (JR.get-field f_commonSeps this)))
            (super jm_executeSQLStatement_1 _sqlStatement)
            (jreturn #t)))))))
(define (AbDatabaseManagement.jclassValue) AbDatabaseManagement%)
(JR.registerType "AbDatabaseManagement" AbDatabaseManagement%)

(JR.registerClass! AbDatabaseManagement% AbSqlBean% #f)

(define (AbDatabaseManagement.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "DatabaseConnectionInfoInterface"))
         ((lambda (_databaseConnectionInfoInterface)
  (AbSqlBean.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_sqlCommandLog this (StringMaker.jnew_0))
    (set-field! f_GRANT_ALL this "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    (set-field! f_DOT_STAR this ".*")
    (set-field! f_TO this " TO ")
    (set-field! f_AT_LOCALHOST this "@localhost")
    (set-field! f_IDENTIFIED_BY this " IDENTIFIED BY '")
    (set-field! f_WITH_GRANT_OPTION this "' WITH GRANT OPTION")
    (set-field! f_FAILED this "Failed")
    (set-field! f_GET_HOST_NAME this "getHostName()")
    (set-field! f_METHOD_ADD_USER this "addUser()")
    (set-field! f_METHOD_ADD_USERS this "addUsers()")
    (set-field! f_METHOD_ADD_DB this "addDb()")
    (set-field! f_METHOD_ADD_DATABASES this "addDatabases()")
    (set-field! f_METHOD_ADD_TABLES this "addTables()")
    (set-field! f_UNABLE_TO_CREATE_USER this "Unable to Create User: ")
    (set-field! f_UNABLE_TO_CREATE_DATABASE this "Unable to Create Database: ")
    (set-field! f_UNABLE_TO_CREATE_TABLES this "Unable to Create Tables")
    (set-field! f_ADD_TABLES_RESULTS_LABEL this "Add Table Results: ")
    (let ()
      (let/ec jreturn
        (void)))) jp1)]
        [else
         ((lambda (_connectionInfo)
  (AbSqlBean.jinit_1 this _connectionInfo)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_sqlCommandLog this (StringMaker.jnew_0))
    (set-field! f_GRANT_ALL this "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    (set-field! f_DOT_STAR this ".*")
    (set-field! f_TO this " TO ")
    (set-field! f_AT_LOCALHOST this "@localhost")
    (set-field! f_IDENTIFIED_BY this " IDENTIFIED BY '")
    (set-field! f_WITH_GRANT_OPTION this "' WITH GRANT OPTION")
    (set-field! f_FAILED this "Failed")
    (set-field! f_GET_HOST_NAME this "getHostName()")
    (set-field! f_METHOD_ADD_USER this "addUser()")
    (set-field! f_METHOD_ADD_USERS this "addUsers()")
    (set-field! f_METHOD_ADD_DB this "addDb()")
    (set-field! f_METHOD_ADD_DATABASES this "addDatabases()")
    (set-field! f_METHOD_ADD_TABLES this "addTables()")
    (set-field! f_UNABLE_TO_CREATE_USER this "Unable to Create User: ")
    (set-field! f_UNABLE_TO_CREATE_DATABASE this "Unable to Create Database: ")
    (set-field! f_UNABLE_TO_CREATE_TABLES this "Unable to Create Tables")
    (set-field! f_ADD_TABLES_RESULTS_LABEL this "Add Table Results: ")
    (let ()
      (let/ec jreturn
        (void)))) jp1)]))

(define (AbDatabaseManagement.jnew_1 jp1)
  (JR.clinitChain AbSqlBean%)
  (define this (new AbDatabaseManagement% [jclass "AbDatabaseManagement"]))
  (AbDatabaseManagement.jinit_1 this jp1)
  this)



