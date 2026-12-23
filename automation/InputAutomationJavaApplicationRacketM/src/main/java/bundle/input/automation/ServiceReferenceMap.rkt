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
;; package bundle.input.automation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Collection.rkt"
  "../../../java/util/Map.rkt"
  "../../../java/util/Set.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define ServiceReferenceMap%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.ServiceReferenceMap")
    (field [f_serviceReference JR.null])
    (define/public (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_isEmpty_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_containsKey_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_containsValue_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_get_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_serviceReference this) jm_getProperty_1 _key)))))
    (define/public (jm_put_2 _key _value)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_remove_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_putAll_1 _m)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keySet_0)
    (let ([_keyStringArray JR.null])
      (let/ec jreturn
        (set! _keyStringArray (JR.send (JR.get-field f_serviceReference this) jm_getPropertyKeys_0))
        (jreturn JR.null))))
    (define/public (jm_values_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_entrySet_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (ServiceReferenceMap.jclassValue) ServiceReferenceMap%)
(JR.registerType "ServiceReferenceMap" ServiceReferenceMap%)

(define (ServiceReferenceMap.jinit_1 this _serviceReference)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_serviceReference this _serviceReference))))
(define (ServiceReferenceMap.jnew_1 _serviceReference)
  (define this (new ServiceReferenceMap% [jclass "ServiceReferenceMap"]))
  (ServiceReferenceMap.jinit_1 this _serviceReference)
  this)

(define (ServiceReferenceMap.jm_toString_1 _map)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



