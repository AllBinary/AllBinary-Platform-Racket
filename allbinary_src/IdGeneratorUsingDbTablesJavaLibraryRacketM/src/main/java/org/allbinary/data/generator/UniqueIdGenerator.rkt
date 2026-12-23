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
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/data/tables/generator/IdGeneratorEntityFactory.rkt" (IdGeneratorEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./IdGeneratorInterface.rkt"))

(define UniqueIdGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.generator.UniqueIdGenerator")
    (field [f_logUtil JR.null])
    (field [f_idGeneratorEntity JR.null])
    (field [f_name JR.null])
    (define/public (jm_initialize_1 _value)
    (let ([_vector JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "initialize" _e)))))])
            (set! _vector (BasicArrayListD.jnew_0))
            (JR.send _vector jm_add_1 (JR.get-field f_name this))
            (JR.send _vector jm_add_1 (JR.toString (Long.jm_valueOf_1 _value)))
            (JR.send (JR.get-field f_idGeneratorEntity this) jm_insert_1 _vector)))))
    (define/public (jm_setFile_2 _filePathName _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getNext_0)
    (let ([_idLong JR.null][_newValue JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_IDLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getNext" _e)))
            (jreturn "Error")))])
            (set! _idLong (JR.send (JR.get-field f_idGeneratorEntity this) jm_get_1 (JR.get-field f_name this)))
            (set! _newValue (Long.jm_valueOf_1 (JR.i32 (+ (JR.i64 (JR.toIntegral _idLong)) 1))))
            (JR.send (JR.get-field f_idGeneratorEntity this) jm_update_2 (JR.get-field f_name this) _newValue)
            (jreturn (JR.str _idLong))))))))
(define (UniqueIdGenerator.jclassValue) UniqueIdGenerator%)
(JR.registerType "UniqueIdGenerator" UniqueIdGenerator%)

(define UniqueIdGenerator.jcell_EXT 'jnone)
(define (UniqueIdGenerator.jstatic_EXT)
  (when (eq? UniqueIdGenerator.jcell_EXT 'jnone) (set! UniqueIdGenerator.jcell_EXT ".unq"))
  UniqueIdGenerator.jcell_EXT)
(define (UniqueIdGenerator.jsetstatic_EXT value) (set! UniqueIdGenerator.jcell_EXT value))

(define (UniqueIdGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_idGeneratorEntity this (IdGeneratorEntityFactory.jm_getInstance_0)))))
(define (UniqueIdGenerator.jnew_0)
  (define this (new UniqueIdGenerator% [jclass "UniqueIdGenerator"]))
  (UniqueIdGenerator.jinit_0 this)
  this)



