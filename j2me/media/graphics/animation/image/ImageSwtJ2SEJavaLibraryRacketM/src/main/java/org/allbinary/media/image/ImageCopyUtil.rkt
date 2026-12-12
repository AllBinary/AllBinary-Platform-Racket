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
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLUtil.rkt" (OpenGLUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESDeviceImageTranslate.rkt" (OpenGLESDeviceImageTranslate.jnew_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESImage.rkt" (OpenGLESImage.jstatic_TYPE)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil.rkt" (OpenGLESImageExclusionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/microemu/app/ui/swt/SwtDeviceComponent.rkt" (SwtDeviceComponent.jm_createImage_1)])
(lazy-require ["../../../../org/microemu/device/swt/PostLoadSwtImmutableImageProcessor.rkt" (PostLoadSwtImmutableImageProcessor.jnew_1)])
(lazy-require ["../../../../org/microemu/device/swt/PostLoadSwtMutableImageProcessor.rkt" (PostLoadSwtMutableImageProcessor.jnew_1)])
(lazy-require ["../../../../org/microemu/device/swt/SwtImmutableImage.rkt" (SwtImmutableImage.jnew_2)])
(lazy-require ["../../../../org/microemu/device/swt/SwtMutableImage.rkt" (SwtMutableImage.jnew_2 SwtMutableImage.jnew_1)])
(lazy-require ["./SwtOpenGLESImageBridge.rkt" (SwtOpenGLESImageBridge.jm_isCustomScaling_2 SwtOpenGLESImageBridge.jm_getBitmapImage_1 SwtOpenGLESImageBridge.jm_addImage_2 SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 SwtOpenGLESImageBridge.jm_asImage_1)])
(provide (all-defined-out))

(define ImageCopyUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageCopyUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_gameFeatureFactory JR.null])
    (field [f_features JR.null])
    (field [f_openGLFeatureFactory JR.null])
    (field [f_openGLUtil JR.null])
    (field [f_openGLESImageExclusionUtil JR.null])
    (field [f_NO_COPY JR.null])
    (field [f_UNABLE JR.null])
    (field [f_INFORMATION JR.null])
    (field [f_LEADERBOARD JR.null])
    (define/public (jm_createImageForRotation_1 _originalImage)
    (let ([_image JR.null])
      (let/ec jreturn
        (if (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (JR.get-field f_openGLFeatureFactory this)))
            (begin
            (set! _image _originalImage)
            (set! _image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.get-field f_openGLUtil this) _image))
            (jreturn _image))
            (begin
            (jreturn (JR.send this jm_createImage_1 _originalImage)))))))
    (define/public (jm_createImage_1 _originalImage)
    (let ([_originalImage2 JR.null][_openGLESImage JR.null][_image JR.null][_originalImmutableImage JR.null][_originalMutableImage JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _originalImage)))
        (set! _originalImage2 _originalImage)
        (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (JR.get-field f_openGLFeatureFactory this)))
            (begin
            (when (>= (JR.send _originalImage jm_getType_0) (OpenGLESImage.jstatic_TYPE))
                (begin
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _originalImage))
                (set! _originalImage2 (SwtOpenGLESImageBridge.jm_getBitmapImage_1 _openGLESImage))))))
        (set! _image JR.null)
        (if (JR.send _originalImage2 jm_isMutable_0)
            (begin
            (set! _originalMutableImage _originalImage2)
            (set! _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 (JR.send (JR.get-field f_image _originalMutableImage) jm_getImageData_0)))))
            (begin
            (set! _originalImmutableImage _originalImage2)
            (set! _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 (JR.send (JR.get-field f_image _originalImmutableImage) jm_getImageData_0))))))
        (set! _image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.get-field f_openGLUtil this) _image))
        (jreturn _image))))
    (define/public (jm_createImageWH_4 _originalImage _width _height _mutable)
    (let ([_originalImage2 JR.null][_openGLESImage JR.null][_image JR.null][_originalImmutableImage JR.null][_imageData2 JR.null][_imageData JR.null][_originalMutableImage JR.null])
      (let/ec jreturn
        (set! _originalImage2 _originalImage)
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _originalImage)))
        (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (JR.get-field f_openGLFeatureFactory this)))
            (begin
            (when (SwtOpenGLESImageBridge.jm_isCustomScaling_2 (JR.get-field f_openGLESImageExclusionUtil this) _originalImage)
                (begin
                (jreturn (JR.send this jm_createImage2_4 _originalImage _width _height _mutable))))
            (when (>= (JR.send _originalImage jm_getType_0) (OpenGLESImage.jstatic_TYPE))
                (begin
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _originalImage))
                (set! _originalImage2 (SwtOpenGLESImageBridge.jm_getBitmapImage_1 _openGLESImage))))))
        (set! _image JR.null)
        (if (and (JR.send _originalImage2 jm_isMutable_0) _mutable)
            (begin
            (set! _originalMutableImage _originalImage2)
            (if (not (JR.null? (JR.send _originalMutableImage jm_getImage_0)))
                (begin
                (set! _imageData2 (JR.send (JR.get-field f_image _originalMutableImage) jm_getImageData_0))
                (set! _imageData (JR.send _imageData2 jm_scaledTo_2 _width _height))
                (set! _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 _imageData))))
                (begin
                (set! _image (SwtMutableImage.jnew_2 (JR.send _originalMutableImage jm_getName_0) (PostLoadSwtMutableImageProcessor.jnew_1 _originalMutableImage))))))
            (begin
            (set! _originalImmutableImage _originalImage2)
            (if (not (JR.null? (JR.send _originalImmutableImage jm_getImage_0)))
                (begin
                (set! _imageData2 (JR.send (JR.get-field f_image _originalImmutableImage) jm_getImageData_0))
                (if (and (> _width 0) (> _height 0))
                    (begin
                    (set! _imageData (JR.send _imageData2 jm_scaledTo_2 _width _height))
                    (set! _image (SwtImmutableImage.jnew_2 (JR.send _originalImage jm_getName_0) (SwtDeviceComponent.jm_createImage_1 _imageData))))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_UNABLE this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
                    (set! _image (SwtImmutableImage.jnew_2 (JR.send _originalImmutableImage jm_getName_0) (PostLoadSwtImmutableImageProcessor.jnew_1 _originalImmutableImage))))))
                (begin
                (set! _image (SwtImmutableImage.jnew_2 (JR.send _originalImmutableImage jm_getName_0) (PostLoadSwtImmutableImageProcessor.jnew_1 _originalImmutableImage)))))))
        (set! _image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.get-field f_openGLUtil this) _image))
        (jreturn _image))))
    (define/public (jm_createImage2_4 _originalImage _width _height _mutable)
    (let ([_originalImage2 JR.null][_image JR.null][_originalImmutableImage JR.null][_imageData2 JR.null][_imageData JR.null][_originalMutableImage JR.null][_displayInfoSingleton JR.null][_openGLESImage JR.null][_openGLESImageProperties JR.null][_openGLESDeviceImageTranslate JR.null][_openGLWidth JR.null][_openGLHeight JR.null])
      (let/ec jreturn
        (set! _originalImage2 _originalImage)
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _originalImage)))
        (set! _image JR.null)
        (if (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_OPENGL (JR.get-field f_openGLFeatureFactory this)))
            (begin
            (set! _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
            (if (>= (JR.send _originalImage jm_getType_0) (OpenGLESImage.jstatic_TYPE))
                (begin
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _originalImage))
                (set! _openGLESImageProperties (JR.get-field f_openGLESImageProperties _openGLESImage))
                (set! _openGLWidth (JR.send (JR.get-field f_openGLBitmap _openGLESImage) jm_getWidth_0))
                (set! _openGLHeight (JR.send (JR.get-field f_openGLBitmap _openGLESImage) jm_getHeight_0))
                (JR.set-field! f_scaleX2 _openGLESImageProperties (/ (JR.toDouble _width) (JR.toDouble _openGLWidth)))
                (JR.set-field! f_scaleX _openGLESImageProperties (JR.get-field f_scaleX2 _openGLESImageProperties))
                (JR.set-field! f_scaleY2 _openGLESImageProperties (/ (JR.toDouble _height) (JR.toDouble _openGLHeight)))
                (JR.set-field! f_scaleY _openGLESImageProperties (JR.get-field f_scaleY2 _openGLESImageProperties))
                (JR.set-field! f_scaleX _openGLESImageProperties (* (JR.get-field f_scaleX _openGLESImageProperties) 0.75))
                (JR.set-field! f_scaleY _openGLESImageProperties (* (JR.get-field f_scaleY _openGLESImageProperties) 0.75))
                (when (not (= (remainder (JR.send _originalImage jm_getHeight_0) 2) 0))
                    (begin
                    (JR.set-field! f_scaleX2 _openGLESImageProperties (+ (JR.get-field f_scaleX2 _openGLESImageProperties) (/ 1.0 (JR.toDouble _openGLWidth))))
                    (JR.set-field! f_scaleY2 _openGLESImageProperties (+ (JR.get-field f_scaleY2 _openGLESImageProperties) (/ 1.0 (JR.toDouble _openGLHeight))))))
                (set! _image (SwtOpenGLESImageBridge.jm_asImage_1 _openGLESImage)))
                (begin
                (set! _image _originalImage)
                (set! _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 (SwtOpenGLESImageBridge.jm_addImage_2 (JR.get-field f_openGLUtil this) _image)))
                (set! _openGLESImageProperties (JR.get-field f_openGLESImageProperties _openGLESImage))
                (JR.set-field! f_scaleX2 _openGLESImageProperties (JR.toDouble (/ (JR.toDouble _width) (JR.toDouble (JR.send _openGLESImage jm_getWidth_0)))))
                (JR.set-field! f_scaleX _openGLESImageProperties (JR.get-field f_scaleX2 _openGLESImageProperties))
                (JR.set-field! f_scaleY2 _openGLESImageProperties (JR.toDouble (/ (JR.toDouble _height) (JR.toDouble (JR.send _openGLESImage jm_getHeight_0)))))
                (JR.set-field! f_scaleY _openGLESImageProperties (JR.get-field f_scaleY2 _openGLESImageProperties))
                (if (JR.send (JR.send _image jm_getName_0) jm_startsWith_1 (JR.get-field f_INFORMATION this))
                    (begin
                    (JR.set-field! f_openGLESImageTranslate _openGLESImage (OpenGLESDeviceImageTranslate.jnew_0))
                    (set! _openGLESDeviceImageTranslate (JR.get-field f_openGLESImageTranslate _openGLESImage))
                    (JR.set-field! f_translateX _openGLESDeviceImageTranslate (/ (/ (JR.toDouble (JR.send _displayInfoSingleton jm_getLastWidth_0)) 1.4) (JR.get-field f_scaleX _openGLESImageProperties)))
                    (JR.set-field! f_translateY _openGLESDeviceImageTranslate (/ (JR.toDouble (JR.idiv (JR.send _displayInfoSingleton jm_getLastHeight_0) 4)) (JR.get-field f_scaleY _openGLESImageProperties)))
                    (JR.set-field! f_scaleX _openGLESImageProperties (* (JR.get-field f_scaleX _openGLESImageProperties) 0.25))
                    (JR.set-field! f_scaleY _openGLESImageProperties (* (JR.get-field f_scaleY _openGLESImageProperties) 0.25)))
                    (begin
                    (JR.set-field! f_scaleX _openGLESImageProperties (* (JR.get-field f_scaleX _openGLESImageProperties) 0.75))
                    (JR.set-field! f_scaleY _openGLESImageProperties (* (JR.get-field f_scaleY _openGLESImageProperties) 0.75))
                    (when (JR.send (JR.send _image jm_getName_0) jm_startsWith_1 (JR.get-field f_LEADERBOARD this))
                        (begin
                        (JR.set-field! f_openGLESImageTranslate _openGLESImage (OpenGLESDeviceImageTranslate.jnew_0))
                        (set! _openGLESDeviceImageTranslate (JR.get-field f_openGLESImageTranslate _openGLESImage))
                        (JR.set-field! f_translateX _openGLESDeviceImageTranslate (/ (JR.toDouble (JR.idiv (JR.i32 (- (JR.send _displayInfoSingleton jm_getLastWidth_0))) 40)) (JR.get-field f_scaleX _openGLESImageProperties)))))
                    (if (JR.send (JR.send _image jm_getName_0) jm_startsWith_1 (JR.get-field f_LEADERBOARD this))
                        (begin
                        (void))
                        (begin
                        (JR.set-field! f_scaleX _openGLESImageProperties 1.0)
                        (JR.set-field! f_scaleY _openGLESImageProperties 1.0)))))
                (set! _image (SwtOpenGLESImageBridge.jm_asImage_1 _openGLESImage)))))
            (begin
            (if (and (JR.send _originalImage2 jm_isMutable_0) _mutable)
                (begin
                (set! _originalMutableImage _originalImage2)
                (if (not (JR.null? (JR.send _originalMutableImage jm_getImage_0)))
                    (begin
                    (set! _imageData2 (JR.send (JR.get-field f_image _originalMutableImage) jm_getImageData_0))
                    (set! _imageData (JR.send _imageData2 jm_scaledTo_2 _width _height))
                    (set! _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 _imageData))))
                    (begin
                    (set! _image (SwtMutableImage.jnew_2 (JR.send _originalMutableImage jm_getName_0) (PostLoadSwtMutableImageProcessor.jnew_1 _originalMutableImage))))))
                (begin
                (set! _originalImmutableImage _originalImage2)
                (if (not (JR.null? (JR.send _originalImmutableImage jm_getImage_0)))
                    (begin
                    (set! _imageData2 (JR.send (JR.get-field f_image _originalImmutableImage) jm_getImageData_0))
                    (set! _imageData (JR.send _imageData2 jm_scaledTo_2 _width _height))
                    (set! _image (SwtImmutableImage.jnew_2 (JR.send _originalImage jm_getName_0) (SwtDeviceComponent.jm_createImage_1 _imageData))))
                    (begin
                    (set! _image (SwtImmutableImage.jnew_2 (JR.send _originalImmutableImage jm_getName_0) (PostLoadSwtImmutableImageProcessor.jnew_1 _originalImmutableImage)))))))
            (set! _image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.get-field f_openGLUtil this) _image))))
        (jreturn _image))))
    (define/public (jm_createImageScale_3 _originalImage _canvasScale _resize)
    (let ([_newWidth JR.null][_newHeight JR.null][_image JR.null][_originalImmutableImage JR.null][_originalImageData JR.null][_halfWidthDelta JR.null][_halfHeightDelta JR.null][_originalPixelArray JR.null][_newPixelArray JR.null][_width JR.null][_height JR.null][_i JR.null][_index2 JR.null][_index JR.null][_mutableImage2 JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_POST_IMAGE_LOADING_MODIFICATION (JR.get-field f_gameFeatureFactory this))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_COPY this) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (jreturn _originalImage)))
        (set! _newWidth (JR.castIntegral 'INT (* (JR.toDouble (JR.send _originalImage jm_getWidth_0)) _canvasScale)))
        (set! _newHeight (JR.castIntegral 'INT (* (JR.toDouble (JR.send _originalImage jm_getHeight_0)) _canvasScale)))
        (when _resize
            (begin
            (when (< _newWidth _newHeight)
                (begin
                (set! _newWidth _newHeight)))
            (when (< _newHeight _newWidth)
                (begin
                (set! _newHeight _newWidth)))))
        (set! _image (JR.send this jm_createImageWH_4 _originalImage _newWidth _newHeight #t))
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _originalImageData (JR.send (JR.send _originalImage jm_getImage_0) jm_getImageData_0))
            (set! _mutableImage2 _image)
            (set! _halfWidthDelta (JR.idiv (JR.i32 (- _newWidth (JR.send _originalImage jm_getWidth_0))) 2))
            (set! _halfHeightDelta (JR.idiv (JR.i32 (- _newHeight (JR.send _originalImage jm_getHeight_0))) 2))
            (set! _originalPixelArray (JR.newTypedArray #\I 0 (JR.i32 (* (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0)))))
            (set! _newPixelArray (JR.newTypedArray #\I 0 (JR.i32 (* (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)))))
            (set! _width (JR.send _originalImage jm_getWidth_0))
            (set! _height (JR.send _originalImage jm_getHeight_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _height)
                    (let/ec jcontinue
                (JR.send _originalImageData jm_getPixels_5 0 _i _width _originalPixelArray (JR.i32 (* _i _width))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (begin
                (set! _index _halfWidthDelta)
                (let/ec jbreak (let jloop () (when (< _index _width)
                    (let/ec jcontinue
                (begin
                    (set! _index2 _halfHeightDelta)
                    (let/ec jbreak (let jloop () (when (< _index2 _height)
                        (let/ec jcontinue
                    (vector-set! _newPixelArray (JR.i32 (+ _index (JR.i32 (* _index2 _width)))) (vector-ref _originalPixelArray (JR.i32 (+ (JR.i32 (- _index _halfWidthDelta)) (JR.i32 (* (JR.i32 (- _index2 _halfHeightDelta)) _width)))))))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.send (JR.send _mutableImage2 jm_getImage_0) jm_getImageData_0) jm_setPixels_5 0 0 (JR.send _image jm_getWidth_0) _newPixelArray 0)
            (jreturn _image))
            (begin
            (set! _originalImmutableImage _image)
            (set! _originalImageData (JR.send (JR.send _originalImage jm_getImage_0) jm_getImageData_0))
            (set! _halfWidthDelta (JR.idiv (JR.i32 (- _newWidth (JR.send _originalImage jm_getWidth_0))) 2))
            (set! _halfHeightDelta (JR.idiv (JR.i32 (- _newHeight (JR.send _originalImage jm_getHeight_0))) 2))
            (set! _originalPixelArray (JR.newTypedArray #\I 0 (JR.i32 (* (JR.send _originalImage jm_getWidth_0) (JR.send _originalImage jm_getHeight_0)))))
            (set! _newPixelArray (JR.newTypedArray #\I 0 (JR.i32 (* (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)))))
            (set! _width (JR.send _originalImage jm_getWidth_0))
            (set! _height (JR.send _originalImage jm_getHeight_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _height)
                    (let/ec jcontinue
                (JR.send _originalImageData jm_getPixels_5 0 _i _width _originalPixelArray (JR.i32 (* _i _width))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (begin
                (set! _index _halfWidthDelta)
                (let/ec jbreak (let jloop () (when (< _index _width)
                    (let/ec jcontinue
                (begin
                    (set! _index2 _halfHeightDelta)
                    (let/ec jbreak (let jloop () (when (< _index2 _height)
                        (let/ec jcontinue
                    (vector-set! _newPixelArray (JR.i32 (+ _index (JR.i32 (* _index2 _width)))) (vector-ref _originalPixelArray (JR.i32 (+ (JR.i32 (- _index _halfWidthDelta)) (JR.i32 (* (JR.i32 (- _index2 _halfHeightDelta)) _width)))))))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.send (JR.send _originalImmutableImage jm_getImage_0) jm_getImageData_0) jm_setPixels_5 0 0 (JR.send _image jm_getWidth_0) _newPixelArray 0)
            (jreturn _image))))))))
(define (ImageCopyUtil.jclassValue) ImageCopyUtil%)
(JR.registerType "ImageCopyUtil" ImageCopyUtil%)

(define ImageCopyUtil.jcell_instance 'jnone)
(define (ImageCopyUtil.jstatic_instance)
  (when (eq? ImageCopyUtil.jcell_instance 'jnone) (set! ImageCopyUtil.jcell_instance (ImageCopyUtil.jnew_0)))
  ImageCopyUtil.jcell_instance)
(define (ImageCopyUtil.jsetstatic_instance value) (set! ImageCopyUtil.jcell_instance value))

(define (ImageCopyUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_gameFeatureFactory this (GameFeatureFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_openGLFeatureFactory this (OpenGLFeatureFactory.jm_getInstance_0))
    (set-field! f_openGLUtil this (OpenGLUtil.jm_getInstance_0))
    (set-field! f_openGLESImageExclusionUtil this (OpenGLESImageExclusionUtil.jm_getInstance_0))
    (set-field! f_NO_COPY this "SWT should not copy images after initial loading as the alpha is not honored")
    (set-field! f_UNABLE this "Unable to scale image without dimensions")
    (set-field! f_INFORMATION this "about_")
    (set-field! f_LEADERBOARD this "leaderboard")
    (let ()
      (let/ec jreturn (void))))
(define (ImageCopyUtil.jnew_0)
  (define this (new ImageCopyUtil% [jclass "ImageCopyUtil"]))
  (ImageCopyUtil.jinit_0 this)
  this)

(define (ImageCopyUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageCopyUtil.jstatic_instance)))))



