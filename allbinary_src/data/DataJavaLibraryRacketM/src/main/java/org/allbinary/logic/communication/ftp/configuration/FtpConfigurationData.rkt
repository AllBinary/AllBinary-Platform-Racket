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
;; package org.allbinary.logic.communication.ftp.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define FtpConfigurationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData")))
(define (FtpConfigurationData.jclassValue) FtpConfigurationData%)
(JR.registerType "FtpConfigurationData" FtpConfigurationData%)

(define FtpConfigurationData.jcell_NAME 'jnone)
(define (FtpConfigurationData.jstatic_NAME)
  (when (eq? FtpConfigurationData.jcell_NAME 'jnone) (set! FtpConfigurationData.jcell_NAME "FTP_NAME"))
  FtpConfigurationData.jcell_NAME)
(define (FtpConfigurationData.jsetstatic_NAME value) (set! FtpConfigurationData.jcell_NAME value))

(define FtpConfigurationData.jcell_SERVER 'jnone)
(define (FtpConfigurationData.jstatic_SERVER)
  (when (eq? FtpConfigurationData.jcell_SERVER 'jnone) (set! FtpConfigurationData.jcell_SERVER "FTP_SERVER"))
  FtpConfigurationData.jcell_SERVER)
(define (FtpConfigurationData.jsetstatic_SERVER value) (set! FtpConfigurationData.jcell_SERVER value))

(define FtpConfigurationData.jcell_PATH 'jnone)
(define (FtpConfigurationData.jstatic_PATH)
  (when (eq? FtpConfigurationData.jcell_PATH 'jnone) (set! FtpConfigurationData.jcell_PATH "FTP_PATH"))
  FtpConfigurationData.jcell_PATH)
(define (FtpConfigurationData.jsetstatic_PATH value) (set! FtpConfigurationData.jcell_PATH value))

(define FtpConfigurationData.jcell_USERNAME 'jnone)
(define (FtpConfigurationData.jstatic_USERNAME)
  (when (eq? FtpConfigurationData.jcell_USERNAME 'jnone) (set! FtpConfigurationData.jcell_USERNAME "FTP_USERNAME"))
  FtpConfigurationData.jcell_USERNAME)
(define (FtpConfigurationData.jsetstatic_USERNAME value) (set! FtpConfigurationData.jcell_USERNAME value))

(define FtpConfigurationData.jcell_PASSWORD 'jnone)
(define (FtpConfigurationData.jstatic_PASSWORD)
  (when (eq? FtpConfigurationData.jcell_PASSWORD 'jnone) (set! FtpConfigurationData.jcell_PASSWORD "FTP_PASSWORD"))
  FtpConfigurationData.jcell_PASSWORD)
(define (FtpConfigurationData.jsetstatic_PASSWORD value) (set! FtpConfigurationData.jcell_PASSWORD value))

(define (FtpConfigurationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (FtpConfigurationData.jnew_0)
  (define this (new FtpConfigurationData% [jclass "FtpConfigurationData"]))
  (FtpConfigurationData.jinit_0 this)
  this)



