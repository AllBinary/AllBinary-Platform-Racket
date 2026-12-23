#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "./ScrollSelectionForm.rkt")
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isJ2ME_0 J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./ItemPaintableFactory.rkt" (ItemPaintableFactory.jm_getInstance_0)])
(lazy-require ["./ItemIndexPaintable.rkt" (ItemIndexPaintable.jm_getInstance_0)])
(lazy-require ["./MultipleScrollSelectionFormRectPaintable.rkt" (MultipleScrollSelectionFormRectPaintable.jnew_1)])
(lazy-require ["./FormTypeFactory.rkt" (FormTypeFactory.jm_getInstance_0)])
(lazy-require ["./MultipleScrollSelectionFormVerticalPaintable.rkt" (MultipleScrollSelectionFormVerticalPaintable.jnew_1)])
(lazy-require ["./MultipleScrollSelectionFormHorizontalPaintable.rkt" (MultipleScrollSelectionFormHorizontalPaintable.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./ScrollSelectionForm.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define MultipleScrollSelectionHorizontalForm%
  (class ScrollSelectionForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm")
    (field [f_rectPaintable JR.null])
    (field [f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable JR.null])
    (field [f_backgroundColor 0])
    (field [f_myFontProcessor JR.null])
    (field [f_logged #f])
    (field [f_fontHeight 0])
    (define/public (jm_fillRect_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_setColor_1 (JR.get-field f_backgroundColor this))
        (JR.send _graphics jm_fillRect_4 (JR.get-field f_x this) (JR.get-field f_y this) (JR.send (JR.get-field f_rectangle this) jm_getWidth_0) (JR.send (JR.get-field f_rectangle this) jm_getHeight_0)))))
    (define/override (jm_init_2 _rectangle _formType)
    (let ([_formTypeFactory JR.null])
      (let/ec jreturn
        (super jm_init_2 _rectangle _formType)
        (set! _formTypeFactory (FormTypeFactory.jm_getInstance_0))
        (if (eq? _formType (JR.get-field f_HORIZONTAL_FORM _formTypeFactory))
            (begin
            (JR.set-field! f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable this (MultipleScrollSelectionFormHorizontalPaintable.jnew_1 this)))
            (if (eq? _formType (JR.get-field f_VERTICAL_CENTER_FORM _formTypeFactory))
            (begin
            (JR.set-field! f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable this (MultipleScrollSelectionFormVerticalPaintable.jnew_1 this)))
            (if (eq? _formType (JR.get-field f_NULL_FORM_TYPE _formTypeFactory))
            (begin
            (void))
            (begin
            (raise (JR.newException "Exception" (JR.get-field f_UNK _formTypeFactory))))))))))
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_fontHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_paintHorizontal_5 _graphics _index _item _dx _dy)
    (let ([_dx2 JR.null])
      (let/ec jreturn
        (set! _dx2 (JR.i32 (+ (JR.send this jm_paintItem_5 _graphics _index _item _dx _dy) (JR.get-field f_border this))))
        (JR.send (JR.get-field f_paintable this) jm_paint_4 _graphics _index _dx _dy)
        (set! _dx _dx2)
        (jreturn _dx))))
    (define/public (jm_paintVertical_5 _graphics _index _item _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.send this jm_paintItem_5 _graphics _index _item _dx _dy)
        (JR.send (JR.get-field f_paintable this) jm_paint_4 _graphics _index _dx _dy)
        (jreturn _dx))))
    (define/override (jm_getStartIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getSelectedIndex_0)))))
    (define/override (jm_paint_1 _graphics)
    (let ([_start JR.null][_size JR.null][_dx JR.null][_dy JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_put_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PAINT (JR.get-field f_canvasStrings this)))))])
            (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
            (set! _start (JR.send this jm_getStartIndex_0))
            (set! _size (JR.send this jm_size_0))
            (set! _dx (JR.get-field f_x this))
            (set! _dy (JR.get-field f_y this))
            (JR.send (JR.get-field f_rectPaintable this) jm_paint_1 _graphics)
            (JR.send _graphics jm_drawString_4 (JR.send this jm_getTitle_0) (JR.get-field f_x this) (JR.i32 (- (JR.get-field f_y this) (JR.get-field f_fontHeight this))) 0)
            (set! _item JR.null)
            (begin
                (set! _index _start)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _item (JR.send this jm_get_1 _index))
                (when (>= _dx (JR.send (JR.get-field f_rectangle this) jm_getMaxX_0))
                    (begin
                    (if (JR.get-field f_logged this)
                        (begin
                        (void))
                        (begin
                        (JR.set-field! f_logged this #t)
                        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "painting beyond maxx: ") jm_appendint_1 (JR.send (JR.get-field f_rectangle this) jm_getMaxX_0)) jm_toString_0) this (JR.get-field f_PAINT (JR.get-field f_canvasStrings this)))))))
                (set! _dx (JR.send (JR.get-field f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable this) jm_paint_5 _graphics _index _item _dx _dy)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
(define (MultipleScrollSelectionHorizontalForm.jclassValue) MultipleScrollSelectionHorizontalForm%)
(JR.registerType "MultipleScrollSelectionHorizontalForm" MultipleScrollSelectionHorizontalForm%)

(JR.registerClass! MultipleScrollSelectionHorizontalForm% ScrollSelectionForm% #f)

(define (MultipleScrollSelectionHorizontalForm.jinit_6 this _title _items _formPaintableFactory _border _backgroundBasicColor _foregroundBasicColor)
  (ScrollSelectionForm.jinit_7 this _title _items _formPaintableFactory _border 3 _backgroundBasicColor _foregroundBasicColor)
    (set-field! f_rectPaintable this (NullPaintable.jm_getInstance_0))
    (set-field! f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable this (ItemIndexPaintable.jm_getInstance_0))
    (set-field! f_backgroundColor this (JR.valueCall (JR.get-field f_TRANSPARENT_GREY (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (set-field! f_logged this #f)
    (set-field! f_fontHeight this 0)
    (let ()
      (let/ec jreturn
        (void)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (begin
            (void))
            (begin
            (JR.set-field! f_rectPaintable this (MultipleScrollSelectionFormRectPaintable.jnew_1 this)))))))
(define (MultipleScrollSelectionHorizontalForm.jnew_6 _title _items _formPaintableFactory _border _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ScrollSelectionForm%)
  (define this (new MultipleScrollSelectionHorizontalForm% [jclass "MultipleScrollSelectionHorizontalForm"]))
  (MultipleScrollSelectionHorizontalForm.jinit_6 this _title _items _formPaintableFactory _border _backgroundBasicColor _foregroundBasicColor)
  this)

(define (MultipleScrollSelectionHorizontalForm.jm_createForm_7 _title _items _rectangle _formType _border _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ScrollSelectionForm%)
    (let ([_scrollSelectionForm JR.null])
      (let/ec jreturn
        (set! _scrollSelectionForm (MultipleScrollSelectionHorizontalForm.jnew_6 _title _items (ItemPaintableFactory.jm_getInstance_0) _border _backgroundBasicColor _foregroundBasicColor))
        (JR.send _scrollSelectionForm jm_init_2 _rectangle _formType)
        (jreturn _scrollSelectionForm))))



