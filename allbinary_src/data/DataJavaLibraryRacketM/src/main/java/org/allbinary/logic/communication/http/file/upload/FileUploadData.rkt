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
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define FileUploadData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.FileUploadData")
    (field [f_FILE JR.null])
    (field [f_UPLOAD_TO_FILE_PATH JR.null])
    (field [f_FILE_DATA JR.null])))
(define (FileUploadData.jclassValue) FileUploadData%)
(JR.registerType "FileUploadData" FileUploadData%)

(define FileUploadData.jcell_instance 'jnone)
(define (FileUploadData.jstatic_instance)
  (when (eq? FileUploadData.jcell_instance 'jnone) (set! FileUploadData.jcell_instance (FileUploadData.jnew_0)))
  FileUploadData.jcell_instance)
(define (FileUploadData.jsetstatic_instance value) (set! FileUploadData.jcell_instance value))

(define (FileUploadData.jinit_0 this)
    (set-field! f_FILE this "download_file_permissions.xml")
    (set-field! f_UPLOAD_TO_FILE_PATH this "FILE_UPLOAD_UPLOAD_TO_FILE_PATH")
    (set-field! f_FILE_DATA this "FILE_UPLOAD_FILE_DATA")
  (void))
(define (FileUploadData.jnew_0)
  (define this (new FileUploadData% [jclass "FileUploadData"]))
  (FileUploadData.jinit_0 this)
  this)

(define (FileUploadData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileUploadData.jstatic_instance)))))



