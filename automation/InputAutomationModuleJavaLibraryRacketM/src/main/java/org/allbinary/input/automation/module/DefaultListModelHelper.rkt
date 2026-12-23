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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define DefaultListModelHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.DefaultListModelHelper")
    (field [f_defaultListModel JR.null])
    (field [f_vector JR.null])
    (define/public (jm_initDefaultModelList_0)
    (let ([_size JR.null][_moduleName JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_defaultListModel this (DefaultListModel.jnew_0))
        (set! _size (JR.send (JR.get-field f_vector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _moduleName (JR.send (JR.get-field f_vector this) jm_get_1 _index))
            (JR.send (JR.get-field f_defaultListModel this) jm_addElement_1 _moduleName))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getListModel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_defaultListModel this)))))
    (define/public (jm_add_1 _string)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_vector this) jm_add_1 _string))))
    (define/public (jm_remove_1 _string)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_vector this) jm_remove_1 _string))))))
(define (DefaultListModelHelper.jclassValue) DefaultListModelHelper%)
(JR.registerType "DefaultListModelHelper" DefaultListModelHelper%)

(define (DefaultListModelHelper.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_vector this (BasicArrayListD.jnew_0))
        (JR.set-field! f_defaultListModel this (DefaultListModel.jnew_0)))))
(define (DefaultListModelHelper.jnew_0)
  (define this (new DefaultListModelHelper% [jclass "DefaultListModelHelper"]))
  (DefaultListModelHelper.jinit_0 this)
  this)



