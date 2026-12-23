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
;; package org.allbinary.logic.communication.http.file.upload.media

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../java/util/Set.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/media/MediaData.rkt" (MediaData.jm_toHashMap_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/media/MediaIOUtil.rkt" (MediaIOUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/media/MediaTypeData.rkt" (MediaTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define UploadMediaSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_readerFileTypesHashMap JR.null])
    (field [f_writerFileTypesHashMap JR.null])
    (define/public (jm_isReaderSupported_1 _mediaFileType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_readerFileTypesHashMap this) jm_containsKey_1 _mediaFileType)))))
    (define/public (jm_isWriterSupported_1 _mediaFileType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_readerFileTypesHashMap this) jm_containsKey_1 _mediaFileType)))))
    (define/public (jm_isSupported_1 _mediaFileType)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send this jm_isReaderSupported_1 _mediaFileType) (JR.send this jm_isWriterSupported_1 _mediaFileType))))))
    (define/public (jm_isMedia_2 _mediaFileType _aMediaType)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send this jm_isReaderMedia_2 _mediaFileType _aMediaType) (JR.send this jm_isWriterMedia_2 _mediaFileType _aMediaType))))))
    (define/public (jm_isReaderMedia_2 _mediaFileType _aMediaType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isMedia_3 _mediaFileType _aMediaType (JR.get-field f_readerFileTypesHashMap this))))))
    (define/public (jm_isWriterMedia_2 _mediaFileType _aMediaType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isMedia_3 _mediaFileType _aMediaType (JR.get-field f_writerFileTypesHashMap this))))))
    (define/public (jm_isMedia_3 _mediaFileType _aMediaType _hashMap)
    (let ([_mediaType JR.null])
      (let/ec jreturn
        (if (JR.send _hashMap jm_containsKey_1 _mediaFileType)
            (begin
            (set! _mediaType (JR.send _hashMap jm_get_1 _mediaFileType))
            (if (eq? (JR.compareTo _mediaType _aMediaType) 0)
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (begin
            (jreturn #f))))))))
(define (UploadMediaSingleton.jclassValue) UploadMediaSingleton%)
(JR.registerType "UploadMediaSingleton" UploadMediaSingleton%)

(define UploadMediaSingleton.jcell_uploadMedia 'jnone)
(define (UploadMediaSingleton.jstatic_uploadMedia)
  (when (eq? UploadMediaSingleton.jcell_uploadMedia 'jnone) (set! UploadMediaSingleton.jcell_uploadMedia JR.null))
  UploadMediaSingleton.jcell_uploadMedia)
(define (UploadMediaSingleton.jsetstatic_uploadMedia value) (set! UploadMediaSingleton.jcell_uploadMedia value))

(define (UploadMediaSingleton.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ([_hashMap JR.null][_set JR.null][_mediaDataNameArray JR.null][_size JR.null][_mediaDataName JR.null][_mediaData JR.null][_index JR.null][_mediaIOUtil JR.null][_RESIZABLE_MEDIA JR.null][_readerFileTypes JR.null][_writerFileTypes JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (JR.set-field! f_readerFileTypesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.set-field! f_writerFileTypesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _hashMap (MediaData.jm_toHashMap_0))
        (set! _set (JR.send _hashMap jm_keySet_0))
        (set! _mediaDataNameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _mediaDataNameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _mediaDataName (vector-ref _mediaDataNameArray _index))
            (set! _mediaData (JR.send _hashMap jm_get_1 _mediaDataName))
            (JR.send (JR.get-field f_readerFileTypesHashMap this) jm_put_2 (JR.send _mediaData jm_getName_0) (JR.send _mediaData jm_getType_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _mediaIOUtil (MediaIOUtil.jm_getInstance_0))
        (set! _RESIZABLE_MEDIA (JR.get-field f_RESIZABLE_MEDIA (MediaTypeData.jm_getInstance_0)))
        (set! _readerFileTypes (JR.send _mediaIOUtil jm_getReaderFormatNames_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _readerFileTypes))
                (let/ec jcontinue
            (JR.send (JR.get-field f_readerFileTypesHashMap this) jm_put_2 (vector-ref _readerFileTypes _index) _RESIZABLE_MEDIA))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _writerFileTypes (JR.send _mediaIOUtil jm_getWriterFormatNames_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _writerFileTypes))
                (let/ec jcontinue
            (JR.send (JR.get-field f_writerFileTypesHashMap this) jm_put_2 (vector-ref _writerFileTypes _index) _RESIZABLE_MEDIA))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Supported Media Readers: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_readerFileTypesHashMap this) jm_toString_0))
            (JR.send _stringBuffer jm_append_1 " Writers: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_writerFileTypesHashMap this) jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (UploadMediaSingleton.jnew_0)
  (define this (new UploadMediaSingleton% [jclass "UploadMediaSingleton"]))
  (UploadMediaSingleton.jinit_0 this)
  this)

(define (UploadMediaSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (UploadMediaSingleton.jstatic_uploadMedia))
            (begin
            (set! UploadMediaSingleton.jcell_uploadMedia (UploadMediaSingleton.jnew_0))))
        (jreturn (UploadMediaSingleton.jstatic_uploadMedia)))))



