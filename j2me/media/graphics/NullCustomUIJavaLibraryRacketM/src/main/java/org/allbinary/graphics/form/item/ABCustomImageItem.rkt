#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ABCustomItem.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(provide (all-defined-out))
(provide (all-from-out "./ABCustomItem.rkt"))

(define ABCustomImageItem%
  (class ABCustomItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABCustomImageItem")
    (field [f_yOffset 0])
    (define/public (jm_getImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullImage.jstatic_NULL_IMAGE)))))))
(define (ABCustomImageItem.jclassValue) ABCustomImageItem%)
(JR.registerType "ABCustomImageItem" ABCustomImageItem%)

(JR.registerClass! ABCustomImageItem% ABCustomItem% #f)

(define (ABCustomImageItem.jinit_6 this _label _image _layout _altText _basicColor _yOffset)
  (ABCustomItem.jinit_3 this _label _basicColor _basicColor)
    (set-field! f_yOffset this 0)
    (let ()
      (let/ec jreturn
        (void))))
(define (ABCustomImageItem.jnew_6 _label _image _layout _altText _basicColor _yOffset)
  (JR.clinitChain ABCustomItem%)
  (define this (new ABCustomImageItem% [jclass "ABCustomImageItem"]))
  (ABCustomImageItem.jinit_6 this _label _image _layout _altText _basicColor _yOffset)
  this)



