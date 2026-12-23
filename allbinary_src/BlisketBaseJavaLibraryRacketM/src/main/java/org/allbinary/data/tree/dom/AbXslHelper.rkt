#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt")
(lazy-require ["./XslHelper.rkt" (XslHelper.jm_getInstance_0)])
(provide (all-defined-out))

(define AbXslHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.AbXslHelper")
    (define/public (jm_translate_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_xsltFilePath _xmlFilePath)
    (let ([_outputStream JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (jreturn (JR.toString (JR.send (XslHelper.jm_getInstance_0) jm_translate_3 (StreamSource.jnew_1 _xsltFilePath) (StreamSource.jnew_1 _xmlFilePath) (StreamResult.jnew_1 _outputStream)))))))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "AbFile") (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_xslFile _xmlFile)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_translate_2 (JR.send _xslFile jm_getAbsolutePath_0) (JR.send _xmlFile jm_getAbsolutePath_0)))))) jp1 jp2)]
        [else
         ((lambda (_xslPath _xmlPath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_translate_2 (JR.send _xslPath jm_getPath_0) (JR.send _xmlPath jm_getPath_0)))))) jp1 jp2)]))))
(define (AbXslHelper.jclassValue) AbXslHelper%)
(JR.registerType "AbXslHelper" AbXslHelper%)

(define AbXslHelper.jcell_instance 'jnone)
(define (AbXslHelper.jstatic_instance)
  (when (eq? AbXslHelper.jcell_instance 'jnone) (set! AbXslHelper.jcell_instance (AbXslHelper.jnew_0)))
  AbXslHelper.jcell_instance)
(define (AbXslHelper.jsetstatic_instance value) (set! AbXslHelper.jcell_instance value))

(define (AbXslHelper.jinit_0 this)
  (void))
(define (AbXslHelper.jnew_0)
  (define this (new AbXslHelper% [jclass "AbXslHelper"]))
  (AbXslHelper.jinit_0 this)
  this)

(define (AbXslHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbXslHelper.jstatic_instance)))))



