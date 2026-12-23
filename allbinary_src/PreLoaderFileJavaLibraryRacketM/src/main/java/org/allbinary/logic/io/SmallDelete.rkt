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
  "../../../../java/io/FileOutputStream.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileSystem.rkt" (AbFileSystem.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define SmallDelete%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.SmallDelete")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_fileName JR.null])
    (field [f_string JR.null])
    (define/public (jm_deleteAtStart_2 _start _end)
    (let ([_beginIndex JR.null][_endIndex JR.null][_text JR.null][_idFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "deleteAtStart" _e)))
            (jreturn #f)))])
            (set! _beginIndex 0)
            (set! _endIndex 0)
            (set! _beginIndex (JR.indexOf (JR.get-field f_string this) _start))
            (set! _endIndex (JR.indexOf (JR.get-field f_string this) _end))
            (when (and (and (and (and (> _endIndex _beginIndex) (>= _beginIndex 0)) (>= _endIndex 0)) (< _beginIndex 10)) (< _endIndex 525))
                (begin
                (set! _text (JR.substring (JR.get-field f_string this) _endIndex (string-length (JR.get-field f_string this))))
                (set! _idFile (FileOutputStream.jnew_1 (JR.get-field f_fileName this)))
                (set! _idOutData (DataOutputStream.jnew_1 _idFile))
                (JR.send _idOutData jm_writeBytes_1 _text)
                (jreturn #t)))
            (jreturn #f)))))
    (define/public (jm_deleteBetween_3 _start _end _newText)
    (let ([_beginIndex JR.null][_endIndex JR.null][_newStart JR.null][_text JR.null][_idFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "deleteAtStart" _e)))
            (jreturn #f)))])
            (set! _beginIndex 0)
            (set! _endIndex 0)
            (set! _beginIndex (JR.indexOf (JR.get-field f_string this) _start))
            (set! _endIndex (JR.indexOf (JR.get-field f_string this) _end))
            (when (and (and (and (and (> _endIndex _beginIndex) (>= _beginIndex 0)) (>= _endIndex 0)) (< _beginIndex 50)) (< _endIndex 425))
                (begin
                (set! _newStart (JR.substring (JR.get-field f_string this) 0 _beginIndex))
                (set! _text (JR.substring (JR.get-field f_string this) (JR.i32 (+ _endIndex (string-length _end))) (string-length (JR.get-field f_string this))))
                (set! _idFile (FileOutputStream.jnew_1 (JR.get-field f_fileName this)))
                (set! _idOutData (DataOutputStream.jnew_1 _idFile))
                (JR.send _idOutData jm_writeBytes_1 (JR.concat (JR.concat _newStart _newText) _text))
                (jreturn #t)))
            (jreturn #f)))))))
(define (SmallDelete.jclassValue) SmallDelete%)
(JR.registerType "SmallDelete" SmallDelete%)

(define (SmallDelete.jinit_1 this _fileName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileName this _fileName)
        (JR.set-field! f_string this (JR.send (AbFileSystem.jm_getInstance_0) jm_readAsString_1 _fileName)))))
(define (SmallDelete.jnew_1 _fileName)
  (define this (new SmallDelete% [jclass "SmallDelete"]))
  (SmallDelete.jinit_1 this _fileName)
  this)



