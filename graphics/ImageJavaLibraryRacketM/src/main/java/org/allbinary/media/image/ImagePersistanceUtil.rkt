#lang racket/base
;; 
;; To change this license header, choose License Headers in Project Properties. 
;; To change this template file, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/util/Iterator.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/AbFileOutputStream.rkt" (AbFileOutputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/apache/batik/ext/awt/image/codec/png/PNGImageWriter.rkt" (PNGImageWriter.jnew_0)])
(provide (all-defined-out))

(define ImagePersistanceUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImagePersistanceUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_saveWithBatik_2 _file _bufferedImage)
    (let ([_batikPNGImageWriter JR.null][_fileOutputStream JR.null])
      (let/ec jreturn
        (set! _batikPNGImageWriter (PNGImageWriter.jnew_0))
        (set! _fileOutputStream (AbFileOutputStream.jm_createFromAbFile_1 _file))
        (dynamic-wind void (lambda () (begin
            (JR.send _batikPNGImageWriter jm_writeImage_2 _bufferedImage _fileOutputStream)))
            (lambda ()
            (JR.send _fileOutputStream jm_flush_0)
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _fileOutputStream)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Wrote Image: " (JR.send _file jm_getAbsolutePath_0)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this))))))
    (define/public (jm_saveWithImageIO_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (JR.namedInstance? jp2 "BufferedImage"))
         ((lambda (_filePath _bufferedImage)
    (let ()
      (let/ec jreturn
        (JR.send this jm_saveWithImageIO_2 (File.jnew_1 _filePath) _bufferedImage)))) jp1 jp2)]
        [else
         ((lambda (_file _bufferedImage)
    (let ([_writer JR.null][_ios JR.null][_iter JR.null][_iwp JR.null])
      (let/ec jreturn
        (set! _writer JR.null)
        (set! _ios JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)) _e)))])
            (set! _iter (ImageIO.jm_getImageWritersByFormatName_1 "jpeg"))
            (when (not (JR.send _iter jm_hasNext_0))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Unable to save image to jpeg file type." this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))
                (jreturn (void))))
            (set! _writer (JR.send _iter jm_next_0))
            (set! _ios (ImageIO.jm_createImageOutputStream_1 _file))
            (JR.send _writer jm_setOutput_1 _ios)
            (set! _iwp (JR.send _writer jm_getDefaultWriteParam_0))
            (JR.send _iwp jm_setCompressionMode_1 (ImageWriteParam.jstatic_MODE_EXPLICIT))
            (JR.send _iwp jm_setCompressionQuality_1 (JR.f32 0.95))
            (JR.send _writer jm_write_3 JR.null (IIOImage.jnew_3 _bufferedImage JR.null JR.null) _iwp)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Wrote Image: " (JR.send _file jm_getAbsolutePath_0)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))))
            (lambda ()
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)) _e2)))])
                (when (not (JR.null? _ios))
                    (begin
                    (JR.send _ios jm_flush_0)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) _ios (JR.get-field f_CLOSE (JR.get-field f_commonStrings this)) _e)))])
                        (when (not (JR.null? _ios))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _ios jm_toString_0) _ios (JR.get-field f_CLOSE (JR.get-field f_commonStrings this)))
                            (JR.send _ios jm_close_0))))))
                (when (not (JR.null? _writer))
                    (begin
                    (JR.send _writer jm_dispose_0))))))))) jp1 jp2)]))))
(define (ImagePersistanceUtil.jclassValue) ImagePersistanceUtil%)
(JR.registerType "ImagePersistanceUtil" ImagePersistanceUtil%)

(define ImagePersistanceUtil.jcell_instance 'jnone)
(define (ImagePersistanceUtil.jstatic_instance)
  (when (eq? ImagePersistanceUtil.jcell_instance 'jnone) (set! ImagePersistanceUtil.jcell_instance (ImagePersistanceUtil.jnew_0)))
  ImagePersistanceUtil.jcell_instance)
(define (ImagePersistanceUtil.jsetstatic_instance value) (set! ImagePersistanceUtil.jcell_instance value))

(define (ImagePersistanceUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (ImagePersistanceUtil.jnew_0)
  (define this (new ImagePersistanceUtil% [jclass "ImagePersistanceUtil"]))
  (ImagePersistanceUtil.jinit_0 this)
  this)

(define (ImagePersistanceUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImagePersistanceUtil.jstatic_instance)))))



