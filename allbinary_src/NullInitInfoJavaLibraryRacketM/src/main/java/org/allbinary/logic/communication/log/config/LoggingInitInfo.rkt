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
;; package org.allbinary.logic.communication.log.config

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define LoggingInitInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.LoggingInitInfo")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (jreturn #t)))))
    (define/public (jm_getNumberOfLogConfigs_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (LoggingInitInfo.jstatic_logConfigInfoList) jm_size_0)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn "Error")))])
            (jreturn JR.null)))))))
(define (LoggingInitInfo.jclassValue) LoggingInitInfo%)
(JR.registerType "LoggingInitInfo" LoggingInitInfo%)

(define LoggingInitInfo.jcell_logConfigInfoList 'jnone)
(define (LoggingInitInfo.jstatic_logConfigInfoList)
  (when (eq? LoggingInitInfo.jcell_logConfigInfoList 'jnone) (set! LoggingInitInfo.jcell_logConfigInfoList JR.null))
  LoggingInitInfo.jcell_logConfigInfoList)
(define (LoggingInitInfo.jsetstatic_logConfigInfoList value) (set! LoggingInitInfo.jcell_logConfigInfoList value))

(define LoggingInitInfo.jcell_hasRead 'jnone)
(define (LoggingInitInfo.jstatic_hasRead)
  (when (eq? LoggingInitInfo.jcell_hasRead 'jnone) (set! LoggingInitInfo.jcell_hasRead #f))
  LoggingInitInfo.jcell_hasRead)
(define (LoggingInitInfo.jsetstatic_hasRead value) (set! LoggingInitInfo.jcell_hasRead value))

(define (LoggingInitInfo.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LoggingInitInfo.jnew_0)
  (define this (new LoggingInitInfo% [jclass "LoggingInitInfo"]))
  (LoggingInitInfo.jinit_0 this)
  this)

(define (LoggingInitInfo.jm_write_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! LoggingInitInfo.jcell_hasRead #f)))))

(define (LoggingInitInfo.jm_read_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (void)))))

(define (LoggingInitInfo.jm_setHasRead_1 _value)
    (let ()
      (let/ec jreturn
        (set! LoggingInitInfo.jcell_hasRead _value))))

(define (LoggingInitInfo.jm_updateIfNeeded_0)
    (let ()
      (let/ec jreturn
        (when (not (LoggingInitInfo.jstatic_hasRead))
            (begin
            (LoggingInitInfo.jm_read_0)
            (set! LoggingInitInfo.jcell_hasRead #t)
            (when (JR.null? (LoggingInitInfo.jstatic_logConfigInfoList))
                (begin
                (raise (JR.newException "Exception" "Read Failed")))))))))

(define (LoggingInitInfo.jm_set_1 _logConfigInfoList)
    (let ()
      (let/ec jreturn
        (set! LoggingInitInfo.jcell_logConfigInfoList _logConfigInfoList))))

(define (LoggingInitInfo.jm_get_0)
    (let ()
      (let/ec jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (jreturn (LoggingInitInfo.jstatic_logConfigInfoList)))))

(define (LoggingInitInfo.jm_getTypeList_0)
    (let ([_allLogTypeVector JR.null][_size JR.null][_logConfigInfo JR.null][_logTypeVector JR.null][_index JR.null])
      (let/ec jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (set! _allLogTypeVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send (LoggingInitInfo.jstatic_logConfigInfoList) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _logConfigInfo (vector-ref (JR.get-field f_objectArray (LoggingInitInfo.jstatic_logConfigInfoList)) _index))
            (set! _logTypeVector (JR.send _logConfigInfo jm_getTypeVector_0))
            (when (JR.send _logConfigInfo jm_isEnabled_0)
                (begin
                (JR.send _allLogTypeVector jm_addAllList_1 _logTypeVector))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _allLogTypeVector))))



