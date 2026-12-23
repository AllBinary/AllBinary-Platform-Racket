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
;; package org.allbinary.bundle.logic.system.loader

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../../../java/io/InputStream.rkt")
(lazy-require ["../../../../../../org/allbinary/globals/Globals.rkt" (Globals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../../org/allbinary/gui/dialog/BasicTextJDialog.rkt" (BasicTextJDialog.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/gui/dialog/ExitCloseListener.rkt" (ExitCloseListener.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/AbCryptUtil.rkt" (AbCryptUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/AbKeys.rkt" (AbKeys.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/AbeLicenseInterfaceFactory.rkt" (AbeLicenseInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/AbeNoLicense.rkt" (AbeNoLicense.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CryptService%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.bundle.logic.system.loader.CryptService")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abCryptUtil JR.null])
    (define/public (jm_getDecryptedInputStream_3 _abeClientInformation _name _inputStream)
    (let ([_key JR.null][_decrypted JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send this jm_showLicenseDialog_2 _abeClientInformation _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send this jm_showLicenseDialog_2 _abeClientInformation _e)))])
            (set! _key (JR.send (AbKeys.jm_getInstance_0) jm_getKey_2 _abeClientInformation _name))
            (set! _decrypted (JR.send (JR.get-field f_abCryptUtil this) jm_decrypt_2 _inputStream _key))
            (jreturn (ByteArrayInputStream.jnew_1 _decrypted)))
        (jreturn JR.null))))
    (define/public (jm_showLicenseDialog_2 _abeClientInformation _e)
    (let ([_basicTextJDialog JR.null][_abeLicenseInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e3 (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e3)))])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)
            (set! _basicTextJDialog (BasicTextJDialog.jnew_1 (JR.send _e jm_getMessage_0)))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e2)))])
                (set! _abeLicenseInterface (JR.send (AbeLicenseInterfaceFactory.jm_getInstance_0) jm_getLicenseInstance_1 _abeClientInformation))
                (when (not (eq? _abeLicenseInterface (AbeNoLicense.jm_getInstance_0)))
                    (begin
                    (when (JR.send _abeLicenseInterface jm_isValid_0)
                        (begin
                        (JR.send _basicTextJDialog jm_setText_1 "Subscription Invalid"))))))
            (JR.send _basicTextJDialog jm_addCloseListener_1 (ExitCloseListener.jnew_0))
            (JR.send _basicTextJDialog jm_setVisible_1 #t)))))))
(define (CryptService.jclassValue) CryptService%)
(JR.registerType "CryptService" CryptService%)

(define (CryptService.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abCryptUtil this (AbCryptUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.send (Globals.jm_getInstance_0) jm_init_2 (JR.classCall (JR.javaClass this) 'jm_getClassLoader_0) "./")
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Set Globals: " (URLGLOBALS.jm_getWebappPath_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (CryptService.jnew_0)
  (define this (new CryptService% [jclass "CryptService"]))
  (CryptService.jinit_0 this)
  this)



