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
;; package org.allbinary.input.automation.module.generic.configuration.profile

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createTextNode_3)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./GenericProfileDataWorkerData.rkt" (GenericProfileDataWorkerData.jstatic_NAME)])
(lazy-require ["./GenericProfileDataWorkerType.rkt" (GenericProfileDataWorkerType.jm_getInstance_1)])
(lazy-require ["./GenericProfileData.rkt" (GenericProfileData.jstatic_NAME)])
(provide (all-defined-out))

(define GenericProfile%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_vector JR.null])
    (field [f_genericProfileActions JR.null])
    (define/public (jm_getGenericProfileDataWorkerTypeVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_vector this)))))
    (define/public (jm_add_1 _genericProfileDataWorkerType)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_vector this) jm_contains_1 _genericProfileDataWorkerType))
            (begin
            (JR.send (JR.get-field f_vector this) jm_add_1 _genericProfileDataWorkerType))))))
    (define/public (jm_remove_1 _genericProfileDataWorkerType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_vector this) jm_remove_1 _genericProfileDataWorkerType))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_size JR.null][_genericProfileDataWorkerType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createTextNode_3 _document (GenericProfileData.jstatic_NAME) (JR.get-field f_name this)))
        (set! _size (JR.send (JR.get-field f_vector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _genericProfileDataWorkerType (JR.send (JR.get-field f_vector this) jm_get_1 _index))
            (JR.send _node jm_appendChild_1 (JR.send _genericProfileDataWorkerType jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getGenericProfileActions_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActions this)))))
    (define/public (jm_setGenericProfileActions_1 _genericProfileActions)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActions this _genericProfileActions))))))
(define (GenericProfile.jclassValue) GenericProfile%)
(JR.registerType "GenericProfile" GenericProfile%)

(define (GenericProfile.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.set-field! f_vector this (BasicArrayListD.jnew_0))))) jp1)]
        [else
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_nodeList JR.null][_profileNode JR.null][_genericProfileDataWorkerType JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_setName_1 (DomNodeHelper.jm_getTextNodeValue_1 _node))
        (JR.set-field! f_vector this (BasicArrayListD.jnew_0))
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Name: " (JR.send this jm_getName_0)) " Child Nodes: ") (JR.str (JR.send _nodeList jm_getLength_0))) this "Contructor")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _profileNode (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send (JR.send _profileNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileDataWorkerData.jstatic_NAME)) 0)
                (begin
                (set! _genericProfileDataWorkerType (GenericProfileDataWorkerType.jm_getInstance_1 _profileNode))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Adding GenericProfileDataWorkerType: " (JR.send _genericProfileDataWorkerType jm_toString_0)) this "Contructor")
                (JR.send (JR.get-field f_vector this) jm_add_1 _genericProfileDataWorkerType))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))))) jp1)]))

(define (GenericProfile.jnew_1 jp1)
  (define this (new GenericProfile% [jclass "GenericProfile"]))
  (GenericProfile.jinit_1 this jp1)
  this)



