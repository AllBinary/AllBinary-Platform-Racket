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
;; package org.allbinary.business.user

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./UserData.rkt" (UserData.jstatic_PASSWORD UserData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UserDomNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.UserDomNode")
    (field [f_dataMappingInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_EMPTY_STRING JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _EMPTY_STRING (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (set! _hashMap (JR.send (JR.get-field f_dataMappingInterface this) jm_toHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _EMPTY_STRING)
        (JR.send _hashMap jm_put_2 (JR.get-field f_ENCRYPTION (EntryData.jm_getInstance_0)) _EMPTY_STRING)
        (JR.send _hashMap jm_put_2 (UserData.jstatic_PASSWORD) _EMPTY_STRING)
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (UserData.jstatic_NAME) _hashMap)))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (UserDomNode.jclassValue) UserDomNode%)
(JR.registerType "UserDomNode" UserDomNode%)

(define (UserDomNode.jinit_1 this _dataMappingInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dataMappingInterface this _dataMappingInterface))))
(define (UserDomNode.jnew_1 _dataMappingInterface)
  (define this (new UserDomNode% [jclass "UserDomNode"]))
  (UserDomNode.jinit_1 this _dataMappingInterface)
  this)



