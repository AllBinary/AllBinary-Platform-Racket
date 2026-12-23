#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.capital.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define CapitalEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.capital.event.CapitalEvent")
    (field [f_value 0])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "CapitalEvent: Value: \n")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getValue_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this _value))))))
(define (CapitalEvent.jclassValue) CapitalEvent%)
(JR.registerType "CapitalEvent" CapitalEvent%)

(JR.registerClass! CapitalEvent% AllBinaryEventObject% #f)

(define (CapitalEvent.jinit_1 this _anyType)
  (AllBinaryEventObject.jinit_1 this _anyType)
    
    (let ()
      (let/ec jreturn
        (void))))
(define (CapitalEvent.jnew_1 _anyType)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new CapitalEvent% [jclass "CapitalEvent"]))
  (CapitalEvent.jinit_1 this _anyType)
  this)



