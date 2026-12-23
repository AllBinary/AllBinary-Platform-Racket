#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.media

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/awt/image/RenderedImage.rkt"
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./ImageIOUtil.rkt" (ImageIOUtil.jm_read_1 ImageIOUtil.jm_write_3)])
(provide (all-defined-out))

;import com.sun.imageio.plugins.common.ImageUtil;
(define MediaUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.media.MediaUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_saveImageFile_6 _originalImageFile _newImageFileName _category _mediaData _newWidth _newHeight)
    (let ([_bufferedImage JR.null][_hashMap JR.null][_imageFile JR.null][_imageUtil JR.null][_newBufferedImage JR.null][_isWritten JR.null][_commonLabels JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (when (or (JR.null? _originalImageFile) (not (JR.send _originalImageFile jm_isFile_0)))
            (begin
            (raise (JR.newException "Exception" "Original Image File Does Not Exist."))))
        (set! _bufferedImage (ImageIOUtil.jm_read_1 _originalImageFile))
        (when (JR.null? _bufferedImage)
            (begin
            (raise (JR.newException "Exception" "Unable to find ImageReader for this file."))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _hashMap (JR.send this jm_getImageBufferPropertyHashMap_1 _bufferedImage))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Image Properties: " (JR.send _hashMap jm_toString_0)) this "saveImageFile()")))
        (set! _imageFile (AbFile.jm_createAbFile_1 (JR.concat _category _newImageFileName)))
        (JR.send _imageFile jm_createNewFile_0)
        (set! _imageUtil (ImageUtil.jm_getInstance_0))
        (set! _newBufferedImage (JR.send _imageUtil jm_createBufferedImageForSave_3 _bufferedImage _newWidth _newHeight))
        (set! _isWritten (ImageIOUtil.jm_write_3 _newBufferedImage (JR.send _mediaData jm_getName_0) _imageFile))
        (when (not _isWritten)
            (begin
            (raise (JR.newException "Exception" "Unable to write."))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonLabels (CommonLabels.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Get Path: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _originalImageFile jm_getPath_0))
            (JR.send _stringBuffer jm_append_1 "\nNewImageFileName: ")
            (JR.send _stringBuffer jm_append_1 _newImageFileName)
            (JR.send _stringBuffer jm_append_1 "\nCategory: ")
            (JR.send _stringBuffer jm_append_1 _category)
            (JR.send _stringBuffer jm_append_1 "\nSave File Type: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _mediaData jm_getName_0))
            (JR.send (JR.send _stringBuffer jm_append_1 "\nNew") jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels))
            (JR.send _stringBuffer jm_appendint_1 _newWidth)
            (JR.send (JR.send _stringBuffer jm_append_1 "\nNew") jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels))
            (JR.send _stringBuffer jm_appendint_1 _newHeight)
            (JR.send _stringBuffer jm_append_1 "\nFile Length: ")
            (JR.send _stringBuffer jm_appendlong_1 (JR.valueCall _originalImageFile 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 "\nNew File Length: ")
            (JR.send _stringBuffer jm_appendlong_1 (JR.valueCall _imageFile 'jm_length_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "saveImageFile()"))))))))
(define (MediaUtil.jclassValue) MediaUtil%)
(JR.registerType "MediaUtil" MediaUtil%)

(define MediaUtil.jcell_instance 'jnone)
(define (MediaUtil.jstatic_instance)
  (when (eq? MediaUtil.jcell_instance 'jnone) (set! MediaUtil.jcell_instance (MediaUtil.jnew_0)))
  MediaUtil.jcell_instance)
(define (MediaUtil.jsetstatic_instance value) (set! MediaUtil.jcell_instance value))

(define (MediaUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (MediaUtil.jnew_0)
  (define this (new MediaUtil% [jclass "MediaUtil"]))
  (MediaUtil.jinit_0 this)
  this)

(define (MediaUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MediaUtil.jstatic_instance)))))

(define (MediaUtil.jm_getImageBufferPropertyHashMap_1 _bufferedImage)
    (let ([_hashMap JR.null][_propertyStringArray JR.null][_propertyObject JR.null][_index JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _propertyStringArray (JR.send _bufferedImage jm_getPropertyNames_0))
        (when (not (JR.null? _propertyStringArray))
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _propertyStringArray))
                    (let/ec jcontinue
                (set! _propertyObject (JR.send _bufferedImage jm_getProperty_1 (vector-ref _propertyStringArray _index)))
                (JR.send _hashMap jm_put_2 (vector-ref _propertyStringArray _index) (JR.toString _propertyObject)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _hashMap))))



