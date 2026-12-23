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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(provide (all-defined-out))

(define TouchButtonLocationHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonLocationHelper")
    (field [f_totalColumns 0])
    (field [f_totalRows 0])
    (field [f_columnsRemainder 0])
    (field [f_rowsRemainder 0])
    (field [f_columnsRemainderHalf 0])
    (field [f_rowsRemainderHalf 0])
    (define/public (jm_getTotalColumns_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalColumns this)))))
    (define/public (jm_getTotalRows_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalRows this)))))
    (define/public (jm_getColumnsRemainder_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_columnsRemainder this)))))
    (define/public (jm_getRowsRemainder_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rowsRemainder this)))))
    (define/public (jm_getColumnsRemainderHalf_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_columnsRemainderHalf this)))))
    (define/public (jm_getRowsRemainderHalf_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rowsRemainderHalf this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "totalColumns: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_totalColumns this))
        (JR.send _stringBuffer jm_append_1 " totalRows: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_totalRows this))
        (JR.send _stringBuffer jm_append_1 " columnsRemainder: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_columnsRemainder this))
        (JR.send _stringBuffer jm_append_1 " rowsRemainder: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_rowsRemainder this))
        (JR.send _stringBuffer jm_append_1 " columnsRemainderHalf: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_columnsRemainderHalf this))
        (JR.send _stringBuffer jm_append_1 " rowsRemainderHalf: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_rowsRemainderHalf this))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (TouchButtonLocationHelper.jclassValue) TouchButtonLocationHelper%)
(JR.registerType "TouchButtonLocationHelper" TouchButtonLocationHelper%)

(define (TouchButtonLocationHelper.jinit_0 this)
    
    
    
    
    
    
    (let ([_buttonSize JR.null][_displayInfo JR.null])
      (let/ec jreturn
        (set! _buttonSize (JR.get-field f_STANDARD_BUTTON_SIZE (CommonButtons.jm_getInstance_0)))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (JR.set-field! f_totalColumns this (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 (JR.send _displayInfo jm_getLastWidth_0)) (JR.f32 _buttonSize)))))
        (JR.set-field! f_totalRows this (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 (JR.send _displayInfo jm_getLastHeight_0)) (JR.f32 _buttonSize)))))
        (JR.set-field! f_columnsRemainder this (JR.irem (JR.send _displayInfo jm_getLastWidth_0) _buttonSize))
        (JR.set-field! f_columnsRemainderHalf this (arithmetic-shift (JR.get-field f_columnsRemainder this) (- (bitwise-and 1 31))))
        (JR.set-field! f_rowsRemainder this (JR.irem (JR.send _displayInfo jm_getLastHeight_0) _buttonSize))
        (JR.set-field! f_rowsRemainderHalf this (arithmetic-shift (JR.get-field f_rowsRemainder this) (- (bitwise-and 1 31)))))))
(define (TouchButtonLocationHelper.jnew_0)
  (define this (new TouchButtonLocationHelper% [jclass "TouchButtonLocationHelper"]))
  (TouchButtonLocationHelper.jinit_0 this)
  this)



