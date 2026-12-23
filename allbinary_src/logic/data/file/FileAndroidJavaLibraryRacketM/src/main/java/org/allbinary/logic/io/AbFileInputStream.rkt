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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/FileInputStream.rkt"
  "../../../../java/io/FileNotFoundException.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../java/nio/channels/FileChannel.rkt")
(provide (all-defined-out))

(define AbFileInputStream%
  (class InputStream%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.AbFileInputStream")
    (field [f_fileInputStream JR.null])
    (define/override (jm_mark_1 _readlimit)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileInputStream this) jm_mark_1 _readlimit))))
    (define/override (jm_markSupported_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_markSupported_0)))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileInputStream this) jm_reset_0))))
    (define/override (jm_available_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_available_0)))))
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileInputStream this) jm_close_0))))
    (define/public (jm_getChannel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_getChannel_0)))))
    (define/override (jm_read_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_read_0)))))
    (define/override (jm_read_1 _b)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_read_1 _b)))))
    (define/override (jm_read_3 _buffer _offset _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_read_3 _buffer _offset _count)))))
    (define/override (jm_skip_1 _n)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileInputStream this) jm_skip_1 _n)))))))
(define (AbFileInputStream.jclassValue) AbFileInputStream%)
(JR.registerType "AbFileInputStream" AbFileInputStream%)

(define (AbFileInputStream.jinit_1 this _fileInputStream)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileInputStream this _fileInputStream))))
(define (AbFileInputStream.jnew_1 _fileInputStream)
  (define this (new AbFileInputStream% [jclass "AbFileInputStream"]))
  (AbFileInputStream.jinit_1 this _fileInputStream)
  this)



