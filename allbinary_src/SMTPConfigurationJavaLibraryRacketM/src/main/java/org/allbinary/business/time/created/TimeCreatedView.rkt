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
;; package org.allbinary.business.time.created

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createTextNode_3)])
(lazy-require ["./TimeCreated.rkt" (TimeCreated.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define TimeCreatedView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.time.created.TimeCreatedView")
    (field [f_timeCreated JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createTextNode_3 _document (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)) (JR.send (JR.send this jm_getTimeCreated_0) jm_toString_0))))))
    (define/public (jm_getTimeCreated_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeCreated this)))))
    (define/public (jm_setTimeCreated_1 _timeCreated)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeCreated this _timeCreated))))))
(define (TimeCreatedView.jclassValue) TimeCreatedView%)
(JR.registerType "TimeCreatedView" TimeCreatedView%)

(define (TimeCreatedView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "TimeCreated"))
         ((lambda (_timeCreated)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTimeCreated_1 _timeCreated)))) jp1)]
        [else
         ((lambda (_node)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTimeCreated_1 (TimeCreated.jnew_1 (DomNodeHelper.jm_getTextNodeValue_1 _node)))))) jp1)]))

(define (TimeCreatedView.jnew_1 jp1)
  (define this (new TimeCreatedView% [jclass "TimeCreatedView"]))
  (TimeCreatedView.jinit_1 this jp1)
  this)



