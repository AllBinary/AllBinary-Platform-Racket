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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScript.rkt" (GenericProfileActionScript.jnew_2 GenericProfileActionScript.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./GenericProfileActionData.rkt" (GenericProfileActionData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define GenericProfileAction%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_genericProfileActionScript JR.null])
    (field [f_genericProfileActionJPanel JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (GenericProfileActionData.jstatic_NAME) (JR.get-field f_name this))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNodeWithValueNodes_3 _document (GenericProfileActionData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (JR.send _node jm_appendChild_1 (JR.send (JR.send this jm_getGenericProfileActionScript_0) jm_toXmlNode_1 _document))
        (jreturn _node))))
    (define/public (jm_getGenericProfileActionScript_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActionScript this)))))
    (define/public (jm_setGenericProfileActionScript_1 _genericProfileActionScript)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionScript this _genericProfileActionScript))))))
(define (GenericProfileAction.jclassValue) GenericProfileAction%)
(JR.registerType "GenericProfileAction" GenericProfileAction%)

(define (GenericProfileAction.jinit_2 this _genericProfileActionJPanel _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_actionNameNode JR.null])
      (let/ec jreturn
        (set! _actionNameNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNameNode))
            (begin
            (JR.set-field! f_name this (DomNodeHelper.jm_getTextNodeValue_1 _actionNameNode)))
            (begin
            (raise (JR.newException "Exception" "Profile Action Name Node Null"))))
        (JR.send this jm_setGenericProfileActionScript_1 (GenericProfileActionScript.jnew_2 (JR.get-field f_genericProfileActionJPanel this) _node)))))
(define (GenericProfileAction.jnew_2 _genericProfileActionJPanel _node)
  (define this (new GenericProfileAction% [jclass "GenericProfileAction"]))
  (GenericProfileAction.jinit_2 this _genericProfileActionJPanel _node)
  this)

(define (GenericProfileAction.jinit_1 this _name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.send this jm_setGenericProfileActionScript_1 (GenericProfileActionScript.jnew_1 (JR.get-field f_genericProfileActionJPanel this))))))
(define (GenericProfileAction.jnew_1 _name)
  (define this (new GenericProfileAction% [jclass "GenericProfileAction"]))
  (GenericProfileAction.jinit_1 this _name)
  this)



