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
;; package org.allbinary.logic.system.security.licensing.registration

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/io/DataInputStream.rkt"
  "../../../../../../../java/io/InputStream.rkt"
  "../../../../../../../java/io/OutputStream.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/io/AbDataOutputStream.rkt" (AbDataOutputStream.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/FileStreamFactory.rkt" (FileStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(provide (all-defined-out))

(define RegistrationConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration")
    (field [f_logUtil JR.null])
    (field [f_registrationCode JR.null])
    (field [f_NAME JR.null])
    (field [f_FILE JR.null])
    (define/public (jm_read_0)
    (let ([_fileInputStreamFactory JR.null][_fileInputStream JR.null][_dataInputStream JR.null])
      (let/ec jreturn
        (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
        (set! _fileInputStream (JR.send _fileInputStreamFactory jm_getFileInputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_FILE this)))
        (set! _dataInputStream (DataInputStream.jnew_1 _fileInputStream))
        (JR.send this jm_setRegistrationCode_1 (JR.send _dataInputStream jm_readUTF_0))
        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Read Configuration: ") jm_append_1 (JR.send this jm_toString_0)) jm_toString_0) this "read"))))
    (define/public (jm_write_0)
    (let ([_dataOutputStream JR.null][_fileInputStreamFactory JR.null][_fileOutputStream JR.null])
      (let/ec jreturn
        (set! _dataOutputStream JR.null)
        (dynamic-wind void (lambda () (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Write Configuration: ") jm_append_1 (JR.send this jm_toString_0)) jm_toString_0) this "write")
            (set! _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (set! _fileOutputStream (JR.send _fileInputStreamFactory jm_getFileOutputStreamInstance_2 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_FILE this)))
            (set! _dataOutputStream (AbDataOutputStream.jnew_1 _fileOutputStream))
            (JR.send _dataOutputStream jm_writeUTF_1 (JR.send this jm_getRegistrationCode_0))
            (JR.send _dataOutputStream jm_flush_0)))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _dataOutputStream))))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Registration Code: ") jm_append_1 (JR.send this jm_getRegistrationCode_0)) jm_toString_0)))))
    (define/public (jm_setRegistrationCode_1 _registrationCode)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_registrationCode this _registrationCode))))
    (define/public (jm_getRegistrationCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_registrationCode this)))))))
(define (RegistrationConfiguration.jclassValue) RegistrationConfiguration%)
(JR.registerType "RegistrationConfiguration" RegistrationConfiguration%)

(define RegistrationConfiguration.jcell_SINGLETON 'jnone)
(define (RegistrationConfiguration.jstatic_SINGLETON)
  (when (eq? RegistrationConfiguration.jcell_SINGLETON 'jnone) (set! RegistrationConfiguration.jcell_SINGLETON (RegistrationConfiguration.jnew_0)))
  RegistrationConfiguration.jcell_SINGLETON)
(define (RegistrationConfiguration.jsetstatic_SINGLETON value) (set! RegistrationConfiguration.jcell_SINGLETON value))

(define (RegistrationConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_registrationCode this "No Registration Code")
    (set-field! f_NAME this "registrationid")
    (set-field! f_FILE this "Registration.dat")
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)))])
            (if (JR.send (FileFactory.jm_getInstance_0) jm_isFile_1 (JR.get-field f_FILE this))
                (begin
                (JR.send this jm_read_0))
                (begin
                (JR.send this jm_write_0)))))))
(define (RegistrationConfiguration.jnew_0)
  (define this (new RegistrationConfiguration% [jclass "RegistrationConfiguration"]))
  (RegistrationConfiguration.jinit_0 this)
  this)

(define (RegistrationConfiguration.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RegistrationConfiguration.jstatic_SINGLETON)))))



