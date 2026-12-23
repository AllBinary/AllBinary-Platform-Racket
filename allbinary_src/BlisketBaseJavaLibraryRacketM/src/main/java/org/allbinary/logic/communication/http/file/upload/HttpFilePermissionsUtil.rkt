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
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(provide (all-defined-out))

(define HttpFilePermissionsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.HttpFilePermissionsUtil")
    (define/public (jm_create_1 _path)
    (let ([_file JR.null])
      (let/ec jreturn
        (set! _file (AbFile.jm_createAbFileFromAbPath_1 _path))
        (when (not (JR.send _file jm_isFile_0))
            (begin
            (JR.send _file jm_createNewFile_0))))))))
(define (HttpFilePermissionsUtil.jclassValue) HttpFilePermissionsUtil%)
(JR.registerType "HttpFilePermissionsUtil" HttpFilePermissionsUtil%)

(define HttpFilePermissionsUtil.jcell_instance 'jnone)
(define (HttpFilePermissionsUtil.jstatic_instance)
  (when (eq? HttpFilePermissionsUtil.jcell_instance 'jnone) (set! HttpFilePermissionsUtil.jcell_instance (HttpFilePermissionsUtil.jnew_0)))
  HttpFilePermissionsUtil.jcell_instance)
(define (HttpFilePermissionsUtil.jsetstatic_instance value) (set! HttpFilePermissionsUtil.jcell_instance value))

(define (HttpFilePermissionsUtil.jinit_0 this)
  (void))
(define (HttpFilePermissionsUtil.jnew_0)
  (define this (new HttpFilePermissionsUtil% [jclass "HttpFilePermissionsUtil"]))
  (HttpFilePermissionsUtil.jinit_0 this)
  this)

(define (HttpFilePermissionsUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HttpFilePermissionsUtil.jstatic_instance)))))



