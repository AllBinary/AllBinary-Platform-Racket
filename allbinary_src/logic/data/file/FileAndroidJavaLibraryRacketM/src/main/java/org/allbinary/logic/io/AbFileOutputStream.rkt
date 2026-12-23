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
  "../../../../java/io/FileNotFoundException.rkt"
  "../../../../java/io/FileOutputStream.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/io/OutputStream.rkt"
  "../../../../java/nio/channels/FileChannel.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileNativeUtil.rkt" (AbFileNativeUtil.jm_get_1)])
(provide (all-defined-out))

(define AbFileOutputStream%
  (class OutputStream%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.AbFileOutputStream")
    (field [f_fileOutputStream JR.null])
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileOutputStream this) jm_close_0))))
    (define/public (jm_getChannel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fileOutputStream this) jm_getChannel_0)))))
    (define/override (jm_write_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (JR.arrayOf? jp1 #\B)))
         ((lambda (_buffer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileOutputStream this) jm_write_1 _buffer)))) jp1)]
        [else
         ((lambda (_b)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileOutputStream this) jm_write_1 _b)))) jp1)]))
    (define/override (jm_write_3 _buffer _offset _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fileOutputStream this) jm_write_3 _buffer _offset _count))))))
(define (AbFileOutputStream.jclassValue) AbFileOutputStream%)
(JR.registerType "AbFileOutputStream" AbFileOutputStream%)

(define (AbFileOutputStream.jinit_1 this _fileOutputStream)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileOutputStream this _fileOutputStream))))
(define (AbFileOutputStream.jnew_1 _fileOutputStream)
  (define this (new AbFileOutputStream% [jclass "AbFileOutputStream"]))
  (AbFileOutputStream.jinit_1 this _fileOutputStream)
  this)

(define (AbFileOutputStream.jm_createFromAbFile_1 _file)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 (AbFileNativeUtil.jm_get_1 _file)))))))

(define (AbFileOutputStream.jm_createFromAbFileAppend_2 _file _append)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 (JR.send _file jm_getPath_0)))))))

(define (AbFileOutputStream.jm_createFromFilePath_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 _name))))))

(define (AbFileOutputStream.jm_createFromFilePathAppend_2 _name _append)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 _name))))))



