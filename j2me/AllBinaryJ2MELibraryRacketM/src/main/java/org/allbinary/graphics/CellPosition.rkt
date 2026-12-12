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
;; package org.allbinary.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/graph/V.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/graph/V.rkt"))

(define CellPosition%
  (class V%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.CellPosition")
    (field [f_id 0])
    (field [f_column 0])
    (field [f_row 0])
    (define/public (jm_getColumn_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_column this)))))
    (define/public (jm_getRow_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_row this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (CellPosition.jm_toStringColRow_2 (JR.send this jm_getColumn_0) (JR.send this jm_getRow_0))))))
    (define/override (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))))
(define (CellPosition.jclassValue) CellPosition%)
(JR.registerType "CellPosition" CellPosition%)

(JR.registerClass! CellPosition% V% #f)

(define (CellPosition.jinit_4 this _column _row _columns _rows)
  (V.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_column this _column)
        (JR.set-field! f_row this _row)
        (JR.set-field! f_id this (JR.i32 (+ (JR.i32 (* _row _columns)) _column))))))
(define (CellPosition.jnew_4 _column _row _columns _rows)
  (JR.clinitChain V%)
  (define this (new CellPosition% [jclass "CellPosition"]))
  (CellPosition.jinit_4 this _column _row _columns _rows)
  this)

(define (CellPosition.jm_toStringCellPosition_1 _basicGeographicMapCellPosition)
  (JR.clinitChain V%)
    (let ()
      (let/ec jreturn
        (jreturn (CellPosition.jm_toStringColRow_2 (JR.send _basicGeographicMapCellPosition jm_getColumn_0) (JR.send _basicGeographicMapCellPosition jm_getRow_0))))))

(define (CellPosition.jm_toStringColRow_2 _i_column _i_row)
  (JR.clinitChain V%)
    (let ([_stringBuffer JR.null][_commonSeps JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PARENTHESIS_OPEN _commonSeps))
        (JR.send _stringBuffer jm_appendint_1 _i_column)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA _commonSeps))
        (JR.send _stringBuffer jm_appendint_1 _i_row)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PARENTHESIS_CLOSE _commonSeps))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



