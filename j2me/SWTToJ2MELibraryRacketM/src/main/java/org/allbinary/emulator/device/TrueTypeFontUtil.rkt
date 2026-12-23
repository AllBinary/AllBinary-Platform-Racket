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
;; package org.allbinary.emulator.device

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./TrueTypeFontUtilBase.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createImageFromInputStream_1 Image.jm_createImage_2)])
(lazy-require ["../../../../org/eclipse/swt/SWT.rkt" (SWT.jstatic_IMAGE_PNG)])
(lazy-require ["../../../../org/eclipse/swt/graphics/ImageData.rkt" (ImageData.jnew_4)])
(lazy-require ["../../../../org/eclipse/swt/graphics/ImageLoader.rkt" (ImageLoader.jnew_0)])
(lazy-require ["../../../../org/eclipse/swt/graphics/PaletteData.rkt" (PaletteData.jnew_3)])
(lazy-require ["../../../../org/allbinary/AvianUtil.rkt" (AvianUtil.jm_isAvian_0)])
(lazy-require ["../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLCapabilities.rkt" (OpenGLCapabilities.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/PreResourceImageUtil.rkt" (PreResourceImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESImage.rkt" (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TrueTypeFontUtilBase.rkt"))

;TTF
(define TrueTypeFontUtil%
  (class TrueTypeFontUtilBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.emulator.device.TrueTypeFontUtil")
    (field [f_preResourceImageUtil JR.null])
    (field [f_widthFloatArray JR.null])
    (field [f_fontImage JR.null])
    (field [f_widthScale 0.0])
    (define/public (jm_getFontBitmapGL_4 _gl _filename _cellSize _basicColor)
    (let ([_canvasStrings JR.null][_openGLCapabilities JR.null][_FONT_ATLAS_512 JR.null][_image JR.null][_FONT_ATLAS_1024 JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_EXCEPTION _commonStrings) _e)
            (raise (JR.newException "RuntimeException"))))])
            (if (eq? (JR.get-field f_fontImage this) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
                (begin
                (set! _canvasStrings (CanvasStrings.jm_getInstance_0))
                (set! _openGLCapabilities (OpenGLCapabilities.jm_getInstance_0))
                (if (and (JR.send _openGLCapabilities jm_isTextureSizeValid_1 1024) (eq? (JR.get-field f_scale this) 2))
                    (begin
                    (set! _FONT_ATLAS_1024 "/font_1024.png")
                    (set! _image (Image.jm_createImageFromInputStream_1 (JR.classCall (ResourceUtil.jm_getInstance_0) 'jm_getResourceAsStream_1 _FONT_ATLAS_1024)))
                    (JR.send _image jm_setName_1 (JR.get-field f_FONT_ATLAS _canvasStrings))
                    (JR.set-field! f_fontImage this (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _image)))
                    (if (JR.send _openGLCapabilities jm_isTextureSizeValid_1 512)
                    (begin
                    (set! _FONT_ATLAS_512 "/font_512.png")
                    (set! _image (Image.jm_createImageFromInputStream_1 (JR.classCall (ResourceUtil.jm_getInstance_0) 'jm_getResourceAsStream_1 _FONT_ATLAS_512)))
                    (JR.send _image jm_setName_1 (JR.get-field f_FONT_ATLAS _canvasStrings))
                    (JR.set-field! f_fontImage this (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _image)))
                    (begin
                    (set! _FONT_ATLAS_512 "/font_512.png")
                    (set! _image (Image.jm_createImageFromInputStream_1 (JR.classCall (ResourceUtil.jm_getInstance_0) 'jm_getResourceAsStream_1 _FONT_ATLAS_512)))
                    (JR.send _image jm_setName_1 (JR.get-field f_FONT_ATLAS _canvasStrings))
                    (JR.set-field! f_fontImage this (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _image)))))
                (jreturn (JR.get-field f_fontImage this)))
                (begin
                (jreturn (JR.get-field f_fontImage this))))))))
    (define/public (jm_saveFontAtlasAsFile_0)
    (let ([_image JR.null][_imageLoader JR.null][_width JR.null][_height JR.null][_pixels JR.null][_imageData JR.null][_index JR.null][_row JR.null])
      (let/ec jreturn
        (set! _image (JR.send this jm_getFontBitmap_3 JR.null (JR.get-field f_cellSize this) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))
        (set! _imageLoader (ImageLoader.jnew_0))
        (set! _width (JR.send _image jm_getWidth_0))
        (set! _height (JR.send _image jm_getHeight_0))
        (set! _pixels (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (JR.send _image jm_getRGB_7 _pixels 0 _width 0 0 _width _height)
        (set! _imageData (ImageData.jnew_4 _width _height 32 (PaletteData.jnew_3 #xFF0000 #xFF00 #xFF)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _pixels))
                (let/ec jcontinue
            (JR.update! (vector-ref _pixels _index) jold (bitwise-and jold #xFFFFFF)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row _height)
                (let/ec jcontinue
            (JR.send _imageData jm_setPixels_5 0 _row _width _pixels (JR.i32 (* _row _width))))
                (set! _row (JR.i32 (+ _row 1))) (jloop)))))
        (JR.set-field! f_transparentPixel _imageData (JR.send _imageData jm_getPixel_2 0 0))
        (JR.set-field! f_data _imageLoader (vector _imageData))
        (JR.send _imageLoader jm_save_2 (JR.concat (JR.get-field f_PERIOD (CommonSeps.jm_getInstance_0)) (JR.get-field f_FONT_ATLAS (CanvasStrings.jm_getInstance_0))) (SWT.jstatic_IMAGE_PNG)))))
    (define/public (jm_getFontBitmap_3 _filename _cellSize _basicColor)
    (let ([_cellsPerRow2 JR.null][_cellsPerRow3 JR.null][_cellsPerRow4 JR.null][_cellsPerRow5 JR.null][_cellsPerRow6 JR.null][_cellsPerRow7 JR.null][_image JR.null][_graphics JR.null][_biggestHeight JR.null][_bounds JR.null][_x JR.null][_y JR.null][_index JR.null])
      (let/ec jreturn
        (set! _cellsPerRow2 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 2)))
        (set! _cellsPerRow3 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 3)))
        (set! _cellsPerRow4 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 4)))
        (set! _cellsPerRow5 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 5)))
        (set! _cellsPerRow6 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 6)))
        (set! _cellsPerRow7 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 7)))
        (set! _image (Image.jm_createImage_2 (JR.get-field f_textureSize this) (JR.get-field f_textureSize this)))
        (set! _graphics (JR.send _image jm_getGraphics_0))
        (JR.send _graphics jm_setColor_1 (JR.valueCall _basicColor 'jm_intValue_0))
        (set! _biggestHeight 0)
        (set! _bounds (Rectangle.jnew_3 (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 0 0) _cellSize _cellSize))
        (set! _x 0)
        (set! _y 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_size this))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_characterArray this) 0 (JR.valueCall (JR.get-field f_pattern this) 'jm_charAt_1 _index))
            (vector-set! (JR.get-field f__characterWidth this) _index (JR.send _bounds jm_getMaxX_0))
            (when (> (JR.i32 (- (JR.send _bounds jm_getMaxY_0) (JR.send (JR.send _bounds jm_getPoint_0) jm_getX_0))) _biggestHeight)
                (begin
                (set! _biggestHeight (JR.i32 (- (JR.send _bounds jm_getMaxY_0) (JR.send (JR.send _bounds jm_getPoint_0) jm_getX_0))))))
            (set! _x (JR.i32 (* (JR.irem _index (JR.get-field f_CELLS_PER_ROW this)) _cellSize)))
            (set! _x (JR.i32 (+ _x (arithmetic-shift _cellSize (- (bitwise-and 1 31))))))
            (set! _x (JR.i32 (- _x (arithmetic-shift (vector-ref (JR.get-field f__characterWidth this) _index) (- (bitwise-and 1 31))))))
            (set! _y (JR.i32 (- (arithmetic-shift _cellSize (- (bitwise-and 1 31))))))
            (when (>= _index (JR.get-field f_CELLS_PER_ROW this))
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (when (>= _index _cellsPerRow2)
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (when (>= _index _cellsPerRow3)
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (when (>= _index _cellsPerRow4)
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (when (>= _index _cellsPerRow5)
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (when (>= _index _cellsPerRow6)
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (when (>= _index _cellsPerRow7)
                (begin
                (set! _y (JR.i32 (+ _y _cellSize)))))
            (set! _y (JR.i32 (+ _y _cellSize)))
            (set! _y (JR.i32 (- _y (arithmetic-shift _cellSize (- (bitwise-and 2 31))))))
            (JR.send _graphics jm_drawChar_4 (vector-ref (JR.get-field f_characterArray this) 0) _x _y 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _image))))
    (define/public (jm_getFontWidths_2 _filename _fontSize)
    (let ([_commonStrings JR.null][_shortPatternIndex JR.null][_w JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_size this))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_characterArray this) 0 (JR.valueCall (JR.get-field f_pattern this) 'jm_charAt_1 _index))
            (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) 32)
                (begin
                (vector-set! (JR.get-field f__characterWidth this) _index (JR.idiv _fontSize 4)))
                (begin
                (set! _shortPatternIndex (JR.send (JR.get-field f_shortPattern this) jm_indexOf_1 (vector-ref (JR.get-field f_characterArray this) 0)))
                (set! _w (JR.i32 (+ (JR.castIntegral 'INT (JR.f32 (/ (vector-ref (JR.get-field f_widthFloatArray this) _shortPatternIndex) 75.0))) 19)))
                (vector-set! (JR.get-field f__characterWidth this) _index (JR.castIntegral 'INT _w))
                (when (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\.)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\1)))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f__characterWidth this) _index) jold (JR.i32 (+ jold 4)))))
                (when (and (>= (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\a)) (< (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\k)))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f__characterWidth this) _index) jold (JR.i32 (- jold 2)))))
                (when (and (>= (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\k)) (< (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\v)))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f__characterWidth this) _index) jold (JR.i32 (- jold 4)))))
                (when (and (>= (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\v)) (< (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\z)))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f__characterWidth this) _index) jold (JR.i32 (- jold 8)))))
                (when (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\D))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f__characterWidth this) _index) jold (JR.i32 (- jold 4)))))
                (when (and (>= (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\A)) (<= (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\Z)))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f__characterWidth this) _index) jold (JR.i32 (- jold 2)))))))
            (vector-set! (JR.get-field f__characterWidth this) _index (JR.castIntegral 'INT (* (vector-ref (JR.get-field f__characterWidth this) _index) (JR.get-field f_widthScale this)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.get-field f__characterWidth this)))))))
(define (TrueTypeFontUtil.jclassValue) TrueTypeFontUtil%)
(JR.registerType "TrueTypeFontUtil" TrueTypeFontUtil%)

(JR.registerClass! TrueTypeFontUtil% TrueTypeFontUtilBase% #f)

(define TrueTypeFontUtil.jcell_instance 'jnone)
(define (TrueTypeFontUtil.jstatic_instance)
  (JR.clinitChain TrueTypeFontUtilBase%)
  (when (eq? TrueTypeFontUtil.jcell_instance 'jnone) (set! TrueTypeFontUtil.jcell_instance (TrueTypeFontUtil.jnew_0)))
  TrueTypeFontUtil.jcell_instance)
(define (TrueTypeFontUtil.jsetstatic_instance value)
  (JR.clinitChain TrueTypeFontUtilBase%) (set! TrueTypeFontUtil.jcell_instance value))

(define (TrueTypeFontUtil.jinit_0 this)
  (TrueTypeFontUtilBase.jinit_1 this 2)
    (set-field! f_preResourceImageUtil this (PreResourceImageUtil.jm_getInstance_0))
    
    (set-field! f_fontImage this (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
    
    (let ()
      (let/ec jreturn
        (void)
        (if (AvianUtil.jm_isAvian_0)
            (begin
            (JR.set-field! f_widthFloatArray this (JR.typedArray #\F (vector (JR.f32 1504.0) (JR.f32 967.0) (JR.f32 527.0) (JR.f32 961.0) (JR.f32 957.0) (JR.f32 1087.0) (JR.f32 920.0) (JR.f32 954.0) (JR.f32 973.0) (JR.f32 961.0) (JR.f32 955.0) (JR.f32 1296.0) (JR.f32 1013.0) (JR.f32 1106.0) (JR.f32 1167.0) (JR.f32 815.0) (JR.f32 815.0) (JR.f32 1216.0) (JR.f32 1110.0) (JR.f32 170.0) (JR.f32 520.0) (JR.f32 1056.0) (JR.f32 815.0) (JR.f32 1448.0) (JR.f32 1142.0) (JR.f32 1345.0) (JR.f32 927.0) (JR.f32 1345.0) (JR.f32 1030.0) (JR.f32 920.0) (JR.f32 1096.0) (JR.f32 1119.0) (JR.f32 1219.0) (JR.f32 1841.0) (JR.f32 1166.0) (JR.f32 1147.0) (JR.f32 1005.0) (JR.f32 879.0) (JR.f32 965.0) (JR.f32 792.0) (JR.f32 964.0) (JR.f32 927.0) (JR.f32 753.0) (JR.f32 1034.0) (JR.f32 916.0) (JR.f32 196.0) (JR.f32 469.0) (JR.f32 877.0) (JR.f32 166.0) (JR.f32 1563.0) (JR.f32 916.0) (JR.f32 1007.0) (JR.f32 965.0) (JR.f32 964.0) (JR.f32 631.0) (JR.f32 777.0) (JR.f32 649.0) (JR.f32 917.0) (JR.f32 1026.0) (JR.f32 1548.0) (JR.f32 993.0) (JR.f32 1028.0) (JR.f32 795.0) (JR.f32 241.0) (JR.f32 798.0) (JR.f32 241.0) (JR.f32 905.0) (JR.f32 1477.0) (JR.f32 393.0) (JR.f32 961.0) (JR.f32 961.0) (JR.f32 961.0) (JR.f32 961.0) (JR.f32 555.0) (JR.f32 1029.0) (JR.f32 1010.0) (JR.f32 1378.0) (JR.f32 952.0) (JR.f32 952.0) (JR.f32 952.0) (JR.f32 952.0) (JR.f32 463.0) (JR.f32 463.0) (JR.f32 926.0) (JR.f32 961.0) (JR.f32 491.0) (JR.f32 930.0) (JR.f32 457.0) (JR.f32 457.0) (JR.f32 644.0) (JR.f32 643.0) (JR.f32 326.0) (JR.f32 186.0) (JR.f32 1219.0) (JR.f32 241.0) (JR.f32 1599.0) (JR.f32 961.0) (JR.f32 302.0) (JR.f32 711.0) (JR.f32 961.0) (JR.f32 961.0) (JR.f32 710.0) (JR.f32 141.0) (JR.f32 1504.0) (JR.f32 1504.0) (JR.f32 1504.0) (JR.f32 1504.0) (JR.f32 1504.0) (JR.f32 1504.0) (JR.f32 1504.0) (JR.f32 1504.0)))))
            (begin
            (JR.set-field! f_widthFloatArray this (JR.typedArray #\F (vector (JR.f32 1504.0) (JR.f32 967.0) (JR.f32 527.0) (JR.f32 961.0) (JR.f32 957.0) (JR.f32 1087.0) (JR.f32 920.0) (JR.f32 954.0) (JR.f32 973.0) (JR.f32 961.0) (JR.f32 955.0) (JR.f32 1296.0) (JR.f32 1013.0) (JR.f32 1106.0) (JR.f32 1167.0) (JR.f32 815.0) (JR.f32 815.0) (JR.f32 1216.0) (JR.f32 1110.0) (JR.f32 170.0) (JR.f32 520.0) (JR.f32 1056.0) (JR.f32 815.0) (JR.f32 1448.0) (JR.f32 1142.0) (JR.f32 1345.0) (JR.f32 927.0) (JR.f32 1345.0) (JR.f32 1030.0) (JR.f32 920.0) (JR.f32 1096.0) (JR.f32 1119.0) (JR.f32 1219.0) (JR.f32 1841.0) (JR.f32 1166.0) (JR.f32 1147.0) (JR.f32 1005.0) (JR.f32 879.0) (JR.f32 965.0) (JR.f32 792.0) (JR.f32 964.0) (JR.f32 927.0) (JR.f32 753.0) (JR.f32 1034.0) (JR.f32 916.0) (JR.f32 196.0) (JR.f32 469.0) (JR.f32 877.0) (JR.f32 166.0) (JR.f32 1563.0) (JR.f32 916.0) (JR.f32 1007.0) (JR.f32 965.0) (JR.f32 964.0) (JR.f32 631.0) (JR.f32 777.0) (JR.f32 649.0) (JR.f32 917.0) (JR.f32 1026.0) (JR.f32 1548.0) (JR.f32 993.0) (JR.f32 1028.0) (JR.f32 795.0) (JR.f32 241.0) (JR.f32 798.0) (JR.f32 241.0) (JR.f32 905.0) (JR.f32 1477.0) (JR.f32 393.0) (JR.f32 961.0) (JR.f32 555.0) (JR.f32 1029.0) (JR.f32 1010.0) (JR.f32 1378.0) (JR.f32 952.0) (JR.f32 463.0) (JR.f32 463.0) (JR.f32 926.0) (JR.f32 961.0) (JR.f32 491.0) (JR.f32 930.0) (JR.f32 457.0) (JR.f32 457.0) (JR.f32 644.0) (JR.f32 643.0) (JR.f32 326.0) (JR.f32 186.0) (JR.f32 1219.0) (JR.f32 241.0) (JR.f32 1599.0) (JR.f32 961.0) (JR.f32 302.0) (JR.f32 711.0) (JR.f32 961.0) (JR.f32 961.0) (JR.f32 710.0) (JR.f32 141.0) (JR.f32 1504.0) (JR.f32 1504.0))))))
        (JR.set-field! f_widthScale this (if (eq? (JR.get-field f_scale this) 2) (JR.f32 1.2) (JR.f32 1.0))))))
(define (TrueTypeFontUtil.jnew_0)
  (JR.clinitChain TrueTypeFontUtilBase%)
  (define this (new TrueTypeFontUtil% [jclass "TrueTypeFontUtil"]))
  (TrueTypeFontUtil.jinit_0 this)
  this)

(define (TrueTypeFontUtil.jm_getInstance_0)
  (JR.clinitChain TrueTypeFontUtilBase%)
    (let ()
      (let/ec jreturn
        (jreturn (TrueTypeFontUtil.jstatic_instance)))))



