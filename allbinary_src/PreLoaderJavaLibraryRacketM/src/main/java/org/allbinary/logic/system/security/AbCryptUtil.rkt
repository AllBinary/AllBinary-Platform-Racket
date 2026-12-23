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
;; package org.allbinary.logic.system.security

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/InputStream.rkt")
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/crypt/jcehelper/AbCrypt.rkt" (AbCrypt.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/crypt/jcehelper/KeySpecFactory.rkt" (KeySpecFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define AbCryptUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.AbCryptUtil")
    (field [f_streamUtil JR.null])
    (define/public (jm_decrypt_2 _inputStream _key)
    (let ([_outputStream JR.null][_abCrypt JR.null])
      (let/ec jreturn
        (set! _outputStream JR.null)
        (dynamic-wind void (lambda () (begin
            (set! _outputStream (JR.send (JR.get-field f_streamUtil this) jm_get_3 _inputStream (ByteArrayOutputStream.jnew_0) (JR.newTypedArray #\B 0 16384)))
            (set! _abCrypt (AbCrypt.jnew_1 (JR.get-field f_DESEDE (KeySpecFactory.jm_getInstance_0))))
            (JR.send _abCrypt jm_init_1 _key)
            (jreturn (JR.send _abCrypt jm_decrypt_1 (JR.send _outputStream jm_toByteArray_0)))))
            (lambda ()
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _outputStream)
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _inputStream))))))))
(define (AbCryptUtil.jclassValue) AbCryptUtil%)
(JR.registerType "AbCryptUtil" AbCryptUtil%)

(define AbCryptUtil.jcell_instance 'jnone)
(define (AbCryptUtil.jstatic_instance)
  (when (eq? AbCryptUtil.jcell_instance 'jnone) (set! AbCryptUtil.jcell_instance (AbCryptUtil.jnew_0)))
  AbCryptUtil.jcell_instance)
(define (AbCryptUtil.jsetstatic_instance value) (set! AbCryptUtil.jcell_instance value))

(define (AbCryptUtil.jinit_0 this)
    (set-field! f_streamUtil this (StreamUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AbCryptUtil.jnew_0)
  (define this (new AbCryptUtil% [jclass "AbCryptUtil"]))
  (AbCryptUtil.jinit_0 this)
  this)

(define (AbCryptUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbCryptUtil.jstatic_instance)))))



