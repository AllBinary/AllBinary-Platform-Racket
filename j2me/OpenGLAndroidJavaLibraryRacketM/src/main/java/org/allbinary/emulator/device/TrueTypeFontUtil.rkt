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
  "../../../../java/io/File.rkt"
  "../../../../java/io/FileOutputStream.rkt"
  "./TrueTypeFontUtilBase.rkt")
(lazy-require ["../../../../android/graphics/Bitmap.rkt" (Bitmap.jm_createBitmap_3 Bitmap.jstatic_CompressFormat Bitmap.jstatic_Config)])
(lazy-require ["../../../../android/graphics/Canvas.rkt" (Canvas.jnew_1)])
(lazy-require ["../../../../android/graphics/Paint.rkt" (Paint.jnew_0)])
(lazy-require ["../../../../android/graphics/Rect.rkt" (Rect.jnew_0)])
(lazy-require ["../../../../android/graphics/Typeface.rkt" (Typeface.jstatic_DEFAULT)])
(lazy-require ["../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/PreResourceImageUtil.rkt" (PreResourceImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLESImage.rkt" (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/microemu/android/device/AndroidImmutableImage.rkt" (AndroidImmutableImage.jm_create_1)])
(provide (all-defined-out))
(provide (all-from-out "./TrueTypeFontUtilBase.rkt"))

;TTF
(define TrueTypeFontUtil%
  (class TrueTypeFontUtilBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.emulator.device.TrueTypeFontUtil")
    (field [f_logUtil JR.null])
    (field [f_preResourceImageUtil JR.null])
    (field [f_realFontSize 0])
    (field [f_fontImage JR.null])
    (define/public (jm_saveFontAtlasAsFile_0)
    (let ([_commonStrings JR.null][_file JR.null][_path JR.null][_fos JR.null][_bitmap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_EXCEPTION _commonStrings) _e)))])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (set! _file (JR.send (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0) jm_getFilesDir_0))
            (set! _path (JR.concat (JR.str (JR.send _file jm_getAbsolutePath_0)) (JR.get-field f_FONT_ATLAS (CanvasStrings.jm_getInstance_0))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _path this (JR.get-field f_CONSTRUCTOR _commonStrings))
            (set! _fos (FileOutputStream.jnew_1 _path))
            (set! _bitmap (JR.send (JR.send (JR.get-field f_openGLBitmap (JR.get-field f_fontImage this)) jm_getImage_0) jm_getBitmap_0))
            (JR.send _bitmap jm_compress_3 (JR.get-field f_PNG (Bitmap.jstatic_CompressFormat)) 100 _fos)))))
    (define/public (jm_getFontBitmapGL_4 _gl _filename _cellSize _basicColor)
    (let ([_cellsPerRow2 JR.null][_cellsPerRow3 JR.null][_cellsPerRow4 JR.null][_cellsPerRow5 JR.null][_cellsPerRow6 JR.null][_cellsPerRow7 JR.null][_typeface JR.null][_textureSize JR.null][_bitmap JR.null][_canvas JR.null][_paint JR.null][_biggestHeight JR.null][_bounds JR.null][_x JR.null][_y JR.null][_index JR.null][_image JR.null])
      (let/ec jreturn
        (if (eq? (JR.get-field f_fontImage this) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
            (begin
            (set! _cellsPerRow2 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 2)))
            (set! _cellsPerRow3 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 3)))
            (set! _cellsPerRow4 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 4)))
            (set! _cellsPerRow5 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 5)))
            (set! _cellsPerRow6 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 6)))
            (set! _cellsPerRow7 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) 7)))
            (set! _typeface (Typeface.jstatic_DEFAULT))
            (set! _textureSize (JR.send this jm_getAsTextureSize_1 (JR.i32 (* (JR.get-field f_CELLS_PER_ROW this) _cellSize))))
            (set! _bitmap (Bitmap.jm_createBitmap_3 _textureSize _textureSize (JR.get-field f_ARGB_8888 (Bitmap.jstatic_Config))))
            (set! _canvas (Canvas.jnew_1 _bitmap))
            (set! _paint (Paint.jnew_0))
            (JR.send _paint jm_setTypeface_1 _typeface)
            (JR.send _paint jm_setTextSize_1 (JR.f32 (JR.get-field f_realFontSize this)))
            (JR.send _paint jm_setAlpha_1 (JR.castIntegral 'INT (JR.get-field f_alpha _basicColor)))
            (JR.send _paint jm_setColor_1 (JR.valueCall _basicColor 'jm_intValue_0))
            (set! _biggestHeight 0)
            (set! _bounds (Rect.jnew_0))
            (set! _x 0)
            (set! _y 0)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_size this))
                    (let/ec jcontinue
                (vector-set! (JR.get-field f_characterArray this) 0 (JR.valueCall (JR.get-field f_pattern this) 'jm_charAt_1 _index))
                (JR.send _paint jm_getTextBounds_4 (JR.get-field f_characterArray this) 0 1 _bounds)
                (vector-set! (JR.get-field f__characterWidth this) _index (JR.get-field f_right _bounds))
                (when (> (JR.i32 (- (JR.get-field f_bottom _bounds) (JR.get-field f_top _bounds))) _biggestHeight)
                    (begin
                    (set! _biggestHeight (JR.i32 (- (JR.get-field f_bottom _bounds) (JR.get-field f_top _bounds))))))
                (set! _x (JR.i32 (* (JR.irem _index (JR.get-field f_CELLS_PER_ROW this)) _cellSize)))
                (set! _x (JR.i32 (+ _x (arithmetic-shift _cellSize (- (bitwise-and 1 31))))))
                (set! _x (JR.i32 (- _x (arithmetic-shift (vector-ref (JR.get-field f__characterWidth this) _index) (- (bitwise-and 1 31))))))
                (set! _y 0)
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
                (JR.send _canvas jm_drawText_6 (JR.get-field f_characterArray this) 0 1 (JR.f32 (- (JR.f32 _x) 3.0)) (JR.f32 (- (JR.f32 _y) 6.0)) _paint))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _canvas jm_save_0)
            (set! _image (AndroidImmutableImage.jm_create_1 _bitmap))
            (JR.set-field! f_fontImage this (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _image))
            (jreturn (JR.get-field f_fontImage this)))
            (begin
            (jreturn (JR.get-field f_fontImage this)))))))
    (define/public (jm_getFontWidths_2 _filename _fontSize)
    (let ([_typeface JR.null][_paint JR.null][_bounds JR.null][_index JR.null])
      (let/ec jreturn
        (set! _typeface (Typeface.jstatic_DEFAULT))
        (set! _paint (Paint.jnew_0))
        (JR.send _paint jm_setTypeface_1 _typeface)
        (JR.send _paint jm_setTextSize_1 (JR.f32 _fontSize))
        (JR.send _paint jm_setARGB_4 255 255 255 255)
        (set! _bounds (Rect.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_size this))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_characterArray this) 0 (JR.valueCall (JR.get-field f_pattern this) 'jm_charAt_1 _index))
            (JR.send _paint jm_getTextBounds_4 (JR.get-field f_characterArray this) 0 1 _bounds)
            (if (< _index (JR.get-field f_lastCapIndex this))
                (begin
                (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\1))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (+ (JR.get-field f_right _bounds) 3))))
                    (if (or (or (or (or (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\J)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\V))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\2))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\9))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\I))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\N))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\U)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (+ (JR.get-field f_right _bounds) 1))))
                    (if (or (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\4)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\C))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\E))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\O)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 2))))
                    (if (or (or (or (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\B)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\D))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\G))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\H))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\T))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\W)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 3))))
                    (if (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\A)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\Q))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\R)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 5))))
                    (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\M))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 6))))
                    (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\m))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 8))))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.get-field f_right _bounds)))))))))))
                (begin
                (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) 32)
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (+ (JR.get-field f_right _bounds) 10))))
                    (if (or (or (or (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\l)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\i))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\j))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\.))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\!))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\|)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (+ (JR.get-field f_right _bounds) 6))))
                    (if (or (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\f)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\t))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\u))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\v)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (+ (JR.get-field f_right _bounds) 1))))
                    (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\r))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (+ (JR.get-field f_right _bounds) 2))))
                    (if (or (or (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\a)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\b))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\g))) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\u)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 1))))
                    (if (or (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\o)) (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\e)))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 2))))
                    (if (eq? (vector-ref (JR.get-field f_characterArray this) 0) (char->integer #\m))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.i32 (- (JR.get-field f_right _bounds) 7))))
                    (begin
                    (vector-set! (JR.get-field f__characterWidth this) _index (JR.get-field f_right _bounds)))))))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (vector-set! (JR.get-field f__characterWidth this) 0 (JR.i32 (- (arithmetic-shift _fontSize (- (bitwise-and 1 31))) 2)))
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
  (TrueTypeFontUtilBase.jinit_1 this 1)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_preResourceImageUtil this (PreResourceImageUtil.jm_getInstance_0))
    (set-field! f_realFontSize this 18)
    (set-field! f_fontImage this (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
    (let ()
      (let/ec jreturn
        (void))))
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



