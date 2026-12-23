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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../org/allbinary/media/image/io/ImageIOInterface.rkt"
  "../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/ImageOutputData.rkt" (ImageOutputData.jstatic_SAVE_PATH)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/number/LongUtil.rkt" (LongUtil.jm_fillIn_1)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/media/MediaDataFactory.rkt" (MediaDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/ImagePersistanceUtil.rkt" (ImagePersistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./CapturedBufferedImagesCacheSingleton.rkt" (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/media/image/io/ImageIOInterface.rkt"))

(define CapturedImageInputOutput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.CapturedImageInputOutput")
    (field [f_logUtil JR.null])
    (define/public (jm_save_1 _frame)
    (let ([_commonStrings JR.null][_capturedBufferedImageCacheable JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _capturedBufferedImageCacheable (JR.send (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) jm_get_1 _frame))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Saving: " (JR.send _capturedBufferedImageCacheable jm_toString_0)) this (JR.get-field f_SAVE _commonStrings))
        (JR.send this jm_save_2 (JR.send _capturedBufferedImageCacheable jm_getBufferedImage_0) _frame))))
    (define/public (jm_save_2 _bufferedImage _frame)
    (let ([_commonStrings JR.null][_imageUtil JR.null][_filePathStringBuffer JR.null][_filePath JR.null][_imagePersistanceUtil JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _imageUtil (ImageUtil.jm_getInstance_0))
        (set! _filePathStringBuffer (StringMaker.jnew_0))
        (JR.send _filePathStringBuffer jm_append_1 (ImageOutputData.jstatic_SAVE_PATH))
        (JR.send _filePathStringBuffer jm_append_1 (LongUtil.jm_fillIn_1 (JR.str _frame)))
        (JR.send _filePathStringBuffer jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
        (set! _filePath (JR.send _filePathStringBuffer jm_toString_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Image File Path: " _filePath) (JR.send _imageUtil jm_toString_1 _bufferedImage)) this (JR.get-field f_SAVE _commonStrings))
        (set! _imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
        (JR.send _imagePersistanceUtil jm_saveWithImageIO_2 _filePath _bufferedImage))))))
(define (CapturedImageInputOutput.jclassValue) CapturedImageInputOutput%)
(JR.registerType "CapturedImageInputOutput" CapturedImageInputOutput%)

(define (CapturedImageInputOutput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (CapturedImageInputOutput.jnew_0)
  (define this (new CapturedImageInputOutput% [jclass "CapturedImageInputOutput"]))
  (CapturedImageInputOutput.jinit_0 this)
  this)



