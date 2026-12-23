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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_VALUE)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TitleData.rkt" (TitleData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define TitleView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_title JR.null])
    (define/public (jm_getTitle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_title this)))))
    (define/public (jm_getFormData_1 _hashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this (JR.send _hashMap jm_get_1 (JR.get-field f_TEXT (TitleData.jm_getInstance_0))))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_title this))
            (begin
            (JR.set-field! f_title this (TitleView.jstatic_NAME)))))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TEXT (TitleData.jm_getInstance_0)) (JR.send this jm_getTitle_0))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TitleView HashMap: " (JR.send _hashMap jm_toString_0)) this "toXmlNode()")))
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (TitleData.jm_getInstance_0)) _hashMap)))))))
(define (TitleView.jclassValue) TitleView%)
(JR.registerType "TitleView" TitleView%)

(define TitleView.jcell_NAME 'jnone)
(define (TitleView.jstatic_NAME)
  (when (eq? TitleView.jcell_NAME 'jnone) (set! TitleView.jcell_NAME "None"))
  TitleView.jcell_NAME)
(define (TitleView.jsetstatic_NAME value) (set! TitleView.jcell_NAME value))

(define (TitleView.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this (TitleView.jstatic_NAME)))))
(define (TitleView.jnew_0)
  (define this (new TitleView% [jclass "TitleView"]))
  (TitleView.jinit_0 this)
  this)

(define (TitleView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ([_titleTextNode JR.null][_valueNode JR.null])
      (let/ec jreturn
        (set! _titleTextNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_TEXT (TitleData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (set! _valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _titleTextNode jm_getChildNodes_0)))
        (JR.set-field! f_title this (DomNodeHelper.jm_getTextNodeValue_1 _valueNode))
        (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_title this))
            (begin
            (JR.set-field! f_title this (TitleView.jstatic_NAME))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Title: " (JR.str (JR.send this jm_getTitle_0))) this "Consructor()")))))) jp1)]
        [else
         ((lambda (_hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.send this jm_getFormData_1 _hashMap)))) jp1)]))

(define (TitleView.jnew_1 jp1)
  (define this (new TitleView% [jclass "TitleView"]))
  (TitleView.jinit_1 this jp1)
  this)



