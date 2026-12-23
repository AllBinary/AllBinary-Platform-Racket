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
;; package org.allbinary.media.image.analysis

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Color.rkt"
  "./ColorRangeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ColorRangeInterface.rkt"))

(define ColorRange%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ColorRange")
    (field [f_minRed 0])
    (field [f_maxRed 0])
    (field [f_minGreen 0])
    (field [f_maxGreen 0])
    (field [f_minBlue 0])
    (field [f_maxBlue 0])
    (define/public (jm_getMinRed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minRed this)))))
    (define/public (jm_setMinRed_1 _minRed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minRed this _minRed))))
    (define/public (jm_getMaxRed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxRed this)))))
    (define/public (jm_setMaxRed_1 _maxRed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxRed this _maxRed))))
    (define/public (jm_getMinGreen_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minGreen this)))))
    (define/public (jm_setMinGreen_1 _minGreen)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minGreen this _minGreen))))
    (define/public (jm_getMaxGreen_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxGreen this)))))
    (define/public (jm_setMaxGreen_1 _maxGreen)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxGreen this _maxGreen))))
    (define/public (jm_getMinBlue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minBlue this)))))
    (define/public (jm_setMinBlue_1 _minBlue)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minBlue this _minBlue))))
    (define/public (jm_getMaxBlue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxBlue this)))))
    (define/public (jm_setMaxBlue_1 _maxBlue)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxBlue this _maxBlue))))
    (define/public (jm_isInRange_1 _color)
    (let ()
      (let/ec jreturn
        (if (and (and (and (and (and (>= (JR.send _color jm_getRed_0) (JR.send this jm_getMinRed_0)) (<= (JR.send _color jm_getRed_0) (JR.send this jm_getMaxRed_0))) (>= (JR.send _color jm_getGreen_0) (JR.send this jm_getMinGreen_0))) (<= (JR.send _color jm_getGreen_0) (JR.send this jm_getMaxGreen_0))) (>= (JR.send _color jm_getBlue_0) (JR.send this jm_getMinBlue_0))) (<= (JR.send _color jm_getBlue_0) (JR.send this jm_getMaxBlue_0)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "getMinRed(): ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getMinRed_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getMaxRed(): ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getMaxRed_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getMinGreen(): ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getMinGreen_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getMaxGreen(): ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getMaxGreen_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getMinBlue(): ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getMinGreen_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getMaxBlue(): ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getMaxBlue_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (ColorRange.jclassValue) ColorRange%)
(JR.registerType "ColorRange" ColorRange%)

(define (ColorRange.jinit_0 this)
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minRed this 0)
        (JR.set-field! f_maxRed this 0)
        (JR.set-field! f_minGreen this 0)
        (JR.set-field! f_maxGreen this 0)
        (JR.set-field! f_minBlue this 0)
        (JR.set-field! f_maxBlue this 0))))
(define (ColorRange.jnew_0)
  (define this (new ColorRange% [jclass "ColorRange"]))
  (ColorRange.jinit_0 this)
  this)



