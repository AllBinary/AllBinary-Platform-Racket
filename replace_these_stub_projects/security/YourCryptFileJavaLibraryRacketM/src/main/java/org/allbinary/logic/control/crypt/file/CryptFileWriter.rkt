#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.control.crypt.file

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CryptFileWriter%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.crypt.file.CryptFileWriter")
    (define/public (jm_write_2 _fileAbPath _document)
    (let ()
      (let/ec jreturn (void))))))
(define (CryptFileWriter.jclassValue) CryptFileWriter%)
(JR.registerType "CryptFileWriter" CryptFileWriter%)

(define (CryptFileWriter.jinit_2 this _decryptedExtension _encryptedExtension)
    (let ()
      (let/ec jreturn (void))))
(define (CryptFileWriter.jnew_2 _decryptedExtension _encryptedExtension)
  (define this (new CryptFileWriter% [jclass "CryptFileWriter"]))
  (CryptFileWriter.jinit_2 this _decryptedExtension _encryptedExtension)
  this)



