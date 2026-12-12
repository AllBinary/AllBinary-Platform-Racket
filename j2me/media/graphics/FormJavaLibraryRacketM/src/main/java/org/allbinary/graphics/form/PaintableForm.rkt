#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ABCustomForm.rkt")
(lazy-require ["../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./FormTypeFactory.rkt" (FormTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ABCustomForm.rkt"))

(define PaintableForm%
  (class ABCustomForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.PaintableForm")
    (field [f_canvasStrings JR.null])
    (field [f_rectangle JR.null])
    (field [f_x 0])
    (field [f_y 0])
    (field [f_formType JR.null])
    (define/public (jm_init_2 _rectangle _formType)
    (let ([_point JR.null])
      (let/ec jreturn
        (JR.set-field! f_rectangle this _rectangle)
        (set! _point (JR.send (JR.get-field f_rectangle this) jm_getPoint_0))
        (JR.set-field! f_x this (JR.send _point jm_getX_0))
        (JR.set-field! f_y this (JR.send _point jm_getY_0))
        (JR.set-field! f_formType this _formType))))
    (define/override (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_rectangle this) jm_getWidth_0)))))))
(define (PaintableForm.jclassValue) PaintableForm%)
(JR.registerType "PaintableForm" PaintableForm%)

(JR.registerClass! PaintableForm% ABCustomForm% #f)

(define PaintableForm.jcell_NULL_PAINTABLE_FORM 'jnone)
(define (PaintableForm.jstatic_NULL_PAINTABLE_FORM)
  (JR.clinitChain ABCustomForm%)
  (when (eq? PaintableForm.jcell_NULL_PAINTABLE_FORM 'jnone) (set! PaintableForm.jcell_NULL_PAINTABLE_FORM (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  PaintableForm.jcell_NULL_PAINTABLE_FORM)
(define (PaintableForm.jsetstatic_NULL_PAINTABLE_FORM value)
  (JR.clinitChain ABCustomForm%) (set! PaintableForm.jcell_NULL_PAINTABLE_FORM value))

(define (PaintableForm.jinit_4 this _title _items _backgroundBasicColor _foregroundBasicColor)
  (ABCustomForm.jinit_4 this _title _items _backgroundBasicColor _foregroundBasicColor)
    (set-field! f_canvasStrings this (CanvasStrings.jm_getInstance_0))
    (set-field! f_rectangle this (RectangleFactory.jstatic_SINGLETON))
    
    
    (set-field! f_formType this (JR.get-field f_NULL_FORM_TYPE (FormTypeFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setSelectedIndex_1 0))))
(define (PaintableForm.jnew_4 _title _items _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ABCustomForm%)
  (define this (new PaintableForm% [jclass "PaintableForm"]))
  (PaintableForm.jinit_4 this _title _items _backgroundBasicColor _foregroundBasicColor)
  this)

(define (PaintableForm.jm_getNullPaintableForm_0)
  (JR.clinitChain ABCustomForm%)
    (let ()
      (let/ec jreturn
        (when (eq? (PaintableForm.jstatic_NULL_PAINTABLE_FORM) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! PaintableForm.jcell_NULL_PAINTABLE_FORM (PaintableForm.jnew_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.newArray JR.null 0) (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))))
        (jreturn (PaintableForm.jstatic_NULL_PAINTABLE_FORM)))))



