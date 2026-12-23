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
;; package org.allbinary.logic.communication.http.request

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AbeHttpRequestInfoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData")
    (field [f_HTTP_USER_AGENT JR.null])
    (field [f_REMOTE_ADDRESS JR.null])
    (field [f_REMOTE_HOST JR.null])
    (field [f_REMOTE_HOST_BY_ADDRESS JR.null])
    (field [f_REMOTE_PORT JR.null])
    (field [f_REQUEST_FILE_PATH JR.null])))
(define (AbeHttpRequestInfoData.jclassValue) AbeHttpRequestInfoData%)
(JR.registerType "AbeHttpRequestInfoData" AbeHttpRequestInfoData%)

(define AbeHttpRequestInfoData.jcell_instance 'jnone)
(define (AbeHttpRequestInfoData.jstatic_instance)
  (when (eq? AbeHttpRequestInfoData.jcell_instance 'jnone) (set! AbeHttpRequestInfoData.jcell_instance (AbeHttpRequestInfoData.jnew_0)))
  AbeHttpRequestInfoData.jcell_instance)
(define (AbeHttpRequestInfoData.jsetstatic_instance value) (set! AbeHttpRequestInfoData.jcell_instance value))

(define (AbeHttpRequestInfoData.jinit_0 this)
    (set-field! f_HTTP_USER_AGENT this "HTTP_USER_AGENT")
    (set-field! f_REMOTE_ADDRESS this "REMOTE_ADDRESS")
    (set-field! f_REMOTE_HOST this "REMOTE_HOST")
    (set-field! f_REMOTE_HOST_BY_ADDRESS this "REMOTE_HOST_BY_ADDRESS")
    (set-field! f_REMOTE_PORT this "REMOTE_PORT")
    (set-field! f_REQUEST_FILE_PATH this "REQUEST_FILE_PATH")
    (let ()
      (let/ec jreturn (void))))
(define (AbeHttpRequestInfoData.jnew_0)
  (define this (new AbeHttpRequestInfoData% [jclass "AbeHttpRequestInfoData"]))
  (AbeHttpRequestInfoData.jinit_0 this)
  this)

(define (AbeHttpRequestInfoData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbeHttpRequestInfoData.jstatic_instance)))))



