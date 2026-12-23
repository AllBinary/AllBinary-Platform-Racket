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
;; package org.allbinary.data.generator

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/lang/Long.rkt"
  "./IdGeneratorInterface.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/AbDataInputStream.rkt" (AbDataInputStream.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/io/AbDataOutputStream.rkt" (AbDataOutputStream.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/AbFileOutputStream.rkt" (AbFileOutputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./IdGeneratorInterface.rkt"))

(define UniqueIdGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.generator.UniqueIdGenerator")
    (field [f_logUtil JR.null])
    (field [f_newFile JR.null])
    (field [f_id 0])
    (define/public (jm_initialize_1 _value)
    (let ([_idData JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "initialize" _e)))))])
            (JR.send (JR.get-field f_newFile this) jm_createNewFile_0)
            (set! _idData (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 (JR.get-field f_newFile this)))
            (JR.send _idData jm_writeLong_1 _value)))))
    (define/public (jm_setFile_2 _filePathName _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newFile this (AbFile.jm_createAbFile_1 _filePathName)))))
    (define/public (jm_getNext_0)
    (let ([_idData JR.null][_idOutData JR.null][_idFile JR.null][_idOutFile JR.null][_idLong JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _idData JR.null)
        (set! _idOutData JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getNext" _e)))
            (jreturn "Error")))])
            (set! _idFile (AbFileInputStream.jm_createFromAbFile_1 (JR.get-field f_newFile this)))
            (set! _idData (AbDataInputStream.jnew_1 _idFile))
            (JR.set-field! f_id this (JR.send _idData jm_readLong_0))
            (set! _idOutFile (AbFileOutputStream.jm_createFromAbFile_1 (JR.get-field f_newFile this)))
            (set! _idOutData (AbDataOutputStream.jnew_1 _idOutFile))
            (JR.send _idOutData jm_writeLong_1 (JR.i64 (+ (JR.get-field f_id this) 1)))
            (set! _idLong (JR.get-field f_id this))
            (jreturn (JR.str _idLong))))
            (lambda ()
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _idData)
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _idOutData))))))))
(define (UniqueIdGenerator.jclassValue) UniqueIdGenerator%)
(JR.registerType "UniqueIdGenerator" UniqueIdGenerator%)

(define UniqueIdGenerator.jcell_EXT 'jnone)
(define (UniqueIdGenerator.jstatic_EXT)
  (when (eq? UniqueIdGenerator.jcell_EXT 'jnone) (set! UniqueIdGenerator.jcell_EXT ".unq"))
  UniqueIdGenerator.jcell_EXT)
(define (UniqueIdGenerator.jsetstatic_EXT value) (set! UniqueIdGenerator.jcell_EXT value))

(define (UniqueIdGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_id this 0)
    (let ()
      (let/ec jreturn (void))))
(define (UniqueIdGenerator.jnew_0)
  (define this (new UniqueIdGenerator% [jclass "UniqueIdGenerator"]))
  (UniqueIdGenerator.jinit_0 this)
  this)



