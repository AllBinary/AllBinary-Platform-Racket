#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.util

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Vector.rkt")
(provide (all-defined-out))

(define ABVector%
  (class Vector%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABVector")
    (define/override (jm_ensureCapacity_1 _minCapacity)
    (let ()
      (let/ec jreturn
        (super jm_ensureCapacity_1 _minCapacity))))
    (define/override (jm_capacity_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_capacity_0)))))
    (define/override (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_size_0)))))
    (define/override (jm_isEmpty_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_isEmpty_0)))))
    (define/override (jm_contains_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_contains_1 _obj)))))
    (define/override (jm_indexOf_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_indexOf_1 _obj)))))
    (define/override (jm_lastIndexOf_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_lastIndexOf_1 _obj)))))
    (define/override (jm_elementAt_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_elementAt_1 _index)))))
    (define/override (jm_firstElement_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_firstElement_0)))))
    (define/override (jm_lastElement_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_lastElement_0)))))
    (define/override (jm_setElementAt_2 _obj _index)
    (let ()
      (let/ec jreturn
        (super jm_setElementAt_2 _obj _index))))
    (define/override (jm_removeElementAt_1 _index)
    (let ()
      (let/ec jreturn
        (super jm_removeElementAt_1 _index))))
    (define/override (jm_addElement_1 _obj)
    (let ()
      (let/ec jreturn
        (super jm_addElement_1 _obj))))
    (define/override (jm_insertElementAt_2 _obj _index)
    (let ()
      (let/ec jreturn
        (super jm_insertElementAt_2 _obj _index))))
    (define/override (jm_removeElement_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_removeElement_1 _obj)))))
    (define/override (jm_removeAllElements_0)
    (let ()
      (let/ec jreturn
        (super jm_removeAllElements_0))))
    (define/public (jm_clone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.clone this)))))
    (define/override (jm_toArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_toArray_0)))))
    (define/override (jm_set_2 _index _element)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_set_2 _index _element)))))
    (define/override (jm_add_1 _element)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_add_1 _element)))))
    (define/override (jm_remove_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_index)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_remove_1 _index))))) jp1)]
        [else
         ((lambda (_obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_remove_1 _obj))))) jp1)]))
    (define/override (jm_add_2 _index _element)
    (let ()
      (let/ec jreturn
        (super jm_add_2 _index _element))))
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn
        (super jm_clear_0))))
    (define/override (jm_equals_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_equals_1 _obj)))))
    (define/override (jm_hashCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_hashCode_0)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_toString_0)))))
    (define/override (jm_removeRange_2 _fromIndex _toIndex)
    (let ()
      (let/ec jreturn
        (super jm_removeRange_2 _fromIndex _toIndex))))))
(define (ABVector.jclassValue) ABVector%)
(JR.registerType "ABVector" ABVector%)

(define (ABVector.jinit_0 this)
  (void))
(define (ABVector.jnew_0)
  (define this (new ABVector% [jclass "ABVector"]))
  (ABVector.jinit_0 this)
  this)



