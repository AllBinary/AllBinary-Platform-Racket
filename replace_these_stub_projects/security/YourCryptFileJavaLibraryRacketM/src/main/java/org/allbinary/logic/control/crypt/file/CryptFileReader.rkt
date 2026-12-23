#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.control.crypt.file

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/InputStream.rkt")
(provide (all-defined-out))

(define CryptFileReader%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.crypt.file.CryptFileReader")
    (define/public (jm_get_1 _fileAbPath)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getInputStream_1 _fileAbPath)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (CryptFileReader.jclassValue) CryptFileReader%)
(JR.registerType "CryptFileReader" CryptFileReader%)

(define (CryptFileReader.jinit_2 this _decryptedExtension _encryptedExtension)
    (let ()
      (let/ec jreturn (void))))
(define (CryptFileReader.jnew_2 _decryptedExtension _encryptedExtension)
  (define this (new CryptFileReader% [jclass "CryptFileReader"]))
  (CryptFileReader.jinit_2 this _decryptedExtension _encryptedExtension)
  this)



