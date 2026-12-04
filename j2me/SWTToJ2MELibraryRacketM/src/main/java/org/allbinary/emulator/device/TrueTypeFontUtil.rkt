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
    (field [f_preResourceImageUtil JR.null])
    (field [f_widthFloatArray JR.null])
    (field [f_fontImage JR.null])
    (field [f_widthScale 0.0])
    (define/public (jm_getFontBitmapGL_4 _gl _filename _cellSize _basicColor)
    (let ([_canvasStrings JR.null][_openGLCapabilities JR.null][_FONT_ATLAS_512 JR.null][_image JR.null][_FONT_ATLAS_1024 JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_EXCEPTION _commonStrings) _e)
            (raise (JR.newException "RuntimeException")))])
            (if (eq? (get-field f_fontImage this) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
                (begin
                (set! _canvasStrings (CanvasStrings.jm_getInstance_0))
                (set! _openGLCapabilities (OpenGLCapabilities.jm_getInstance_0))
                (if (and (send _openGLCapabilities jm_isTextureSizeValid_1 1024) (eq? (get-field f_scale this) 2))
                    (begin
                    (set! _FONT_ATLAS_1024 "/font_1024.png")
                    (set! _image (Image.jm_createImageFromInputStream_1 (send (ResourceUtil.jm_getInstance_0) jm_getResourceAsStream_1 _FONT_ATLAS_1024)))
                    (send _image jm_setName_1 (get-field f_FONT_ATLAS _canvasStrings))
                    (set-field! f_fontImage this (send (get-field f_preResourceImageUtil this) jm_encapsulate_1 _image)))
                    (if (send _openGLCapabilities jm_isTextureSizeValid_1 512)
                    (begin
                    (set! _FONT_ATLAS_512 "/font_512.png")
                    (set! _image (Image.jm_createImageFromInputStream_1 (send (ResourceUtil.jm_getInstance_0) jm_getResourceAsStream_1 _FONT_ATLAS_512)))
                    (send _image jm_setName_1 (get-field f_FONT_ATLAS _canvasStrings))
                    (set-field! f_fontImage this (send (get-field f_preResourceImageUtil this) jm_encapsulate_1 _image)))
                    (begin
                    (set! _FONT_ATLAS_512 "/font_512.png")
                    (set! _image (Image.jm_createImageFromInputStream_1 (send (ResourceUtil.jm_getInstance_0) jm_getResourceAsStream_1 _FONT_ATLAS_512)))
                    (send _image jm_setName_1 (get-field f_FONT_ATLAS _canvasStrings))
                    (set-field! f_fontImage this (send (get-field f_preResourceImageUtil this) jm_encapsulate_1 _image)))))
                (jreturn (get-field f_fontImage this)))
                (begin
                (jreturn (get-field f_fontImage this))))))))
    (define/public (jm_saveFontAtlasAsFile_0)
    (let ([_image JR.null][_imageLoader JR.null][_width JR.null][_height JR.null][_pixels JR.null][_imageData JR.null][_index JR.null][_row JR.null])
      (let/ec jreturn
        (set! _image (send this jm_getFontBitmap_3 JR.null (get-field f_cellSize this) (get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))
        (set! _imageLoader (ImageLoader.jnew_0))
        (set! _width (send _image jm_getWidth_0))
        (set! _height (send _image jm_getHeight_0))
        (set! _pixels (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (send _image jm_getRGB_7 _pixels 0 _width 0 0 _width _height)
        (set! _imageData (ImageData.jnew_4 _width _height 32 (PaletteData.jnew_3 #xFF0000 #xFF00 #xFF)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _pixels))
                (let/ec jcontinue
            (vector-set! _pixels _index (bitwise-and (vector-ref _pixels _index) #xFFFFFF)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row _height)
                (let/ec jcontinue
            (send _imageData jm_setPixels_5 0 _row _width _pixels (JR.i32 (* _row _width))))
                (set! _row (JR.i32 (+ _row 1))) (jloop)))))
        (set-field! f_transparentPixel _imageData (send _imageData jm_getPixel_2 0 0))
        (set-field! f_data _imageLoader (vector _imageData))
        (send _imageLoader jm_save_2 (JR.concat (get-field f_PERIOD (CommonSeps.jm_getInstance_0)) (get-field f_FONT_ATLAS (CanvasStrings.jm_getInstance_0))) (SWT.jstatic_IMAGE_PNG)))))
    (define/public (jm_getFontBitmap_3 _filename _cellSize _basicColor)
    (let ([_cellsPerRow2 JR.null][_cellsPerRow3 JR.null][_cellsPerRow4 JR.null][_cellsPerRow5 JR.null][_cellsPerRow6 JR.null][_cellsPerRow7 JR.null][_image JR.null][_graphics JR.null][_biggestHeight JR.null][_bounds JR.null][_x JR.null][_y JR.null][_index JR.null])
      (let/ec jreturn
        (set! _cellsPerRow2 (JR.i32 (* (get-field f_CELLS_PER_ROW this) 2)))
        (set! _cellsPerRow3 (JR.i32 (* (get-field f_CELLS_PER_ROW this) 3)))
        (set! _cellsPerRow4 (JR.i32 (* (get-field f_CELLS_PER_ROW this) 4)))
        (set! _cellsPerRow5 (JR.i32 (* (get-field f_CELLS_PER_ROW this) 5)))
        (set! _cellsPerRow6 (JR.i32 (* (get-field f_CELLS_PER_ROW this) 6)))
        (set! _cellsPerRow7 (JR.i32 (* (get-field f_CELLS_PER_ROW this) 7)))
        (set! _image (Image.jm_createImage_2 (get-field f_textureSize this) (get-field f_textureSize this)))
        (set! _graphics (send _image jm_getGraphics_0))
        (send _graphics jm_setColor_1 (send _basicColor jm_intValue_0))
        (set! _biggestHeight 0)
        (set! _bounds (Rectangle.jnew_3 (send (PointFactory.jm_getInstance_0) jm_createXY_2 0 0) _cellSize _cellSize))
        (set! _x 0)
        (set! _y 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (get-field f_size this))
                (let/ec jcontinue
            (vector-set! (get-field f_characterArray this) 0 (JR.className (get-field f_pattern this)))
            (vector-set! (get-field f__characterWidth this) _index (send _bounds jm_getMaxX_0))
            (when (> (JR.i32 (- (send _bounds jm_getMaxY_0) (JR.className (send _bounds jm_getPoint_0)))) _biggestHeight)
                (begin
                (set! _biggestHeight (JR.i32 (- (send _bounds jm_getMaxY_0) (JR.className (send _bounds jm_getPoint_0)))))))
            (set! _x (JR.i32 (* (remainder _index (get-field f_CELLS_PER_ROW this)) _cellSize)))
            (set! _x (JR.i32 (+ _x (arithmetic-shift _cellSize (- (bitwise-and 1 31))))))
            (set! _x (JR.i32 (- _x (arithmetic-shift (vector-ref (get-field f__characterWidth this) _index) (- (bitwise-and 1 31))))))
            (set! _y (JR.i32 (- (arithmetic-shift _cellSize (- (bitwise-and 1 31))))))
            (when (>= _index (get-field f_CELLS_PER_ROW this))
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
            (send _graphics jm_drawChar_4 (vector-ref (get-field f_characterArray this) 0) _x _y 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _image))))
    (define/public (jm_getFontWidths_2 _filename _fontSize)
    (let ([_commonStrings JR.null][_shortPatternIndex JR.null][_w JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (get-field f_size this))
                (let/ec jcontinue
            (vector-set! (get-field f_characterArray this) 0 (JR.className (get-field f_pattern this)))
            (if (eq? (vector-ref (get-field f_characterArray this) 0) 32)
                (begin
                (vector-set! (get-field f__characterWidth this) _index (JR.idiv _fontSize 4)))
                (begin
                (set! _shortPatternIndex (JR.className (get-field f_shortPattern this)))
                (set! _w (JR.i32 (+ (JR.d2i (/ (vector-ref (get-field f_widthFloatArray this) _shortPatternIndex) 75.0)) 19)))
                (vector-set! (get-field f__characterWidth this) _index _w)
                (when (or (eq? (vector-ref (get-field f_characterArray this) 0) (char->integer #\.)) (eq? (vector-ref (get-field f_characterArray this) 0) (char->integer #\1)))
                    (begin
                    (vector-set! (get-field f__characterWidth this) _index (JR.i32 (+ (vector-ref (get-field f__characterWidth this) _index) 4)))))
                (when (and (>= (vector-ref (get-field f_characterArray this) 0) (char->integer #\a)) (< (vector-ref (get-field f_characterArray this) 0) (char->integer #\k)))
                    (begin
                    (vector-set! (get-field f__characterWidth this) _index (JR.i32 (- (vector-ref (get-field f__characterWidth this) _index) 2)))))
                (when (and (>= (vector-ref (get-field f_characterArray this) 0) (char->integer #\k)) (< (vector-ref (get-field f_characterArray this) 0) (char->integer #\v)))
                    (begin
                    (vector-set! (get-field f__characterWidth this) _index (JR.i32 (- (vector-ref (get-field f__characterWidth this) _index) 4)))))
                (when (and (>= (vector-ref (get-field f_characterArray this) 0) (char->integer #\v)) (< (vector-ref (get-field f_characterArray this) 0) (char->integer #\z)))
                    (begin
                    (vector-set! (get-field f__characterWidth this) _index (JR.i32 (- (vector-ref (get-field f__characterWidth this) _index) 8)))))
                (when (eq? (vector-ref (get-field f_characterArray this) 0) (char->integer #\D))
                    (begin
                    (vector-set! (get-field f__characterWidth this) _index (JR.i32 (- (vector-ref (get-field f__characterWidth this) _index) 4)))))
                (when (and (>= (vector-ref (get-field f_characterArray this) 0) (char->integer #\A)) (<= (vector-ref (get-field f_characterArray this) 0) (char->integer #\Z)))
                    (begin
                    (vector-set! (get-field f__characterWidth this) _index (JR.i32 (- (vector-ref (get-field f__characterWidth this) _index) 2)))))))
            (vector-set! (get-field f__characterWidth this) _index (* (vector-ref (get-field f__characterWidth this) _index) (get-field f_widthScale this))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (get-field f__characterWidth this)))))))
(define (TrueTypeFontUtil.jclassValue) TrueTypeFontUtil%)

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
            (set-field! f_widthFloatArray this (JR.typedArray #\F (vector 1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 961.0 961.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 952.0 952.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0))))
            (begin
            (set-field! f_widthFloatArray this (JR.typedArray #\F (vector 1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0)))))
        (set-field! f_widthScale this (if (eq? (get-field f_scale this) 2) 1.2 1.0)))))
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



