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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/DataInputStream.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AbFileInputStream.rkt" (AbFileInputStream.jnew_1)])
(provide (all-defined-out))

(define LineReader%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.LineReader")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_fileName JR.null])
    (field [f_string JR.null])
    (field [f_index 0])
    (field [f_idFile JR.null])
    (field [f_idData JR.null])
    (define/public (jm_hasNext_0)
    (let ([_nextIndex JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "hasNext" _e)
            (begin
                (void))
            (jreturn #f)))])
            (set! _nextIndex (JR.indexOf (JR.get-field f_string this) (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)) (JR.get-field f_index this)))
            (when (= _nextIndex (JR.i32 (- 1)))
                (begin
                (jreturn #f)))
            (jreturn #t)))))
    (define/public (jm_next_0)
    (let ([_nextIndex JR.null][_temp JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "next" _e)
            (begin
                (void))
            (raise _e)))])
            (set! _nextIndex (JR.indexOf (JR.get-field f_string this) (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)) (JR.get-field f_index this)))
            (when (= _nextIndex (JR.i32 (- 1)))
                (begin
                (raise (JR.newException "Exception" "next() should have been called first"))))
            (set! _temp (JR.substring (JR.get-field f_string this) (JR.get-field f_index this) _nextIndex))
            (JR.set-field! f_index this (JR.i32 (+ _nextIndex 1)))
            (jreturn _temp)))))))
(define (LineReader.jclassValue) LineReader%)
(JR.registerType "LineReader" LineReader%)

(define (LineReader.jinit_1 this _fileName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (set-field! f_index this 0)
    
    
    (let ([_bytes JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "File: " _fileName) this "LineReader" _e)
            (begin
                (void))))])
            (set! _bytes (JR.newTypedArray #\B 0 100000))
            (JR.set-field! f_fileName this _fileName)
            (JR.set-field! f_idFile this (AbFileInputStream.jnew_1 _fileName))
            (JR.send (JR.get-field f_idFile this) jm_read_1 _bytes)
            (JR.set-field! f_string this (JR.copyString _bytes))))))
(define (LineReader.jnew_1 _fileName)
  (define this (new LineReader% [jclass "LineReader"]))
  (LineReader.jinit_1 this _fileName)
  this)



