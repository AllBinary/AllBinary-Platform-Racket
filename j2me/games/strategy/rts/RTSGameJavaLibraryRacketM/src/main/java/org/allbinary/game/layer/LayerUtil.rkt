#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define LayerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.LayerUtil")))
(define (LayerUtil.jclassValue) LayerUtil%)
(JR.registerType "LayerUtil" LayerUtil%)

(define LayerUtil.jcell_HASHTABLE 'jnone)
(define (LayerUtil.jstatic_HASHTABLE)
  (when (eq? LayerUtil.jcell_HASHTABLE 'jnone) (set! LayerUtil.jcell_HASHTABLE "Hashtable: "))
  LayerUtil.jcell_HASHTABLE)
(define (LayerUtil.jsetstatic_HASHTABLE value) (set! LayerUtil.jcell_HASHTABLE value))

(define (LayerUtil.jinit_0 this)
  (void))
(define (LayerUtil.jnew_0)
  (define this (new LayerUtil% [jclass "LayerUtil"]))
  (LayerUtil.jinit_0 this)
  this)

(define (LayerUtil.jm_toString_4 _hashtable _x _y _z)
    (let ([_commonSeps JR.null][_positionStrings JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _positionStrings (PositionStrings.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (LayerUtil.jstatic_HASHTABLE))
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _hashtable))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_X_LABEL _positionStrings))
        (JR.send _stringBuffer jm_appendint_1 _x)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_Y_LABEL _positionStrings))
        (JR.send _stringBuffer jm_appendint_1 _y)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_Z_LABEL _positionStrings))
        (JR.send _stringBuffer jm_appendint_1 _z)
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



