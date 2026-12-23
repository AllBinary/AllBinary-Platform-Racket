#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "./ABCustomItem.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./ABCustomItem.rkt"))
(provide (all-from-out "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define CustomCustomItem%
  (class ABCustomItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.CustomCustomItem")
    (field [f_updateMyFontProcessor JR.null])
    (field [f_myFontProcessor JR.null])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (CustomCustomItem.jclassValue) CustomCustomItem%)
(JR.registerType "CustomCustomItem" CustomCustomItem%)

(JR.registerClass! CustomCustomItem% ABCustomItem% #f)

(define (CustomCustomItem.jinit_3 this _label _backgroundBasicColor _foregroundBasicColor)
  (ABCustomItem.jinit_3 this _label _backgroundBasicColor _foregroundBasicColor)
    (set-field! f_updateMyFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this))
    (let ()
      (let/ec jreturn
        (void))))
(define (CustomCustomItem.jnew_3 _label _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ABCustomItem%)
  (define this (new CustomCustomItem% [jclass "CustomCustomItem"]))
  (CustomCustomItem.jinit_3 this _label _backgroundBasicColor _foregroundBasicColor)
  this)



