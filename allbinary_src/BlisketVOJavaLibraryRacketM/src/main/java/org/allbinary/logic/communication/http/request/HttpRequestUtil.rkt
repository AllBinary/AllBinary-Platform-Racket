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
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(provide (all-defined-out))

(define HttpRequestUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.HttpRequestUtil")
    (define/public (jm_getLastSeparatorIndex_1 _requestPath)
    (let ([_beginIndex JR.null])
      (let/ec jreturn
        (set! _beginIndex (JR.lastIndexOf _requestPath (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
        (when (< _beginIndex 0)
            (begin
            (set! _beginIndex (JR.lastIndexOf _requestPath "\\"))))
        (jreturn _beginIndex))))
    (define/public (jm_generateFileName_1 _requestPath)
    (let ([_beginIndex JR.null])
      (let/ec jreturn
        (set! _beginIndex (JR.send this jm_getLastSeparatorIndex_1 _requestPath))
        (if (< _beginIndex 0)
            (begin
            (jreturn _requestPath))
            (begin
            (jreturn (JR.substring _requestPath (JR.i32 (+ _beginIndex 1)))))))))))
(define (HttpRequestUtil.jclassValue) HttpRequestUtil%)
(JR.registerType "HttpRequestUtil" HttpRequestUtil%)

(define HttpRequestUtil.jcell_instance 'jnone)
(define (HttpRequestUtil.jstatic_instance)
  (when (eq? HttpRequestUtil.jcell_instance 'jnone) (set! HttpRequestUtil.jcell_instance (HttpRequestUtil.jnew_0)))
  HttpRequestUtil.jcell_instance)
(define (HttpRequestUtil.jsetstatic_instance value) (set! HttpRequestUtil.jcell_instance value))

(define (HttpRequestUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (HttpRequestUtil.jnew_0)
  (define this (new HttpRequestUtil% [jclass "HttpRequestUtil"]))
  (HttpRequestUtil.jinit_0 this)
  this)

(define (HttpRequestUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HttpRequestUtil.jstatic_instance)))))



