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

(define NameSpaceRequestParamData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.NameSpaceRequestParamData")))
(define (NameSpaceRequestParamData.jclassValue) NameSpaceRequestParamData%)
(JR.registerType "NameSpaceRequestParamData" NameSpaceRequestParamData%)

(define NameSpaceRequestParamData.jcell_NAME 'jnone)
(define (NameSpaceRequestParamData.jstatic_NAME)
  (when (eq? NameSpaceRequestParamData.jcell_NAME 'jnone) (set! NameSpaceRequestParamData.jcell_NAME "NAMESPACE_REQUESTDATA_NAME"))
  NameSpaceRequestParamData.jcell_NAME)
(define (NameSpaceRequestParamData.jsetstatic_NAME value) (set! NameSpaceRequestParamData.jcell_NAME value))

(define NameSpaceRequestParamData.jcell_VALUE 'jnone)
(define (NameSpaceRequestParamData.jstatic_VALUE)
  (when (eq? NameSpaceRequestParamData.jcell_VALUE 'jnone) (set! NameSpaceRequestParamData.jcell_VALUE "INPUT_VALUE"))
  NameSpaceRequestParamData.jcell_VALUE)
(define (NameSpaceRequestParamData.jsetstatic_VALUE value) (set! NameSpaceRequestParamData.jcell_VALUE value))

(define NameSpaceRequestParamData.jcell_PROPERTIES 'jnone)
(define (NameSpaceRequestParamData.jstatic_PROPERTIES)
  (when (eq? NameSpaceRequestParamData.jcell_PROPERTIES 'jnone) (set! NameSpaceRequestParamData.jcell_PROPERTIES "_PROPERTIES_"))
  NameSpaceRequestParamData.jcell_PROPERTIES)
(define (NameSpaceRequestParamData.jsetstatic_PROPERTIES value) (set! NameSpaceRequestParamData.jcell_PROPERTIES value))

(define NameSpaceRequestParamData.jcell_SEP 'jnone)
(define (NameSpaceRequestParamData.jstatic_SEP)
  (when (eq? NameSpaceRequestParamData.jcell_SEP 'jnone) (set! NameSpaceRequestParamData.jcell_SEP "_DOT_"))
  NameSpaceRequestParamData.jcell_SEP)
(define (NameSpaceRequestParamData.jsetstatic_SEP value) (set! NameSpaceRequestParamData.jcell_SEP value))

(define NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR 'jnone)
(define (NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR)
  (when (eq? NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR 'jnone) (set! NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR "_PROPDOT_"))
  NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR)
(define (NameSpaceRequestParamData.jsetstatic_PROPERTIESSEPARATOR value) (set! NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR value))

(define NameSpaceRequestParamData.jcell_DOCUMENT 'jnone)
(define (NameSpaceRequestParamData.jstatic_DOCUMENT)
  (when (eq? NameSpaceRequestParamData.jcell_DOCUMENT 'jnone) (set! NameSpaceRequestParamData.jcell_DOCUMENT "NAMESPACE_REQUESTDATA_DOCUMENT"))
  NameSpaceRequestParamData.jcell_DOCUMENT)
(define (NameSpaceRequestParamData.jsetstatic_DOCUMENT value) (set! NameSpaceRequestParamData.jcell_DOCUMENT value))

(define (NameSpaceRequestParamData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NameSpaceRequestParamData.jnew_0)
  (define this (new NameSpaceRequestParamData% [jclass "NameSpaceRequestParamData"]))
  (NameSpaceRequestParamData.jinit_0 this)
  this)



