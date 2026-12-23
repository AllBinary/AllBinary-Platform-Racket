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
;; package org.allbinary.logic.system.security.crypt.jcehelper

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/security/Provider.rkt"
  "../../../../../../../java/security/Security.rkt"
  "../../../../../../../java/security/spec/KeySpec.rkt"
  "../../../../../../../javax/crypto/Cipher.rkt"
  "../../../../../../../javax/crypto/SecretKey.rkt"
  "../../../../../../../javax/crypto/SecretKeyFactory.rkt"
  "../../../../../../../org/allbinary/init/crypt/jcehelper/CryptInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../com/sun/crypto/provider/SunJCE.rkt" (SunJCE.jnew_0)])
(lazy-require ["./KeySpecFactory.rkt" (KeySpecFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/init/crypt/jcehelper/CryptInterface.rkt"))

(define AbBasicCrypt%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt")
    (field [f_cipher JR.null])
    (field [f_secretKey JR.null])
    (field [f_algorithm JR.null])
    (field [f_key JR.null])
    (define/public (jm_init_0)
    (let ([_sunJce JR.null][_keySpec JR.null][_keyFactory JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 "init Failed" this (JR.get-field f_INIT _commonStrings) _e)))])
            (set! _sunJce (SunJCE.jnew_0))
            (Security.jm_addProvider_1 _sunJce)
            (set! _keySpec (JR.send (KeySpecFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_algorithm this) (JR.get-field f_key this)))
            (set! _keyFactory (SecretKeyFactory.jm_getInstance_1 (JR.get-field f_algorithm this)))
            (JR.set-field! f_secretKey this (JR.send _keyFactory jm_generateSecret_1 _keySpec))
            (JR.set-field! f_cipher this (Cipher.jm_getInstance_1 (JR.get-field f_algorithm this)))))))
    (define/public (jm_encrypt_1 _array)
    (let ([_ivArray JR.null][_encrypted JR.null][_result JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 "Encrypt Failed" this "encrypt" _e)
            (jreturn JR.null)))])
            (JR.send (JR.get-field f_cipher this) jm_init_2 (Cipher.jstatic_ENCRYPT_MODE) (JR.get-field f_secretKey this))
            (set! _ivArray (JR.send (JR.get-field f_secretKey this) jm_getEncoded_0))
            (set! _encrypted (JR.send (JR.get-field f_cipher this) jm_doFinal_1 _array))
            (set! _result (JR.newTypedArray #\B 0 (JR.i32 (+ (JR.length _ivArray) (JR.length _encrypted)))))
            (PreLogUtil.jm_put_3 (JR.concat "ivArray Length: " (JR.str (JR.length _ivArray))) this "encrypt")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _ivArray))
                    (let/ec jcontinue
                (vector-set! _result _index (vector-ref _ivArray _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _encrypted))
                    (let/ec jcontinue
                (vector-set! _result (JR.i32 (+ _index (JR.length _ivArray))) (vector-ref _encrypted _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _result)))))
    (define/public (jm_decrypt_1 _array)
    (let ([_ivArray JR.null][_index JR.null][_result JR.null][_decrypted JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 "decrypt Failed" this "decrypt" _e)
            (jreturn JR.null)))])
            (JR.send (JR.get-field f_cipher this) jm_init_2 (Cipher.jstatic_DECRYPT_MODE) (JR.get-field f_secretKey this))
            (set! _ivArray (JR.newTypedArray #\B 0 8))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index 8)
                    (let/ec jcontinue
                (vector-set! _ivArray _index (vector-ref _array _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (PreLogUtil.jm_put_3 (JR.concat "ivArray Length: " (JR.str (JR.length _ivArray))) this "encrypt")
            (set! _result (JR.newTypedArray #\B 0 (JR.i32 (- (JR.length _array) (JR.length _ivArray)))))
            (begin
                (set! _index (JR.length _ivArray))
                (let/ec jbreak (let jloop () (when (< _index (JR.length _array))
                    (let/ec jcontinue
                (vector-set! _result (JR.i32 (- _index (JR.length _ivArray))) (vector-ref _array _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _decrypted (JR.send (JR.get-field f_cipher this) jm_doFinal_1 _result))
            (jreturn _result)))))))
(define (AbBasicCrypt.jclassValue) AbBasicCrypt%)
(JR.registerType "AbBasicCrypt" AbBasicCrypt%)

(define (AbBasicCrypt.jinit_2 this _algorithm _key)
    
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION _commonStrings) this "AbCrypt(alg,key)" _e)))])
            (JR.set-field! f_algorithm this _algorithm)
            (JR.set-field! f_key this (JR.getBytes _key))
            (JR.send this jm_init_0)))))
(define (AbBasicCrypt.jnew_2 _algorithm _key)
  (define this (new AbBasicCrypt% [jclass "AbBasicCrypt"]))
  (AbBasicCrypt.jinit_2 this _algorithm _key)
  this)



