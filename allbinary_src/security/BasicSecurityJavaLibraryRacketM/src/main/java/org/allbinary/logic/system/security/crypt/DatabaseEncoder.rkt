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
;; package org.allbinary.logic.system.security.crypt

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Byte.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4 PreLogUtil.jm_putSE_4)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/tokens/Tokenizer.rkt" (Tokenizer.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define DatabaseEncoder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.crypt.DatabaseEncoder")))
(define (DatabaseEncoder.jclassValue) DatabaseEncoder%)
(JR.registerType "DatabaseEncoder" DatabaseEncoder%)

(define (DatabaseEncoder.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DatabaseEncoder.jnew_0)
  (define this (new DatabaseEncoder% [jclass "DatabaseEncoder"]))
  (DatabaseEncoder.jinit_0 this)
  this)

(define (DatabaseEncoder.jm_encode_1 _value)
    (let ([_array JR.null][_stringBuffer JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION _commonStrings) "DatabaseEncoder" "decode" _e)
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))])
            (set! _array _value)
            (set! _stringBuffer (StringMaker.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _array))
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 (JR.str (vector-ref _array _index)))
                (when (< _index (JR.i32 (- (JR.length _array) 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))

(define (DatabaseEncoder.jm_decode_1 _value)
    (let ([_tokenizer JR.null][_vector JR.null][_size JR.null][_decode JR.null][_byteOfData JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putSE_4 (JR.get-field f_EXCEPTION _commonStrings) "DatabaseEncoder" "decode" _e)
            (jreturn (JR.get-field f_NULL_BYTE_ARRAY (NullUtil.jm_getInstance_0)))))])
            (set! _tokenizer (Tokenizer.jnew_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))))
            (set! _vector (JR.send _tokenizer jm_getTokensFromString_2 _value (BasicArrayListD.jnew_0)))
            (set! _size (JR.send _vector jm_size_0))
            (set! _decode (JR.newTypedArray #\B 0 _size))
            (set! _byteOfData JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _byteOfData (vector-ref (JR.get-field f_objectArray _vector) _index))
                (vector-set! _decode _index (Byte.jm_parseByte_1 _byteOfData)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _decode)))))



