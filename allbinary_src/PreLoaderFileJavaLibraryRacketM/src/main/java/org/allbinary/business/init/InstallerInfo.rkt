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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/AbDataInputStream.rkt" (AbDataInputStream.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/io/AbFileLocalInputStream.rkt" (AbFileLocalInputStream.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/crypt/DatabaseEncoder.rkt" (DatabaseEncoder.jm_encode_1 DatabaseEncoder.jm_decode_1)])
(lazy-require ["../../../../org/allbinary/logic/system/security/crypt/WeakCrypt.rkt" (WeakCrypt.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define InstallerInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InstallerInfo")
    (field [f_logUtil JR.null])
    (define/public (jm_write_0)
    (let ([_FILEABPATH JR.null][_newFile JR.null][_dataOutputStream JR.null][_cryptedUserName JR.null][_cryptedPassword JR.null])
      (let/ec jreturn
        (set! _FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (InstallerInfo.jstatic_PACKAGE)) (InstallerInfo.jstatic_INITFILENAME)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Failed" this "write")))
            (raise _e)))])
            (set! _newFile (AbFile.jm_createAbFileFromAbPath_1 _FILEABPATH))
            (JR.send _newFile jm_createNewFile_0)
            (set! _dataOutputStream (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _newFile))
            (set! _cryptedUserName (JR.send (JR.send (WeakCrypt.jnew_1 1) jm_encrypt_1 (JR.send this jm_getUserName_0)) jm_getBytes_0))
            (set! _cryptedPassword (JR.send (JR.send (WeakCrypt.jnew_1 2) jm_encrypt_1 (JR.send this jm_getPassword_0)) jm_getBytes_0))
            (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedUserName))
            (JR.send _dataOutputStream jm_writeUTF_1 (DatabaseEncoder.jm_encode_1 _cryptedPassword))
            (set! InstallerInfo.jcell_hasRead #f)))))
    (define/public (jm_read_0)
    (let ([_FILEABPATH JR.null][_file JR.null][_iFile JR.null][_iData JR.null][_decryptedUserName JR.null][_decryptedPassword JR.null])
      (let/ec jreturn
        (set! _FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (InstallerInfo.jstatic_PACKAGE)) (InstallerInfo.jstatic_INITFILENAME)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Failed" this "read")))))])
            (set! _file (AbFile.jm_createAbFileFromAbPath_1 _FILEABPATH))
            (if (JR.send _file jm_isFile_0)
                (begin
                (set! _iFile (AbFileLocalInputStream.jnew_1 _file))
                (set! _iData (AbDataInputStream.jnew_1 _iFile))
                (set! _decryptedUserName (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                (set! _decryptedPassword (JR.copyString (DatabaseEncoder.jm_decode_1 (JR.send _iData jm_readUTF_0))))
                (JR.send this jm_setUserName_1 (JR.send (WeakCrypt.jnew_1 1) jm_decrypt_1 _decryptedUserName))
                (JR.send this jm_setPassword_1 (JR.send (WeakCrypt.jnew_1 2) jm_decrypt_1 _decryptedPassword)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Not a File - Failed Loading: " (JR.send _FILEABPATH jm_toString_0)) this "read")))))))))
    (define/public (jm_setUserName_1 _userName)
    (let ()
      (let/ec jreturn
        (set! InstallerInfo.jcell_userName _userName))))
    (define/public (jm_setPassword_1 _password)
    (let ()
      (let/ec jreturn
        (set! InstallerInfo.jcell_password _password))))
    (define/public (jm_updateIfNeeded_0)
    (let ()
      (let/ec jreturn
        (when (not (InstallerInfo.jstatic_hasRead))
            (begin
            (set! InstallerInfo.jcell_hasRead #t)
            (JR.send this jm_read_0)
            (when (or (JR.null? (InstallerInfo.jstatic_userName)) (JR.null? (InstallerInfo.jstatic_password)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Failed" this "updateIfNeeded"))))))))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (InstallerInfo.jstatic_userName)))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (jreturn (InstallerInfo.jstatic_password)))))
    (define/public (jm_isValid_2 _userName _password)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateIfNeeded_0)
        (when (and (and (and (not (JR.null? (InstallerInfo.jstatic_userName))) (= (JR.compareTo (InstallerInfo.jstatic_userName) _userName) 0)) (not (JR.null? (InstallerInfo.jstatic_password)))) (= (JR.compareTo (InstallerInfo.jstatic_password) _password) 0))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (InstallerInfo.jclassValue) InstallerInfo%)
(JR.registerType "InstallerInfo" InstallerInfo%)

(define InstallerInfo.jcell_instance 'jnone)
(define (InstallerInfo.jstatic_instance)
  (when (eq? InstallerInfo.jcell_instance 'jnone) (set! InstallerInfo.jcell_instance (InstallerInfo.jnew_0)))
  InstallerInfo.jcell_instance)
(define (InstallerInfo.jsetstatic_instance value) (set! InstallerInfo.jcell_instance value))

(define InstallerInfo.jcell_INITFILENAME 'jnone)
(define (InstallerInfo.jstatic_INITFILENAME)
  (when (eq? InstallerInfo.jcell_INITFILENAME 'jnone) (set! InstallerInfo.jcell_INITFILENAME "installerdata.dat"))
  InstallerInfo.jcell_INITFILENAME)
(define (InstallerInfo.jsetstatic_INITFILENAME value) (set! InstallerInfo.jcell_INITFILENAME value))

(define InstallerInfo.jcell_PACKAGE 'jnone)
(define (InstallerInfo.jstatic_PACKAGE)
  (when (eq? InstallerInfo.jcell_PACKAGE 'jnone) (set! InstallerInfo.jcell_PACKAGE (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0))))
  InstallerInfo.jcell_PACKAGE)
(define (InstallerInfo.jsetstatic_PACKAGE value) (set! InstallerInfo.jcell_PACKAGE value))

(define InstallerInfo.jcell_userName 'jnone)
(define (InstallerInfo.jstatic_userName)
  (when (eq? InstallerInfo.jcell_userName 'jnone) (set! InstallerInfo.jcell_userName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
  InstallerInfo.jcell_userName)
(define (InstallerInfo.jsetstatic_userName value) (set! InstallerInfo.jcell_userName value))

(define InstallerInfo.jcell_password 'jnone)
(define (InstallerInfo.jstatic_password)
  (when (eq? InstallerInfo.jcell_password 'jnone) (set! InstallerInfo.jcell_password (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
  InstallerInfo.jcell_password)
(define (InstallerInfo.jsetstatic_password value) (set! InstallerInfo.jcell_password value))

(define InstallerInfo.jcell_hasRead 'jnone)
(define (InstallerInfo.jstatic_hasRead)
  (when (eq? InstallerInfo.jcell_hasRead 'jnone) (set! InstallerInfo.jcell_hasRead #f))
  InstallerInfo.jcell_hasRead)
(define (InstallerInfo.jsetstatic_hasRead value) (set! InstallerInfo.jcell_hasRead value))

(define (InstallerInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (InstallerInfo.jnew_0)
  (define this (new InstallerInfo% [jclass "InstallerInfo"]))
  (InstallerInfo.jinit_0 this)
  this)

(define (InstallerInfo.jm_setHasRead_1 _value)
    (let ()
      (let/ec jreturn
        (set! InstallerInfo.jcell_hasRead _value))))



