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
;; package org.allbinary.input.automation.module.game

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "../../../../../../java/lang/Double.rkt"
  "./MeteredGameObjectInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./GraphicsAnalysisUtil.rkt" (GraphicsAnalysisUtil.jm_getNominator_4)])
(provide (all-defined-out))
(provide (all-from-out "./MeteredGameObjectInterface.rkt"))

(define MeteredGameObject%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.MeteredGameObject")
    (field [f_ratios JR.null])
    (field [f_good #f])
    (field [f_dropping #f])
    (field [f_minX JR.null])
    (field [f_maxX JR.null])
    (field [f_y JR.null])
    (field [f_size JR.null])
    (field [f_RATIOS_LABEL JR.null])
    (field [f_IS_GOOD_LABEL JR.null])
    (field [f_IS_DROPPPING_LABEL JR.null])
    (define/public (jm_isGood_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_good this)))))
    (define/public (jm_setGood_1 _good)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_good this _good))))
    (define/public (jm_isDropping_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dropping this)))))
    (define/public (jm_setDropping_1 _dropping)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dropping this _dropping))))
    (define/public (jm_getRatios_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ratios this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_commonSeps JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_RATIOS_LABEL this))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send this jm_getRatios_0)))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 (JR.toString (vector-ref (JR.send this jm_getRatios_0) _index)))
            (when (< _index (JR.i32 (- (JR.length (JR.send this jm_getRatios_0)) 1)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA_SEP _commonSeps)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IS_GOOD_LABEL this))
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isGood_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IS_DROPPPING_LABEL this))
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isDropping_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_setRatios_1 _ratios)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ratios this _ratios))))
    (define/public (jm_getMinX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minX this)))))
    (define/public (jm_setMinX_1 _minX)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minX this _minX))))
    (define/public (jm_getMaxX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxX this)))))
    (define/public (jm_setMaxX_1 _maxX)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxX this _maxX))))
    (define/public (jm_getY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_y this)))))
    (define/public (jm_setY_1 _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_y this _y))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_size this)))))
    (define/public (jm_setSize_1 _size)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_size this _size))))))
(define (MeteredGameObject.jclassValue) MeteredGameObject%)
(JR.registerType "MeteredGameObject" MeteredGameObject%)

(define (MeteredGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
    
    (set-field! f_good this #f)
    (set-field! f_dropping this #f)
    
    
    
    
    (set-field! f_RATIOS_LABEL this "Ratios: ")
    (set-field! f_IS_GOOD_LABEL this "isGood: ")
    (set-field! f_IS_DROPPPING_LABEL this "isDropping: ")
    (let ([_nominator JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_setRatios_1 (JR.newArray JR.null (JR.length _bufferedImage)))
        (JR.send this jm_setMinX_1 _minX)
        (JR.send this jm_setMaxX_1 _maxX)
        (JR.send this jm_setY_1 _y)
        (JR.send this jm_setSize_1 (JR.i32 (- _maxX _minX)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImage))
                (let/ec jcontinue
            (set! _nominator (GraphicsAnalysisUtil.jm_getNominator_4 (vector-ref _bufferedImage _index) (JR.send this jm_getMinX_0) (JR.send this jm_getMaxX_0) (JR.send this jm_getY_0)))
            (vector-set! (JR.send this jm_getRatios_0) _index (JR.fdiv _nominator (JR.send this jm_getSize_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (if (> (JR.valueCall (vector-ref (JR.send this jm_getRatios_0) (JR.i32 (- (JR.length _bufferedImage) 1))) 'jm_doubleValue_0) (JR.f32 0.93))
            (begin
            (JR.send this jm_setGood_1 #t))
            (begin
            (JR.send this jm_setGood_1 #f)))
        (if (< (JR.valueCall (vector-ref (JR.send this jm_getRatios_0) (JR.i32 (- (JR.length _bufferedImage) 1))) 'jm_doubleValue_0) (JR.valueCall (vector-ref (JR.send this jm_getRatios_0) 0) 'jm_doubleValue_0))
            (begin
            (JR.send this jm_setDropping_1 #t))
            (begin
            (JR.send this jm_setDropping_1 #f))))))
(define (MeteredGameObject.jnew_4 _bufferedImage _minX _maxX _y)
  (define this (new MeteredGameObject% [jclass "MeteredGameObject"]))
  (MeteredGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
  this)



