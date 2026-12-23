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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Graphics.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../java/awt/Color.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../org/allbinary/media/image/io/ImageIOInterface.rkt"
  "../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/ImageOutputData.rkt" (ImageOutputData.jstatic_SAVE_PATH)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/number/LongUtil.rkt" (LongUtil.jm_fillIn_1)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/media/MediaDataFactory.rkt" (MediaDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/ImagePersistanceUtil.rkt" (ImagePersistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/cache/BufferedImageInfoFactory.rkt" (BufferedImageInfoFactory.jm_getInstance_3)])
(lazy-require ["../../../../../../org/allbinary/media/image/cache/BufferedImagePoolSingleton.rkt" (BufferedImagePoolSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AllMotionRectanglesResultsCacheSingleton.rkt" (AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0)])
(lazy-require ["./ConsolidatedMotionRectanglesResultsCacheSingleton.rkt" (ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0)])
(lazy-require ["./ConstrainedMotionRectanglesResultsCacheSingleton.rkt" (ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/media/image/io/ImageIOInterface.rkt"))

(define MotionRectanglesImageInputOutput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput")
    (field [f_logUtil JR.null])
    (field [f_NUMBER_OF_IMAGES 0])
    (define/public (jm_save_1 _frame)
    (let ([_commonStrings JR.null][_motionRectanglesResultsFrameCacheable JR.null][_motionRectangles JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _motionRectanglesResultsFrameCacheable (JR.send (AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0) jm_get_1 _frame))
        (if (not (JR.null? _motionRectanglesResultsFrameCacheable))
            (begin
            (set! _motionRectangles (JR.send _motionRectanglesResultsFrameCacheable jm_getMotionRectangles_0))
            (JR.send this jm_save_2 _motionRectangles _frame)
            (set! _motionRectanglesResultsFrameCacheable (JR.send (ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0) jm_get_1 _frame))
            (set! _motionRectangles (JR.send _motionRectanglesResultsFrameCacheable jm_getMotionRectangles_0))
            (JR.send this jm_save_2 _motionRectangles _frame)
            (set! _motionRectanglesResultsFrameCacheable (JR.send (ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0) jm_get_1 _frame))
            (set! _motionRectangles (JR.send _motionRectanglesResultsFrameCacheable jm_getMotionRectangles_0))
            (JR.send this jm_save_2 _motionRectangles _frame))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No Motion Rectangle Results for Frame: " (JR.str _frame)) this (JR.get-field f_SAVE _commonStrings)))))))
    (define/public (jm_save_2 _motionRectangles _frame)
    (let ([_commonStrings JR.null][_filePathStringBuffer JR.null][_filePathStringBuffer1 JR.null][_filePathStringBuffer2 JR.null][_filePathStringBuffer3 JR.null][_bufferedImageCacheables JR.null][_imageComparisonInfo JR.null][_originalBufferedImage JR.null][_bufferedImageInfo JR.null][_poolInterface JR.null][_index JR.null][_bufferedImageGraphicsArray JR.null][_rectangelList JR.null][_size JR.null][_motionRectangle JR.null][_rectangle JR.null][_index2 JR.null][_imagePersistanceUtil JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _filePathStringBuffer (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer jm_append_1 (ImageOutputData.jstatic_SAVE_PATH))
        (JR.send _filePathStringBuffer jm_append_1 (LongUtil.jm_fillIn_1 (JR.str _frame)))
        (JR.send _filePathStringBuffer jm_append_1 "_")
        (JR.send _filePathStringBuffer jm_append_1 (JR.send _motionRectangles jm_getName_0))
        (set! _filePathStringBuffer1 (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer1 jm_append_1 (JR.send _filePathStringBuffer jm_toString_0))
        (JR.send _filePathStringBuffer1 jm_append_1 "_1")
        (JR.send _filePathStringBuffer1 jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
        (set! _filePathStringBuffer2 (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer2 jm_append_1 (JR.send _filePathStringBuffer jm_toString_0))
        (JR.send _filePathStringBuffer2 jm_append_1 "_2")
        (JR.send _filePathStringBuffer2 jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
        (set! _filePathStringBuffer3 (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer3 jm_append_1 (JR.send _filePathStringBuffer jm_toString_0))
        (JR.send _filePathStringBuffer3 jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Motion Image File Path 1: " (JR.send _filePathStringBuffer1 jm_toString_0)) this (JR.get-field f_SAVE _commonStrings))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Motion Image File Path 2: " (JR.send _filePathStringBuffer2 jm_toString_0)) this (JR.get-field f_SAVE _commonStrings))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Motion Image File Path 2: " (JR.send _filePathStringBuffer3 jm_toString_0)) this (JR.get-field f_SAVE _commonStrings))
        (set! _bufferedImageCacheables (JR.newArray JR.null (JR.get-field f_NUMBER_OF_IMAGES this)))
        (set! _imageComparisonInfo (JR.send _motionRectangles jm_getImageComparisonResult_0))
        (set! _originalBufferedImage (vector-ref (JR.send _imageComparisonInfo jm_getBufferedImages_0) 0))
        (set! _bufferedImageInfo (BufferedImageInfoFactory.jm_getInstance_3 (JR.get-field f_imageWidth _imageComparisonInfo) (JR.get-field f_imageHeight _imageComparisonInfo) (JR.send _originalBufferedImage jm_getType_0)))
        (set! _poolInterface (BufferedImagePoolSingleton.jm_getInstance_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_NUMBER_OF_IMAGES this))
                (let/ec jcontinue
            (vector-set! _bufferedImageCacheables _index (JR.send _poolInterface jm_remove_1 _bufferedImageInfo)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.send (vector-ref _bufferedImageCacheables 0) jm_getBufferedImage_0) jm_setData_1 (JR.send (vector-ref (JR.send _imageComparisonInfo jm_getBufferedImages_0) 1) jm_getData_0))
        (when (> (JR.get-field f_NUMBER_OF_IMAGES this) 1)
            (begin
            (JR.send (JR.send (vector-ref _bufferedImageCacheables 1) jm_getBufferedImage_0) jm_setData_1 (JR.send (vector-ref (JR.send _imageComparisonInfo jm_getBufferedImages_0) 1) jm_getData_0))))
        (set! _bufferedImageGraphicsArray JR.null)
        (set! _bufferedImageGraphicsArray (JR.newArray JR.null (JR.get-field f_NUMBER_OF_IMAGES this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_NUMBER_OF_IMAGES this))
                (let/ec jcontinue
            (vector-set! _bufferedImageGraphicsArray _index (JR.send (JR.send (vector-ref _bufferedImageCacheables _index) jm_getBufferedImage_0) jm_getGraphics_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _rectangelList (JR.send _motionRectangles jm_getVector_0))
        (set! _size (JR.send _rectangelList jm_size_0))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 _size)
                (let/ec jcontinue
            (set! _motionRectangle (JR.send _rectangelList jm_get_1 _index2))
            (set! _rectangle (JR.send _motionRectangle jm_getRectangle_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_NUMBER_OF_IMAGES this))
                    (let/ec jcontinue
                (JR.send (vector-ref _bufferedImageGraphicsArray _index) jm_setColor_1 (Color.jstatic_ORANGE))
                (JR.send (vector-ref _bufferedImageGraphicsArray _index) jm_drawRect_4 (JR.get-field f_x _rectangle) (JR.get-field f_y _rectangle) (JR.get-field f_width _rectangle) (JR.get-field f_height _rectangle)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (set! _imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
        (when (> (JR.get-field f_NUMBER_OF_IMAGES this) 1)
            (begin
            (JR.send _imagePersistanceUtil jm_saveWithImageIO_2 (JR.send _filePathStringBuffer1 jm_toString_0) (JR.send (vector-ref _bufferedImageCacheables 1) jm_getBufferedImage_0))))
        (JR.send _imagePersistanceUtil jm_saveWithImageIO_2 (JR.send _filePathStringBuffer2 jm_toString_0) (JR.send (vector-ref _bufferedImageCacheables 0) jm_getBufferedImage_0))
        (when (> (JR.get-field f_NUMBER_OF_IMAGES this) 2)
            (begin
            (JR.send _imagePersistanceUtil jm_saveWithImageIO_2 (JR.send _filePathStringBuffer3 jm_toString_0) (JR.send (vector-ref _bufferedImageCacheables 2) jm_getBufferedImage_0)))))))))
(define (MotionRectanglesImageInputOutput.jclassValue) MotionRectanglesImageInputOutput%)
(JR.registerType "MotionRectanglesImageInputOutput" MotionRectanglesImageInputOutput%)

(define (MotionRectanglesImageInputOutput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_NUMBER_OF_IMAGES this 1)
    (let ()
      (let/ec jreturn (void))))
(define (MotionRectanglesImageInputOutput.jnew_0)
  (define this (new MotionRectanglesImageInputOutput% [jclass "MotionRectanglesImageInputOutput"]))
  (MotionRectanglesImageInputOutput.jinit_0 this)
  this)



