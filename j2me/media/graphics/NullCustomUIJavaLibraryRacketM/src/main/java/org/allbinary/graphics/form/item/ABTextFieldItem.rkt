#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ABTextItem.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ABTextItem.rkt"))

(define ABTextFieldItem%
  (class ABTextItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABTextFieldItem")
    (field [f_font JR.null])
    (define/override (jm_getLabel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/override (jm_setLabel_1 _label)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_setString_1 _string)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setFocus_1 _state)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getFontHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_font this) jm_getHeight_0)))))
    (define/public (jm_setBackgroundBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setForegroundBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn (void))))))
(define (ABTextFieldItem.jclassValue) ABTextFieldItem%)
(JR.registerType "ABTextFieldItem" ABTextFieldItem%)

(JR.registerClass! ABTextFieldItem% ABTextItem% #f)

(define (ABTextFieldItem.jinit_10 this _canvas _visitor _label _value _maxSize _layout _altText _font _backgroundBasicColor _foregroundBasicColor)
  (ABTextItem.jinit_5 this _label _layout _altText _backgroundBasicColor _foregroundBasicColor)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_font this _font))))
(define (ABTextFieldItem.jnew_10 _canvas _visitor _label _value _maxSize _layout _altText _font _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ABTextItem%)
  (define this (new ABTextFieldItem% [jclass "ABTextFieldItem"]))
  (ABTextFieldItem.jinit_10 this _canvas _visitor _label _value _maxSize _layout _altText _font _backgroundBasicColor _foregroundBasicColor)
  this)



