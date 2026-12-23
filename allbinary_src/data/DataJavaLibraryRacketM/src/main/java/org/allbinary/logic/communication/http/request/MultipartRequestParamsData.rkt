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

(define MultipartRequestParamsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.MultipartRequestParamsData")))
(define (MultipartRequestParamsData.jclassValue) MultipartRequestParamsData%)
(JR.registerType "MultipartRequestParamsData" MultipartRequestParamsData%)

(define MultipartRequestParamsData.jcell_HASHMAP 'jnone)
(define (MultipartRequestParamsData.jstatic_HASHMAP)
  (when (eq? MultipartRequestParamsData.jcell_HASHMAP 'jnone) (set! MultipartRequestParamsData.jcell_HASHMAP "MULTIPART_REQUEST_HASHMAP"))
  MultipartRequestParamsData.jcell_HASHMAP)
(define (MultipartRequestParamsData.jsetstatic_HASHMAP value) (set! MultipartRequestParamsData.jcell_HASHMAP value))

(define (MultipartRequestParamsData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MultipartRequestParamsData.jnew_0)
  (define this (new MultipartRequestParamsData% [jclass "MultipartRequestParamsData"]))
  (MultipartRequestParamsData.jinit_0 this)
  this)



