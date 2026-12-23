#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ABCustomItem.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ABCustomItem.rkt"))

(define ABCustomGaugeItem%
  (class ABCustomItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABCustomGaugeItem")))
(define (ABCustomGaugeItem.jclassValue) ABCustomGaugeItem%)
(JR.registerType "ABCustomGaugeItem" ABCustomGaugeItem%)

(JR.registerClass! ABCustomGaugeItem% ABCustomItem% #f)

(define ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM 'jnone)
(define (ABCustomGaugeItem.jstatic_NULL_GAUGE_ITEM)
  (JR.clinitChain ABCustomItem%)
  (when (eq? ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM 'jnone) (set! ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM (ABCustomGaugeItem.jnew_5 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) 1 0 (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))))
  ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM)
(define (ABCustomGaugeItem.jsetstatic_NULL_GAUGE_ITEM value)
  (JR.clinitChain ABCustomItem%) (set! ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM value))

(define (ABCustomGaugeItem.jinit_5 this _label _maxValue _initialValue _backgroundBasicColor _foregroundBasicColor)
  (ABCustomItem.jinit_3 this _label _backgroundBasicColor _foregroundBasicColor)
    (let ()
      (let/ec jreturn
        (void))))
(define (ABCustomGaugeItem.jnew_5 _label _maxValue _initialValue _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ABCustomItem%)
  (define this (new ABCustomGaugeItem% [jclass "ABCustomGaugeItem"]))
  (ABCustomGaugeItem.jinit_5 this _label _maxValue _initialValue _backgroundBasicColor _foregroundBasicColor)
  this)



