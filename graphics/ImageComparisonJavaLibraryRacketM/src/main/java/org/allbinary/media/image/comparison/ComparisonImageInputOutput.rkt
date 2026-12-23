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
;; package org.allbinary.media.image.comparison

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../org/allbinary/media/image/io/ImageIOInterface.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/ImageOutputData.rkt" (ImageOutputData.jstatic_SAVE_PATH)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/number/LongUtil.rkt" (LongUtil.jm_fillIn_1)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/media/MediaDataFactory.rkt" (MediaDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/image/ImagePersistanceUtil.rkt" (ImagePersistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageComparisonResultCacheSingleton.rkt" (ImageComparisonResultCacheSingleton.jm_getInstance_0)])
(lazy-require ["./ChangedPixelsUtil.rkt" (ChangedPixelsUtil.jm_generateBufferedImageChacheables_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/image/io/ImageIOInterface.rkt"))

(define ComparisonImageInputOutput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ComparisonImageInputOutput")
    (field [f_logUtil JR.null])
    (define/public (jm_save_1 _frame)
    (let ([_commonStrings JR.null][_imageComparisonResultFrameCacheable JR.null][_imageComparisonResult JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (if (> _frame 0)
            (begin
            (set! _imageComparisonResultFrameCacheable (JR.send (ImageComparisonResultCacheSingleton.jm_getInstance_0) jm_get_1 _frame))
            (if (not (JR.null? _imageComparisonResultFrameCacheable))
                (begin
                (set! _imageComparisonResult (JR.send _imageComparisonResultFrameCacheable jm_getImageComparisonResult_0))
                (JR.send this jm_save_2 _imageComparisonResult (JR.send _imageComparisonResultFrameCacheable jm_getFrame_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Comparison Results Not Available for Output: " (JR.str _frame)) this (JR.get-field f_SAVE _commonStrings)))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No Comparison Results: for first frame: " (JR.str _frame)) this (JR.get-field f_SAVE _commonStrings)))))))
    (define/public (jm_save_2 _imageComparisonResult _frame)
    (let ([_commonStrings JR.null][_filePathStringBuffer JR.null][_filePathStringBuffer1 JR.null][_filePath1 JR.null][_filePathStringBuffer2 JR.null][_filePath2 JR.null][_bufferedImageCacheables JR.null][_bufferedImageArray JR.null][_imagePersistanceUtil JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _filePathStringBuffer (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer jm_append_1 (ImageOutputData.jstatic_SAVE_PATH))
        (JR.send _filePathStringBuffer jm_append_1 (LongUtil.jm_fillIn_1 (JR.str _frame)))
        (JR.send _filePathStringBuffer jm_append_1 (ComparisonImageInputOutput.jstatic_ROOT_NAME))
        (set! _filePathStringBuffer1 (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer1 jm_append_1 (JR.send _filePathStringBuffer jm_toString_0))
        (JR.send _filePathStringBuffer1 jm_append_1 "_1")
        (JR.send _filePathStringBuffer1 jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
        (set! _filePath1 (JR.send _filePathStringBuffer1 jm_toString_0))
        (set! _filePathStringBuffer2 (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer2 jm_append_1 (JR.send _filePathStringBuffer jm_toString_0))
        (JR.send _filePathStringBuffer2 jm_append_1 "_2")
        (JR.send _filePathStringBuffer2 jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
        (set! _filePath2 (JR.send _filePathStringBuffer2 jm_toString_0))
        (set! _bufferedImageCacheables (ChangedPixelsUtil.jm_generateBufferedImageChacheables_1 _imageComparisonResult))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Comparison Image File Path 1: " _filePath1) this (JR.get-field f_SAVE _commonStrings))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Comparison Image File Path 2: " _filePath2) this (JR.get-field f_SAVE _commonStrings))
        (set! _bufferedImageArray (JR.newArray JR.null 2))
        (vector-set! _bufferedImageArray 0 (JR.send (vector-ref _bufferedImageCacheables 0) jm_getBufferedImage_0))
        (vector-set! _bufferedImageArray 1 (JR.send (vector-ref _bufferedImageCacheables 1) jm_getBufferedImage_0))
        (set! _imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
        (JR.send _imagePersistanceUtil jm_saveWithImageIO_2 _filePath1 (vector-ref _bufferedImageArray 0))
        (JR.send _imagePersistanceUtil jm_saveWithImageIO_2 _filePath2 (vector-ref _bufferedImageArray 1)))))))
(define (ComparisonImageInputOutput.jclassValue) ComparisonImageInputOutput%)
(JR.registerType "ComparisonImageInputOutput" ComparisonImageInputOutput%)

(define ComparisonImageInputOutput.jcell_ROOT_NAME 'jnone)
(define (ComparisonImageInputOutput.jstatic_ROOT_NAME)
  (when (eq? ComparisonImageInputOutput.jcell_ROOT_NAME 'jnone) (set! ComparisonImageInputOutput.jcell_ROOT_NAME "_Changed_"))
  ComparisonImageInputOutput.jcell_ROOT_NAME)
(define (ComparisonImageInputOutput.jsetstatic_ROOT_NAME value) (set! ComparisonImageInputOutput.jcell_ROOT_NAME value))

(define (ComparisonImageInputOutput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ComparisonImageInputOutput.jnew_0)
  (define this (new ComparisonImageInputOutput% [jclass "ComparisonImageInputOutput"]))
  (ComparisonImageInputOutput.jinit_0 this)
  this)



