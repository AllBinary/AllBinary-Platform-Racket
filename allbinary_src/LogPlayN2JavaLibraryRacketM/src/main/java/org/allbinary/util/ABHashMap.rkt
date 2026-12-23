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
  "../../../java/util/HashMap.rkt"
  "../../../java/util/Map.rkt"
  "../../../java/util/Set.rkt")
(provide (all-defined-out))

(define ABHashMap%
  (class HashMap%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABHashMap")
    (define/override (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_size_0)))))
    (define/override (jm_isEmpty_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_isEmpty_0)))))
    (define/override (jm_get_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_get_1 _key)))))
    (define/override (jm_containsKey_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_containsKey_1 _key)))))
    (define/override (jm_put_2 _key _value)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_put_2 _key _value)))))
    (define/override (jm_putAll_1 _map)
    (let ()
      (let/ec jreturn
        (super jm_putAll_1 _map))))
    (define/override (jm_remove_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_remove_1 _key)))))
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn
        (super jm_clear_0))))
    (define/override (jm_containsValue_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_containsValue_1 _value)))))
    (define/override (jm_keySet_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_keySet_0)))))
    (define/override (jm_entrySet_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_entrySet_0)))))
    (define/override (jm_getOrDefault_2 _key _defaultValue)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getOrDefault_2 _key _defaultValue)))))
    (define/override (jm_putIfAbsent_2 _key _value)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_putIfAbsent_2 _key _value)))))
    (define/public (jm_clone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.clone this)))))))
(define (ABHashMap.jclassValue) ABHashMap%)
(JR.registerType "ABHashMap" ABHashMap%)

(define (ABHashMap.jinit_0 this)
  (void))
(define (ABHashMap.jnew_0)
  (define this (new ABHashMap% [jclass "ABHashMap"]))
  (ABHashMap.jinit_0 this)
  this)



