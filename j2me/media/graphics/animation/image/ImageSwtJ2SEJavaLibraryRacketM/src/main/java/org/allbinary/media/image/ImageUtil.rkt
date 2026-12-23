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
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/eclipse/swt/SWT.rkt" (SWT.jstatic_NONE SWT.jstatic_ON SWT.jstatic_HIGH)])
(lazy-require ["../../../../org/eclipse/swt/widgets/Canvas.rkt" (Canvas.jnew_2)])
(lazy-require ["../../../../org/eclipse/swt/graphics/GC.rkt" (GC.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/eclipse/swt/events/PaintListener.rkt" (PaintListener.jnew_0 PaintListener.jclassValue)])
(lazy-require ["../../../../org/eclipse/swt/graphics/Transform.rkt" (Transform.jnew_1)])
(lazy-require ["../../../../org/microemu/app/BareMain.rkt" (BareMain.jstatic_shell)])
(lazy-require ["../../../../org/eclipse/swt/graphics/Image.rkt" (Image.jnew_3)])
(provide (all-defined-out))

(define ImageUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_IIOIMAGE_POOL_NAME JR.null])
    (field [f_CREATE_BUFFERED_IMAGE JR.null])
    (define/public (jm_create_2 _width _height)
    (let ([_display JR.null])
      (let/ec jreturn
        (set! _display (JR.send (BareMain.jstatic_shell) jm_getDisplay_0))
        (jreturn (Image.jnew_3 _display _width _height)))))
    (define/public (jm_createBufferedImage_3 _bufferedImageArray _percent _scale)
    (let ([_size JR.null][_scaledBufferedImageArray JR.null][_bufferedImage JR.null][_imageData JR.null][_newWidth JR.null][_newHeight JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _bufferedImageArray))
        (set! _scaledBufferedImageArray (JR.newArray JR.null _size))
        (set! _bufferedImage JR.null)
        (set! _imageData JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _bufferedImage (vector-ref _bufferedImageArray _index))
            (set! _imageData (JR.send _bufferedImage jm_getImageData_0))
            (set! _newWidth (JR.castIntegral 'INT (JR.idiv (JR.i32 (* (JR.get-field f_width _imageData) _percent)) 100)))
            (set! _newHeight (JR.castIntegral 'INT (JR.idiv (JR.i32 (* (JR.get-field f_height _imageData) _percent)) 100)))
            (vector-set! _scaledBufferedImageArray _index (JR.send this jm_createBufferedImage5_4 _bufferedImage _newWidth _newHeight _scale)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _scaledBufferedImageArray))))
    (define/public (jm_createBufferedImage2_3 _bufferedImageArray _percent _scale)
    (let ([_size JR.null][_scaledBufferedImageArray JR.null][_bufferedImage JR.null][_imageData JR.null][_newWidth JR.null][_newHeight JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _bufferedImageArray))
        (set! _scaledBufferedImageArray (JR.newArray JR.null _size))
        (set! _bufferedImage JR.null)
        (set! _imageData JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _bufferedImage (vector-ref _bufferedImageArray _index))
            (set! _imageData (JR.send _bufferedImage jm_getImageData_0))
            (set! _newWidth (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_width _imageData)) _percent))))
            (set! _newHeight (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_height _imageData)) _percent))))
            (vector-set! _scaledBufferedImageArray _index (JR.send this jm_createBufferedImage5_4 _bufferedImage _newWidth _newHeight _scale)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _scaledBufferedImageArray))))
    (define/public (jm_createBufferedImage3_4 _bufferedImageArray _width _height _scale)
    (let ([_size JR.null][_scaledBufferedImageArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _bufferedImageArray))
        (set! _scaledBufferedImageArray (JR.newArray JR.null _size))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _scaledBufferedImageArray _index (JR.send this jm_createBufferedImage5_4 (vector-ref _bufferedImageArray _index) _width _height _scale)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _scaledBufferedImageArray))))
    (define/public (jm_createBufferedImage4_3 _bufferedImage _newWidth _newHeight)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createBufferedImage5_4 _bufferedImage _newWidth _newHeight #t)))))
    (define/public (jm_createBufferedImage5_4 _bufferedImage _newWidth _newHeight _scale)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createBufferedImage6_5 _bufferedImage _newWidth _newHeight _scale #f)))))
    (define/public (jm_createBufferedImage6_5 _bufferedImage _newWidth _newHeight _scale _allowTranslate)
    (let ([_imageData JR.null][_width JR.null][_height JR.null][_d_newWidth JR.null][_d_newHeight JR.null][_widthRatio JR.null][_heightRatio JR.null][_ratioX JR.null][_ratioY JR.null][_dx JR.null][_dy JR.null][_newBufferedImage JR.null][_gc JR.null][_affineTransform JR.null])
      (let/ec jreturn
        (set! _imageData (JR.send _bufferedImage jm_getImageData_0))
        (set! _width (JR.f32 (JR.get-field f_width _imageData)))
        (set! _height (JR.f32 (JR.get-field f_height _imageData)))
        (set! _d_newWidth (JR.f32 _newWidth))
        (set! _d_newHeight (JR.f32 _newHeight))
        (set! _widthRatio (JR.f32 (JR.fdiv _d_newWidth _width)))
        (set! _heightRatio (JR.f32 (JR.fdiv _d_newHeight _height)))
        (set! _ratioX (JR.f32 1.0))
        (set! _ratioY (JR.f32 1.0))
        (when _scale
            (begin
            (set! _ratioX _widthRatio)
            (set! _ratioY _heightRatio)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_appendfloat_1 _width) jm_append_1 (JR.get-field f_FORWARD_SLASH (JR.get-field f_commonSeps this))) jm_appendfloat_1 _height) jm_append_1 (JR.get-field f_COLON (JR.get-field f_commonSeps this))) jm_appendint_1 _newWidth) jm_append_1 (JR.get-field f_FORWARD_SLASH (JR.get-field f_commonSeps this))) jm_appendint_1 _newHeight) jm_append_1 (JR.get-field f_COLON (JR.get-field f_commonSeps this))) jm_appendfloat_1 _widthRatio) jm_append_1 (JR.get-field f_FORWARD_SLASH (JR.get-field f_commonSeps this))) jm_appendfloat_1 _heightRatio) jm_toString_0) this (JR.get-field f_CREATE_BUFFERED_IMAGE this))
        (set! _dx 0.0)
        (set! _dy 0.0)
        (when (and (not _scale) _allowTranslate)
            (begin
            (set! _dx (JR.f32 (/ (JR.f32 (- (JR.f32 _newWidth) _width)) 2.0)))
            (set! _dy (JR.f32 (/ (JR.f32 (- (JR.f32 _newHeight) _height)) 2.0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Translate dx: ") jm_appendfloat_1 _dx) jm_append_1 " dy: ") jm_appendfloat_1 _dy) jm_toString_0) this (JR.get-field f_CREATE_BUFFERED_IMAGE this))))
        (set! _newBufferedImage (Image.jnew_3 (JR.send (BareMain.jstatic_shell) jm_getDisplay_0) _newWidth _newHeight))
        (set! _gc (GC.jnew_1 _newBufferedImage))
        (set! _affineTransform (Transform.jnew_1 (JR.send _gc jm_getDevice_0)))
        (JR.send _affineTransform jm_scale_2 _ratioX _ratioY)
        (JR.send _affineTransform jm_translate_2 _dx _dy)
        (JR.send _gc jm_setTransform_1 _affineTransform)
        (JR.send _gc jm_setAntialias_1 (SWT.jstatic_ON))
        (JR.send _gc jm_setInterpolation_1 (SWT.jstatic_HIGH))
        (JR.send _gc jm_drawImage_9 _bufferedImage 0 0 (JR.get-field f_width (JR.send _bufferedImage jm_getBounds_0)) (JR.get-field f_height (JR.send _bufferedImage jm_getBounds_0)) 0 0 _newWidth _newHeight)
        (JR.send _gc jm_dispose_0)
        (jreturn _newBufferedImage))))
    (define/public (jm_drawTransformedImage_6 _image _parent _dx _dy _width _height)
    (let ([_imageCanvas JR.null][_gc JR.null][_affineTransform JR.null])
      (let/ec jreturn
        (set! _imageCanvas (Canvas.jnew_2 _parent (SWT.jstatic_NONE)))
        (JR.send _imageCanvas jm_addPaintListener_1 (let* (
      [janon_m1 (lambda (janonSelf _event)
    (let ([_gc JR.null][_affineTransform JR.null])
      (let/ec jreturn
                (set! _gc (get-field f_gc _event))
                (set! _affineTransform (Transform.jnew_1 (send _gc jm_getDevice_0)))
                (send _affineTransform jm_translate_2 _dx _dy)
                (send _gc jm_setAntialias_1 (SWT.jstatic_ON))
                (send _gc jm_setInterpolation_1 (SWT.jstatic_HIGH))
                (send _gc jm_drawImage_9 _image 0 0 (get-field f_width (send _image jm_getBounds_0)) (get-field f_height (send _image jm_getBounds_0)) 0 0 _width _height))))]
      [janon (new (class (PaintListener.jclassValue) (super-new)
        (define/public (jm_paintControl_1 _event) (janon_m1 this _event))) [jclass "PaintListener"])])
    janon))
        (jreturn _imageCanvas))))
    (define/public (jm_toString_1 _bufferedImage)
    (let ([_commonLabels JR.null][_stringBuffer JR.null][_imageData JR.null])
      (let/ec jreturn
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _imageData (JR.send _bufferedImage jm_getImageData_0))
        (JR.send _stringBuffer jm_append_1 " org.eclipse.swt.graphics.Image: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_width _imageData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_height _imageData))
        (JR.send _stringBuffer jm_append_1 " Type: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_type _imageData))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (ImageUtil.jclassValue) ImageUtil%)
(JR.registerType "ImageUtil" ImageUtil%)

(define ImageUtil.jcell_instance 'jnone)
(define (ImageUtil.jstatic_instance)
  (when (eq? ImageUtil.jcell_instance 'jnone) (set! ImageUtil.jcell_instance (ImageUtil.jnew_0)))
  ImageUtil.jcell_instance)
(define (ImageUtil.jsetstatic_instance value) (set! ImageUtil.jcell_instance value))

(define (ImageUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_IIOIMAGE_POOL_NAME this "IIOIMAGE_POOL_NAME")
    (set-field! f_CREATE_BUFFERED_IMAGE this "createBufferedImage")
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (ImageUtil.jnew_0)
  (define this (new ImageUtil% [jclass "ImageUtil"]))
  (ImageUtil.jinit_0 this)
  this)

(define (ImageUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageUtil.jstatic_instance)))))



