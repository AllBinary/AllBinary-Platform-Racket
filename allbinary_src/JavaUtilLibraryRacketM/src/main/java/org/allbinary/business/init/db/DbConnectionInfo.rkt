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
;; package org.allbinary.business.init.db

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DatabaseConnectionInfoInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DatabaseConnectionInfoInterface.rkt"))

(define DbConnectionInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.DbConnectionInfo")
    (field [f_jdbcDriver JR.null])
    (field [f_name JR.null])
    (field [f_userName JR.null])
    (field [f_password JR.null])
    (field [f_schema JR.null])
    (field [f_server JR.null])
    (field [f_port JR.null])
    (field [f_url JR.null])
    (field [f_host JR.null])
    (field [f_SCHEMA_SEP JR.null])
    (field [f_USER_NAME_KEY JR.null])
    (field [f_PASSWORD_KEY JR.null])
    (define/public (jm_updateUrl_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (JR.send this jm_updateHost_0)
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getHost_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getUserNameKey_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getUserName_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getPasswordKey_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getPassword_0))
        (JR.set-field! f_url this (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getUrl_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_url this)))))
    (define/public (jm_getJdbcDriver_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jdbcDriver this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_password this)))))
    (define/public (jm_updateHost_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getSchema_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SCHEMA_SEP this))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getServer_0))
        (when (and (not (JR.null? (JR.send this jm_getPort_0))) (> (string-length (JR.send this jm_getPort_0)) 1))
            (begin
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLON (CommonSeps.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getPort_0))))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.set-field! f_host this (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getHost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_host this)))))
    (define/public (jm_getSchema_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_schema this)))))
    (define/public (jm_getServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_server this)))))
    (define/public (jm_getPort_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_port this)))))
    (define/public (jm_setJdbcDriver_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jdbcDriver this _value))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value)
        (JR.send this jm_updateUrl_0))))
    (define/public (jm_setUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this _value)
        (JR.send this jm_updateUrl_0))))
    (define/public (jm_setPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_password this _value)
        (JR.send this jm_updateUrl_0))))
    (define/public (jm_setSchema_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_schema this _value)
        (JR.send this jm_updateUrl_0))))
    (define/public (jm_setServer_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_server this _value)
        (JR.send this jm_updateUrl_0))))
    (define/public (jm_setPort_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_port this _value)
        (JR.send this jm_updateUrl_0))))
    (define/public (jm_getUserNameKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_USER_NAME_KEY this)))))
    (define/public (jm_getPasswordKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_PASSWORD_KEY this)))))))
(define (DbConnectionInfo.jclassValue) DbConnectionInfo%)
(JR.registerType "DbConnectionInfo" DbConnectionInfo%)

(define (DbConnectionInfo.jinit_0 this)
    
    
    
    
    
    
    
    
    
    (set-field! f_SCHEMA_SEP this "://")
    (set-field! f_USER_NAME_KEY this "?user=")
    (set-field! f_PASSWORD_KEY this "&password=")
    (let ()
      (let/ec jreturn (void))))
(define (DbConnectionInfo.jnew_0)
  (define this (new DbConnectionInfo% [jclass "DbConnectionInfo"]))
  (DbConnectionInfo.jinit_0 this)
  this)



