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
;; package org.allbinary.logic.communication.http.file.upload

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/io/IOException.rkt"
  "../../../../../../../org/apache/commons/fileupload/FileUpload.rkt")
(lazy-require ["../../../../../../../org/apache/commons/fileupload/servlet/ServletRequestContext.rkt" (ServletRequestContext.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/apache/commons/fileupload/FileUpload.rkt"))

(define AbFileUpload%
  (class FileUpload%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.AbFileUpload")
    (define/override (jm_getItemIterator_1 _request)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getItemIterator_1 (ServletRequestContext.jnew_1 _request))))))))
(define (AbFileUpload.jclassValue) AbFileUpload%)
(JR.registerType "AbFileUpload" AbFileUpload%)

(define (AbFileUpload.jinit_1 this _fileItemFactory)
  (JR.superInit this 'jsuper_1 _fileItemFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (AbFileUpload.jnew_1 _fileItemFactory)
  (define this (new AbFileUpload% [jclass "AbFileUpload"]))
  (AbFileUpload.jinit_1 this _fileItemFactory)
  this)



