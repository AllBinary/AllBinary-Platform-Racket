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
;; package org.allbinary.logic.visual.dhtml.style

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getAllNodes_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/NameSpaceRequestParamData.rkt" (NameSpaceRequestParamData.jstatic_DOCUMENT)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/dhtml/style/css/CssElementData.rkt" (CssElementData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/dhtml/style/css/CssElementsValidationFactory.rkt" (CssElementsValidationFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StylesData.rkt" (StylesData.jm_getInstance_0)])
(lazy-require ["./StyleData.rkt" (StyleData.jm_getInstance_0)])
(provide (all-defined-out))

(define StylesValidationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.StylesValidationFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _document)
    (let ([_commonStrings JR.null][_nodeList JR.null][_stylesNode JR.null][_styleNodeList JR.null][_styleNode JR.null][_cssElementStyleNodeList JR.null][_styleNodesIndex JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _nodeList (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (StylesData.jm_getInstance_0))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Style Present: " (XmlDocumentHelper.jm_toString_1 _document)) this (JR.get-field f_GET_INSTANCE _commonStrings))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Styles Present: " (JR.str (JR.send _nodeList jm_getLength_0))) this (JR.get-field f_GET_INSTANCE _commonStrings))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _stylesNode (JR.send _nodeList jm_item_1 _index))
            (set! _styleNodeList (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (StyleData.jm_getInstance_0)) (JR.send _stylesNode jm_getChildNodes_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Style Nodes Present: " (JR.str (JR.send _styleNodeList jm_size_0))) this (JR.get-field f_GET_INSTANCE _commonStrings))))
            (begin
                (set! _styleNodesIndex 0)
                (let/ec jbreak (let jloop () (when (< _styleNodesIndex (JR.send _styleNodeList jm_size_0))
                    (let/ec jcontinue
                (set! _styleNode (JR.send _styleNodeList jm_get_1 _styleNodesIndex))
                (set! _cssElementStyleNodeList (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (CssElementData.jm_getInstance_0)) (JR.send _styleNode jm_getChildNodes_0)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Element Nodes Present: " (JR.str (JR.send _cssElementStyleNodeList jm_size_0))) this (JR.get-field f_GET_INSTANCE _commonStrings))))
                (jreturn (CssElementsValidationFactory.jm_getInstance_1 _cssElementStyleNodeList)))
                    (set! _styleNodesIndex (JR.i32 (+ _styleNodesIndex 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "No Style Present" this (JR.get-field f_GET_INSTANCE _commonStrings))))
        (jreturn (BasicArrayListD.jnew_0)))))))
(define (StylesValidationFactory.jclassValue) StylesValidationFactory%)
(JR.registerType "StylesValidationFactory" StylesValidationFactory%)

(define StylesValidationFactory.jcell_instance 'jnone)
(define (StylesValidationFactory.jstatic_instance)
  (when (eq? StylesValidationFactory.jcell_instance 'jnone) (set! StylesValidationFactory.jcell_instance (StylesValidationFactory.jnew_0)))
  StylesValidationFactory.jcell_instance)
(define (StylesValidationFactory.jsetstatic_instance value) (set! StylesValidationFactory.jcell_instance value))

(define (StylesValidationFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (StylesValidationFactory.jnew_0)
  (define this (new StylesValidationFactory% [jclass "StylesValidationFactory"]))
  (StylesValidationFactory.jinit_0 this)
  this)

(define (StylesValidationFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StylesValidationFactory.jstatic_instance)))))

(define (StylesValidationFactory.jm_getInstance_1 _hashMap)
    (let ([_stylesDocument JR.null])
      (let/ec jreturn
        (set! _stylesDocument (JR.send _hashMap jm_get_1 (NameSpaceRequestParamData.jstatic_DOCUMENT)))
        (jreturn (JR.send (StylesValidationFactory.jm_getInstance_0) jm_getInstance_1 _stylesDocument)))))



