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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define ColorAverage%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ColorAverage")
    (field [f_avgRed 0.0])
    (field [f_avgGreen 0.0])
    (field [f_avgBlue 0.0])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "getAvgRed(): ")
        (JR.send _stringBuffer jm_appendfloat_1 (JR.send this jm_getAvgRed_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getAvgRed(): ")
        (JR.send _stringBuffer jm_appendfloat_1 (JR.send this jm_getAvgRed_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "getAvgGreen(): ")
        (JR.send _stringBuffer jm_appendfloat_1 (JR.send this jm_getAvgGreen_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getAvgRed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_avgRed this)))))
    (define/public (jm_setAvgRed_1 _avgRed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_avgRed this _avgRed))))
    (define/public (jm_getAvgGreen_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_avgGreen this)))))
    (define/public (jm_setAvgGreen_1 _avgGreen)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_avgGreen this _avgGreen))))
    (define/public (jm_getAvgBlue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_avgBlue this)))))
    (define/public (jm_setAvgBlue_1 _avgBlue)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_avgBlue this _avgBlue))))))
(define (ColorAverage.jclassValue) ColorAverage%)
(JR.registerType "ColorAverage" ColorAverage%)

(define (ColorAverage.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setAvgRed_1 0)
        (JR.send this jm_setAvgGreen_1 0)
        (JR.send this jm_setAvgBlue_1 0))))
(define (ColorAverage.jnew_0)
  (define this (new ColorAverage% [jclass "ColorAverage"]))
  (ColorAverage.jinit_0 this)
  this)



