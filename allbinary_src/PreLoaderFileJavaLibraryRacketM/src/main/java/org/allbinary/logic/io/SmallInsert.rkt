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
  "../../../../java/io/DataOutputStream.rkt"
  "../../../../java/io/FileOutputStream.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileSystem.rkt" (AbFileSystem.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define SmallInsert%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.SmallInsert")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_fileName JR.null])
    (field [f_string JR.null])
    (define/public (jm_atBeginning_1 _text)
    (let ([_idFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insertAtBeginning" _e)))
            (jreturn #f)))])
            (set! _idFile (FileOutputStream.jnew_1 (JR.get-field f_fileName this)))
            (set! _idOutData (DataOutputStream.jnew_1 _idFile))
            (JR.send _idOutData jm_writeBytes_1 (JR.concat _text (JR.get-field f_string this)))
            (jreturn #t)))))
    (define/public (jm_after_2 _text _after)
    (let ([_index JR.null][_start JR.null][_end JR.null][_idFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "after" _e)))
            (jreturn #f)))])
            (set! _index (JR.indexOf (JR.get-field f_string this) _after))
            (when (< _index 0)
                (begin
                (JR.println (JR.concat (JR.concat (JR.concat "No such start: " _after) " in: ") (JR.get-field f_string this)))
                (jreturn #f)))
            (set! _index (JR.i32 (+ _index (string-length _after))))
            (set! _start (JR.substring (JR.get-field f_string this) 0 _index))
            (set! _end (JR.substring (JR.get-field f_string this) (JR.i32 (+ _index 1)) (string-length (JR.get-field f_string this))))
            (set! _idFile (FileOutputStream.jnew_1 (JR.get-field f_fileName this)))
            (set! _idOutData (DataOutputStream.jnew_1 _idFile))
            (JR.send _idOutData jm_writeBytes_1 (JR.concat (JR.concat _start _text) _end))
            (JR.send _idOutData jm_close_0)
            (JR.send _idFile jm_close_0)
            (jreturn #t)))))
    (define/public (jm_atEnd_1 _text)
    (let ([_idFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insertAtEnd" _e)))
            (jreturn #f)))])
            (set! _idFile (FileOutputStream.jnew_1 (JR.get-field f_fileName this)))
            (set! _idOutData (DataOutputStream.jnew_1 _idFile))
            (JR.send _idOutData jm_writeBytes_1 (JR.concat (JR.get-field f_string this) _text))
            (jreturn #t)))))))
(define (SmallInsert.jclassValue) SmallInsert%)
(JR.registerType "SmallInsert" SmallInsert%)

(define (SmallInsert.jinit_1 this _fileName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileName this _fileName)
        (JR.set-field! f_string this (JR.send (AbFileSystem.jm_getInstance_0) jm_readAsString_1 _fileName)))))
(define (SmallInsert.jnew_1 _fileName)
  (define this (new SmallInsert% [jclass "SmallInsert"]))
  (SmallInsert.jinit_1 this _fileName)
  this)



