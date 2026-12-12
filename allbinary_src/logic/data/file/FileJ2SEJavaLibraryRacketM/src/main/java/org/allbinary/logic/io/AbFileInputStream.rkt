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
  "../../../../java/io/File.rkt"
  "../../../../java/io/FileInputStream.rkt"
  "../../../../java/io/FileNotFoundException.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileNativeUtil.rkt" (AbFileNativeUtil.jm_get_1)])
(provide (all-defined-out))

(define AbFileInputStream%
  (class FileInputStream%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.AbFileInputStream")))
(define (AbFileInputStream.jclassValue) AbFileInputStream%)
(JR.registerType "AbFileInputStream" AbFileInputStream%)

(define (AbFileInputStream.jinit_1 this _name)
  (JR.superInit this 'jsuper_1 _name)
    (let ()
      (let/ec jreturn
        (void))))
(define (AbFileInputStream.jnew_1 _name)
  (define this (new AbFileInputStream% [jclass "AbFileInputStream"]))
  (AbFileInputStream.jinit_1 this _name)
  this)

(define (AbFileInputStream.jm_createFromAbFile_1 _file)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileInputStream.jnew_1 (JR.send (AbFileNativeUtil.jm_get_1 _file) jm_getPath_0))))))

(define (AbFileInputStream.jm_createFromFile_1 _file)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileInputStream.jnew_1 (JR.send _file jm_getPath_0))))))



