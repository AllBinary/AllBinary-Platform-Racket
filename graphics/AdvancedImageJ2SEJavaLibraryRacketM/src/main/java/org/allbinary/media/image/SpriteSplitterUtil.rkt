#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["./ImageUnifierProperties.rkt" (ImageUnifierProperties.jnew_0)])
(lazy-require ["./ImageUnifierCell.rkt" (ImageUnifierCell.jnew_2)])
(lazy-require ["./ImageUnifierUtil.rkt" (ImageUnifierUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define SpriteSplitterUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.SpriteSplitterUtil")
    (field [f_logUtil JR.null])
    (field [f_commonSeps JR.null])
    (field [f_commonStrings JR.null])
    (field [f_ANIMATIONS_LABELS JR.null])
    (field [f_DIRECTIONAL_ANIMATIONS JR.null])
    (field [f_HORIZONTAL_ANIMATIONS JR.null])
    (field [f_HORIZONTAL_SPRITE JR.null])
    (field [f_ROW_NAME JR.null])
    (field [f__ROW JR.null])
    (define/public (jm_process_9 _imageProcessorInput _totalFrames _totalAnimations _widthReduction _heightReduction _increaseWidth _increaseHeight _spriteType _visitor)
    (let ([_bufferedImage JR.null][_generatedBufferedImageArray JR.null][_bufferedImageArray JR.null][_totalFrames2 JR.null][_cellHeight JR.null][_cellWidth JR.null][_columns JR.null][_rows JR.null][_nameEnding JR.null][_x JR.null][_y JR.null][_index3 JR.null][_index2 JR.null][_imageUnifierProperties JR.null][_imageUnifierCell JR.null][_tempBufferedImageArray JR.null][_generatedBufferedImage JR.null][_imageUtil JR.null][_index JR.null])
      (let/ec jreturn
        (set! _bufferedImage JR.null)
        (set! _generatedBufferedImageArray JR.null)
        (set! _bufferedImageArray (JR.send _imageProcessorInput jm_getBufferedImageArray_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                (let/ec jcontinue
            (set! _bufferedImage (vector-ref _bufferedImageArray _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _spriteType this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (if (eq? _spriteType (JR.get-field f_HORIZONTAL_SPRITE this))
                (begin
                (set! _cellHeight (JR.idiv (JR.send _bufferedImage jm_getHeight_0) _totalAnimations))
                (set! _cellWidth (JR.idiv (JR.send _bufferedImage jm_getWidth_0) _totalFrames))
                (set! _columns _totalFrames)
                (set! _rows _totalAnimations)
                (set! _generatedBufferedImageArray (JR.newArray JR.null _rows _columns))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Processing Individual Cells columns: " (JR.str _columns)) " rows: ") (JR.str _rows)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Processing Individual Cells cellHeight: " (JR.str _cellHeight)) " cellWidth: ") (JR.str _cellWidth)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (set! _imageUtil (ImageUtil.jm_getInstance_0))
                (set! _nameEnding JR.null)
                (set! _x 0)
                (set! _y 0)
                (begin
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (< _index2 _rows)
                        (let/ec jcontinue
                    (set! _y (JR.i32 (* _cellHeight _index2)))
                    (begin
                        (set! _index3 0)
                        (let/ec jbreak (let jloop () (when (< _index3 _columns)
                            (let/ec jcontinue
                        (set! _x (JR.i32 (* _cellWidth _index3)))
                        (vector-set! (vector-ref _generatedBufferedImageArray _index2) _index3 (JR.send _bufferedImage jm_getSubimage_4 (JR.i32 (+ _x _widthReduction)) (JR.i32 (+ _y _heightReduction)) (JR.i32 (- _cellWidth (JR.i32 (* _widthReduction 2)))) (JR.i32 (- _cellHeight (JR.i32 (* _heightReduction 2))))))
                        (when (or (not (= _increaseWidth 0)) (not (= _increaseHeight 0)))
                            (begin
                            (vector-set! (vector-ref _generatedBufferedImageArray _index2) _index3 (JR.send _imageUtil jm_createBufferedImageAllowTranslate_5 (vector-ref (vector-ref _generatedBufferedImageArray _index2) _index3) (JR.i32 (+ _cellWidth _increaseWidth)) (JR.i32 (+ _cellHeight _increaseHeight)) #f #t))))
                        (set! _nameEnding (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_appendint_1 _index2) jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))) jm_appendint_1 _index3) jm_toString_0))
                        (JR.send _visitor jm_visit_3 (vector-ref (vector-ref _generatedBufferedImageArray _index2) _index3) _nameEnding _index))
                            (set! _index3 (JR.i32 (+ _index3 1))) (jloop))))))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing Rows from Cells" this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (set! _imageUnifierProperties (ImageUnifierProperties.jnew_0))
                (JR.send _imageUnifierProperties jm_setRows_1 (Integer.jm_valueOf_1 1))
                (JR.send _imageUnifierProperties jm_setColumns_1 (Integer.jm_valueOf_1 _columns))
                (set! _imageUnifierCell (ImageUnifierCell.jnew_2 (Integer.jm_valueOf_1 (JR.i32 (- _cellWidth (JR.i32 (* 2 _widthReduction))))) (Integer.jm_valueOf_1 (JR.i32 (- _cellHeight (JR.i32 (* 2 _heightReduction)))))))
                (JR.send _imageUnifierProperties jm_setImageUnifierCell_1 _imageUnifierCell)
                (begin
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (< _index2 _rows)
                        (let/ec jcontinue
                    (set! _y (JR.i32 (* _cellHeight _index2)))
                    (set! _tempBufferedImageArray (JR.newArray JR.null _columns))
                    (begin
                        (set! _index3 0)
                        (let/ec jbreak (let jloop () (when (< _index3 _columns)
                            (let/ec jcontinue
                        (vector-set! _tempBufferedImageArray _index3 (vector-ref (vector-ref _generatedBufferedImageArray _index2) _index3))
                        (set! _nameEnding (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_appendint_1 _index2) jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))) jm_appendint_1 1) jm_append_1 (JR.get-field f__ROW this)) jm_toString_0)))
                            (set! _index3 (JR.i32 (+ _index3 1))) (jloop)))))
                    (set! _generatedBufferedImage (JR.send (ImageUnifierUtil.jm_getInstance_0) jm_getImage_2 _tempBufferedImageArray _imageUnifierProperties))
                    (JR.send _visitor jm_visit_3 _generatedBufferedImage _nameEnding _index))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (if (eq? _spriteType (JR.get-field f_HORIZONTAL_ANIMATIONS this))
                (begin
                (void))
                (when (eq? _spriteType (JR.get-field f_DIRECTIONAL_ANIMATIONS this))
                (begin
                (set! _totalFrames2 4)
                (set! _cellHeight (JR.idiv (JR.send _bufferedImage jm_getHeight_0) _totalFrames2))
                (set! _cellWidth (JR.idiv (JR.send _bufferedImage jm_getWidth_0) _totalAnimations))
                (set! _columns _totalAnimations)
                (set! _rows _totalFrames2)
                (set! _generatedBufferedImageArray (JR.newArray JR.null _rows _columns))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing Individual Cells for each Direction" this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (set! _nameEnding JR.null)
                (set! _x 0)
                (set! _y 0)
                (begin
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (< _index2 _rows)
                        (let/ec jcontinue
                    (set! _y (JR.i32 (* _cellHeight _index2)))
                    (begin
                        (set! _index3 0)
                        (let/ec jbreak (let jloop () (when (< _index3 _columns)
                            (let/ec jcontinue
                        (set! _x (JR.i32 (* _cellWidth _index3)))
                        (vector-set! (vector-ref _generatedBufferedImageArray _index2) _index3 (JR.send _bufferedImage jm_getSubimage_4 (JR.i32 (+ _x _widthReduction)) (JR.i32 (+ _y _heightReduction)) (JR.i32 (- _cellWidth (JR.i32 (* _widthReduction 2)))) (JR.i32 (- _cellHeight (JR.i32 (* _heightReduction 2))))))
                        (when (or (not (= _increaseWidth 0)) (not (= _increaseHeight 0)))
                            (begin
                            (vector-set! (vector-ref _generatedBufferedImageArray _index2) _index3 (JR.send (ImageUtil.jm_getInstance_0) jm_createBufferedImageAllowTranslate_5 (vector-ref (vector-ref _generatedBufferedImageArray _index2) _index3) (JR.i32 (+ _cellWidth _increaseWidth)) (JR.i32 (+ _cellHeight _increaseHeight)) #f #t))))
                        (set! _nameEnding (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (vector-ref (JR.get-field f_DIRECTION_NAME (JR.get-field f_commonStrings this)) _index2)) jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))) jm_appendint_1 _index3) jm_toString_0))
                        (JR.send _visitor jm_visit_3 (vector-ref (vector-ref _generatedBufferedImageArray _index2) _index3) _nameEnding _index))
                            (set! _index3 (JR.i32 (+ _index3 1))) (jloop))))))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
                (set! _imageUnifierProperties (ImageUnifierProperties.jnew_0))
                (JR.send _imageUnifierProperties jm_setRows_1 (Integer.jm_valueOf_1 1))
                (JR.send _imageUnifierProperties jm_setColumns_1 (Integer.jm_valueOf_1 _columns))
                (set! _imageUnifierCell (ImageUnifierCell.jnew_2 (JR.i32 (+ (Integer.jm_valueOf_1 (JR.i32 (- _cellWidth (JR.i32 (* 2 _widthReduction))))) _increaseWidth)) (Integer.jm_valueOf_1 (JR.i32 (+ (JR.i32 (- _cellHeight (JR.i32 (* 2 _heightReduction)))) _increaseHeight)))))
                (JR.send _imageUnifierProperties jm_setImageUnifierCell_1 _imageUnifierCell)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing Rows from Cells for each Direction" this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (begin
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (< _index2 _rows)
                        (let/ec jcontinue
                    (set! _y (JR.i32 (* _cellHeight _index2)))
                    (set! _tempBufferedImageArray (JR.newArray JR.null _columns))
                    (begin
                        (set! _index3 0)
                        (let/ec jbreak (let jloop () (when (< _index3 _columns)
                            (let/ec jcontinue
                        (vector-set! _tempBufferedImageArray _index3 (vector-ref (vector-ref _generatedBufferedImageArray _index2) _index3))
                        (set! _nameEnding (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (vector-ref (JR.get-field f_DIRECTION_NAME (JR.get-field f_commonStrings this)) _index2)) jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))) jm_appendint_1 1) jm_append_1 (JR.get-field f__ROW this)) jm_toString_0)))
                            (set! _index3 (JR.i32 (+ _index3 1))) (jloop)))))
                    (set! _generatedBufferedImage (JR.send (ImageUnifierUtil.jm_getInstance_0) jm_getImage_2 _tempBufferedImageArray _imageUnifierProperties))
                    (JR.send _visitor jm_visit_3 _generatedBufferedImage _nameEnding _index))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (SpriteSplitterUtil.jclassValue) SpriteSplitterUtil%)
(JR.registerType "SpriteSplitterUtil" SpriteSplitterUtil%)

(define SpriteSplitterUtil.jcell_instance 'jnone)
(define (SpriteSplitterUtil.jstatic_instance)
  (when (eq? SpriteSplitterUtil.jcell_instance 'jnone) (set! SpriteSplitterUtil.jcell_instance (SpriteSplitterUtil.jnew_0)))
  SpriteSplitterUtil.jcell_instance)
(define (SpriteSplitterUtil.jsetstatic_instance value) (set! SpriteSplitterUtil.jcell_instance value))

(define (SpriteSplitterUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_ANIMATIONS_LABELS this (vector "Row Total:" "Column Total:" "Column Total:" "Row Total:" "Column Total:" "Row Total:"))
    (set-field! f_DIRECTIONAL_ANIMATIONS this "Directional DLRU")
    (set-field! f_HORIZONTAL_ANIMATIONS this "Horizontal Animations")
    (set-field! f_HORIZONTAL_SPRITE this "Horizontal A=R=Y F=C=X")
    (set-field! f_ROW_NAME this (vector "idle" "walk" "attack" "defeat"))
    (set-field! f__ROW this "_row")
  (void))
(define (SpriteSplitterUtil.jnew_0)
  (define this (new SpriteSplitterUtil% [jclass "SpriteSplitterUtil"]))
  (SpriteSplitterUtil.jinit_0 this)
  this)

(define (SpriteSplitterUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SpriteSplitterUtil.jstatic_instance)))))



