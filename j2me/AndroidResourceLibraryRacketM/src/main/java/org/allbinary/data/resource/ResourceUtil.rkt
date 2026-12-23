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
;; package org.allbinary.data.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/debug/DebugFactory.rkt" (DebugFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/debug/NoDebug.rkt" (NoDebug.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(provide (all-defined-out))

;Android
(define ResourceUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.resource.ResourceUtil")
    (field [f_logUtil JR.null])
    (field [f_context JR.null])
    (field [f_resources JR.null])
    (field [f_hashMap JR.null])
    (define/public (jm_setLoadingPaths_2 _path _ext)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NOT_IMPLEMENTED (CommonStrings.jm_getInstance_0)) this "setLoadingPaths"))))
    (define/public (jm_getContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_context this)))))
    (define/public (jm_setContextFromActivity_1 _activity)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_context this _activity))))
    (define/public (jm_setContext_1 _aContext)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_context this _aContext))))
    (define/public (jm_getResourceId_1 _resource)
    (let ([_value JR.null])
      (let/ec jreturn
        (set! _value (JR.send (JR.get-field f_hashMap this) jm_get_1 _resource))
        (when (not (eq? (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (begin
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _resource) jm_append_1 (JR.get-field f_COLON (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.str _value)) jm_toString_0) this "getResourceId")))
        (jreturn _value))))
    (define/public (jm_addResource_2 _resource _value)
    (let ()
      (let/ec jreturn
        (when (not (eq? (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (begin
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _resource) jm_append_1 (JR.get-field f_COLON (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.str _value)) jm_toString_0) this "addResource")
            (when (JR.send this jm_containsDuplicate_2 _resource _value)
                (begin
                (ForcedLogUtil.jm_log_2 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Found Duplicate Resource: ") jm_append_1 _resource) jm_toString_0) this)))))
        (JR.send (JR.get-field f_hashMap this) jm_put_2 _resource _value))))
    (define/public (jm_containsDuplicate_2 _resource _value)
    (let ([_objectArray JR.null][_integer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _objectArray (JR.send (HashtableUtil.jm_getInstance_0) jm_getKeysAsArray_1 (JR.get-field f_hashMap this)))
        (begin
            (set! _index (JR.length _objectArray))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _integer (JR.send (JR.get-field f_hashMap this) jm_get_1 (vector-ref _objectArray _index)))
            (when (not (eq? _resource (vector-ref _objectArray _index)))
                (begin
                (when (not (eq? _value _integer))
                    (begin
                    (when (eq? (JR.i32 (JR.toIntegral _value)) (JR.i32 (JR.toIntegral _integer)))
                        (begin
                        (jreturn #t)))))))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_setResources_1 _resources)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Resource Loader: ") jm_append_1 (JR.javaClass _resources)) jm_toString_0) this "setResources")
        (JR.set-field! f_resources this _resources))))
    (define/public (jm_getResourceAsStream_1 _resource)
    (let ([_integer JR.null][_id JR.null][_resources JR.null][_inputStream JR.null])
      (let/ec jreturn
        (set! _integer (JR.send (JR.get-field f_hashMap this) jm_get_1 _resource))
        (set! _id (JR.i32 (JR.toIntegral _integer)))
        (set! _resources (JR.get-field f_resources this))
        (set! _inputStream (JR.send _resources jm_openRawResource_1 _id))
        (when (not (JR.null? _inputStream))
            (begin
            (jreturn _inputStream)))
        (jreturn _inputStream))))))
(define (ResourceUtil.jclassValue) ResourceUtil%)
(JR.registerType "ResourceUtil" ResourceUtil%)

(define ResourceUtil.jcell_instance 'jnone)
(define (ResourceUtil.jstatic_instance)
  (when (eq? ResourceUtil.jcell_instance 'jnone) (set! ResourceUtil.jcell_instance (ResourceUtil.jnew_0)))
  ResourceUtil.jcell_instance)
(define (ResourceUtil.jsetstatic_instance value) (set! ResourceUtil.jcell_instance value))

(define (ResourceUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_context this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (set-field! f_resources this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (set-field! f_hashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (let ()
      (let/ec jreturn (void))))
(define (ResourceUtil.jnew_0)
  (define this (new ResourceUtil% [jclass "ResourceUtil"]))
  (ResourceUtil.jinit_0 this)
  this)

(define (ResourceUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ResourceUtil.jstatic_instance)))))



