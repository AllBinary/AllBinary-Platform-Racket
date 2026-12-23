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
;; package org.allbinary.logic.io.file.visitor

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"))

(define BooleanFileVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.visitor.BooleanFileVisitor")
    (field [f_commonStrings JR.null])
    (field [f_filterStringBasicArrayList JR.null])
    (define/public (jm_visit_1 jp1)
      (cond
        [(and #t)
         ((lambda (_anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_visit_1 _anyType))))) jp1)]
        [else
         ((lambda (_file)
    (let ([_list JR.null][_size JR.null][_nextFileFilterString JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send this jm_getFilterStringBasicArrayList_0))
        (set! _size (JR.send _list jm_size_0))
        (set! _nextFileFilterString JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextFileFilterString (JR.send _list jm_get_1 _index))
            (when (JR.valueCall (JR.send this jm_visit_2 _file _nextFileFilterString) 'jm_booleanValue_0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f)))) jp1)]))
    (define/public (jm_getFilterStringBasicArrayList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_filterStringBasicArrayList this)))))
    (define/public (jm_setFilterStringBasicArrayList_1 _filterStringBasicArrayList)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_filterStringBasicArrayList this _filterStringBasicArrayList))))
    (define/public (jm_visit_2 _file _fileNameString)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (BooleanFileVisitor.jclassValue) BooleanFileVisitor%)
(JR.registerType "BooleanFileVisitor" BooleanFileVisitor%)

(define (BooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setFilterStringBasicArrayList_1 _filterStringBasicArrayList)
        (PreLogUtil.jm_put_3 (JR.concat "Filter BasicArrayList: " (JR.send (JR.send this jm_getFilterStringBasicArrayList_0) jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (BooleanFileVisitor.jnew_1 _filterStringBasicArrayList)
  (define this (new BooleanFileVisitor% [jclass "BooleanFileVisitor"]))
  (BooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  this)



