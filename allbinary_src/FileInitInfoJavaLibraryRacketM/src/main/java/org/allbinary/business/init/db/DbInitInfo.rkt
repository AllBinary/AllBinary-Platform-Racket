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
  "./DbConnectionInfo.rkt")
(lazy-require ["../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/http/HttpData.rkt" (HttpData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4 PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbDataInputStream.rkt" (AbDataInputStream.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/crypt/DatabaseEncoder.rkt" (DatabaseEncoder.jm_encode_1 DatabaseEncoder.jm_decode_1)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/crypt/WeakCrypt.rkt" (WeakCrypt.jnew_1)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DbConnectionInfo.rkt"))

(define DbInitInfo%
  (class DbConnectionInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.DbInitInfo")
    (field [f_commonStrings JR.null])
    (field [f_directory JR.null])
    (field [f_httpData JR.null])
    (field [f_GET_URL JR.null])
    (field [f_PACKAGE JR.null])
    (field [f_initFileName JR.null])
    (field [f_hasRead #f])
    (define/override (jm_getUrl_0)
    (let ([_url JR.null])
      (let/ec jreturn
        (set! _url (super jm_getUrl_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_URL_LABEL (JR.get-field f_httpData this)) _url) this (JR.get-field f_GET_URL this))))
        (jreturn _url))))
    (define/public (jm_write_0)
    (let ([_PATH JR.null][_FILEABPATH JR.null][_newFile JR.null][_dataOutputStream JR.null][_cryptedJdbcDriver JR.null][_cryptedName JR.null][_cryptedUserName JR.null][_cryptedPassword JR.null][_cryptedSchema JR.null][_cryptedServer JR.null][_cryptedPort JR.null])
      (let/ec jreturn
        (set! _PATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.get-field f_PACKAGE this)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send (JR.get-field f_directory this) jm_create_1 _PATH)
        (set! _FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.get-field f_PACKAGE this)) (JR.get-field f_initFileName this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.concat "Failed Write: " (JR.send _FILEABPATH jm_toString_0)) this "write" _e)))))])
            (set! _newFile (AbFile.jm_createAbFileFromAbPath_1 _FILEABPATH))
            (JR.send _newFile jm_createNewFile_0)
            (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _newFile))
            (dynamic-wind void (lambda () (begin
                (set! _cryptedJdbcDriver (JR.send (JR.send (WeakCrypt.jnew_1 1) jm_encrypt_1 (JR.send this jm_getJdbcDriver_0)) jm_getBytes_0))
                (set! _cryptedName (JR.send (JR.send (WeakCrypt.jnew_1 2) jm_encrypt_1 (JR.send this jm_getName_0)) jm_getBytes_0))
                (set! _cryptedUserName (JR.send (JR.send (WeakCrypt.jnew_1 3) jm_encrypt_1 (JR.send this jm_getUserName_0)) jm_getBytes_0))
                (set! _cryptedPassword (JR.send (JR.send (WeakCrypt.jnew_1 4) jm_encrypt_1 (JR.send this jm_getPassword_0)) jm_getBytes_0))
                (set! _cryptedSchema (JR.send (JR.send (WeakCrypt.jnew_1 5) jm_encrypt_1 (JR.send this jm_getSchema_0)) jm_getBytes_0))
                (set! _cryptedServer (JR.send (JR.send (WeakCrypt.jnew_1 6) jm_encrypt_1 (JR.send this jm_getServer_0)) jm_getBytes_0))
                (set! _cryptedPort (JR.send (JR.send (WeakCrypt.jnew_1 7) jm_encrypt_1 (JR.send this jm_getPort_0)) jm_getBytes_0))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedJdbcDriver))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedName))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedUserName))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedPassword))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedSchema))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedServer))
                (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedPort))
                (JR.set-field! f_hasRead this #f)))
                (lambda ()
                (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream)))))))
    (define/public (jm_load_0)
    (let ([_FILEABPATH JR.null][_file JR.null][_iFile JR.null][_iData JR.null][_decryptedJdbcDriver JR.null][_decryptedName JR.null][_decryptedUserName JR.null][_decryptedPassword JR.null][_decryptedSchema JR.null][_decryptedServer JR.null][_decryptedPort JR.null][_stringUtil JR.null])
      (let/ec jreturn
        (set! _FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.get-field f_PACKAGE this)) (JR.get-field f_initFileName this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.concat "Failed Loading: " (JR.send _FILEABPATH jm_toString_0)) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)))))])
            (set! _file (AbFile.jm_createAbFileFromAbPath_1 _FILEABPATH))
            (if (JR.send _file jm_isFile_0)
                (begin
                (set! _iFile (AbFileInputStream.jm_createFromAbFile_1 _file))
                (set! _iData (AbDataInputStream.jnew_1 _iFile))
                (dynamic-wind void (lambda () (begin
                    (set! _decryptedJdbcDriver (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (set! _decryptedName (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (set! _decryptedUserName (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (set! _decryptedPassword (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (set! _decryptedSchema (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (set! _decryptedServer (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (set! _decryptedPort (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                    (JR.send this jm_setJdbcDriver_1 (JR.send (WeakCrypt.jnew_1 1) jm_decrypt_1 _decryptedJdbcDriver))
                    (JR.send this jm_setName_1 (JR.send (WeakCrypt.jnew_1 2) jm_decrypt_1 _decryptedName))
                    (JR.send this jm_setUserName_1 (JR.send (WeakCrypt.jnew_1 3) jm_decrypt_1 _decryptedUserName))
                    (JR.send this jm_setPassword_1 (JR.send (WeakCrypt.jnew_1 4) jm_decrypt_1 _decryptedPassword))
                    (JR.send this jm_setSchema_1 (JR.send (WeakCrypt.jnew_1 5) jm_decrypt_1 _decryptedSchema))
                    (JR.send this jm_setServer_1 (JR.send (WeakCrypt.jnew_1 6) jm_decrypt_1 _decryptedServer))
                    (JR.send this jm_setPort_1 (JR.send (WeakCrypt.jnew_1 7) jm_decrypt_1 _decryptedPort))
                    (set! _stringUtil (StringUtil.jm_getInstance_0))))
                    (lambda ()
                    (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _iData))))
                (begin
                (JR.set-field! f_hasRead this #f)
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_put_3 (JR.concat "Not a File - Failed Loading: " (JR.send _FILEABPATH jm_toString_0)) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)))))))))))
    (define/public (jm_setHasRead_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hasRead this _value))))
    (define/public (jm_updateIfNeeded_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "updateIfNeeded" _e)))))])
            (when (not (JR.get-field f_hasRead this))
                (begin
                (JR.set-field! f_hasRead this #t)
                (JR.send this jm_load_0)))))))
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (PreLogUtil.jm_put_3 (JR.concat "Name: " (super jm_getName_0)) this "getName")))
        (jreturn (super jm_getName_0)))))
    (define/override (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (PreLogUtil.jm_put_3 (JR.concat "Name: " (JR.str (super jm_getUserName_0))) this "getUserName")))
        (jreturn (super jm_getUserName_0)))))
    (define/override (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (super jm_getPassword_0)))))
    (define/override (jm_getSchema_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (super jm_getSchema_0)))))
    (define/override (jm_getServer_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (super jm_getServer_0)))))
    (define/override (jm_getPort_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (super jm_getPort_0)))))))
(define (DbInitInfo.jclassValue) DbInitInfo%)
(JR.registerType "DbInitInfo" DbInitInfo%)

(JR.registerClass! DbInitInfo% DbConnectionInfo% #f)

(define (DbInitInfo.jinit_2 this _initFileName _read)
  (DbConnectionInfo.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (set-field! f_httpData this (HttpData.jm_getInstance_0))
    (set-field! f_GET_URL this "getUrl")
    (set-field! f_PACKAGE this (JR.get-field f_DBINITPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
    
    (set-field! f_hasRead this #f)
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_initFileName this _initFileName)
        (if _read
            (begin
            (JR.send this jm_updateIfNeeded_0))
            (begin
            (JR.send this jm_setHasRead_1 #t))))))
(define (DbInitInfo.jnew_2 _initFileName _read)
  (JR.clinitChain DbConnectionInfo%)
  (define this (new DbInitInfo% [jclass "DbInitInfo"]))
  (DbInitInfo.jinit_2 this _initFileName _read)
  this)



