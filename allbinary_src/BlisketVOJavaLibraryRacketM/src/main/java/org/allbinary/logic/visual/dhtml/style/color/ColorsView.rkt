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
;; package org.allbinary.logic.visual.dhtml.style.color

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["./ColorData.rkt" (ColorData.jm_getInstance_0)])
(lazy-require ["./ColorsData.rkt" (ColorsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ColorsView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.color.ColorsView")
    (field [f_commonPhoneStrings JR.null])
    (field [f_HEXRADIX 0])
    (field [f_MAX 0])
    (field [f_delta 0])
    (define/public (jm_getColorNode_4 _document _redIndex _greenIndex _blueIndex)
    (let ([_hexColorStringBuffer JR.null][_colorNode JR.null])
      (let/ec jreturn
        (set! _hexColorStringBuffer (StringMaker.jnew_0))
        (when (< _redIndex (JR.get-field f_HEXRADIX this))
            (begin
            (JR.send _hexColorStringBuffer jm_append_1 (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this)))))
        (JR.send _hexColorStringBuffer jm_append_1 (Integer.jm_toString_2 _redIndex (JR.get-field f_HEXRADIX this)))
        (when (< _greenIndex (JR.get-field f_HEXRADIX this))
            (begin
            (JR.send _hexColorStringBuffer jm_append_1 (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this)))))
        (JR.send _hexColorStringBuffer jm_append_1 (Integer.jm_toString_2 _greenIndex (JR.get-field f_HEXRADIX this)))
        (when (< _blueIndex (JR.get-field f_HEXRADIX this))
            (begin
            (JR.send _hexColorStringBuffer jm_append_1 (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this)))))
        (JR.send _hexColorStringBuffer jm_append_1 (Integer.jm_toString_2 _blueIndex (JR.get-field f_HEXRADIX this)))
        (set! _colorNode (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ColorData.jm_getInstance_0)) (JR.send _hexColorStringBuffer jm_toString_0)))
        (jreturn _colorNode))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_blackNode JR.null][_hexColorStringBuffer JR.null][_colorNode JR.null][_index JR.null][_whiteNode JR.null][_redIndex JR.null][_greenIndex JR.null][_blueIndex JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ColorsData.jm_getInstance_0)) "RGB Colors In Hex"))
        (set! _blackNode (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ColorData.jm_getInstance_0)) "000000"))
        (JR.send _node jm_appendChild_1 _blackNode)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_MAX this))
                (let/ec jcontinue
            (set! _hexColorStringBuffer (StringMaker.jnew_0))
            (when (< _index (JR.get-field f_HEXRADIX this))
                (begin
                (JR.send _hexColorStringBuffer jm_append_1 (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this)))))
            (JR.send _hexColorStringBuffer jm_append_1 (Integer.jm_toString_2 _index (JR.get-field f_HEXRADIX this)))
            (when (< _index (JR.get-field f_HEXRADIX this))
                (begin
                (JR.send _hexColorStringBuffer jm_append_1 (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this)))))
            (JR.send _hexColorStringBuffer jm_append_1 (Integer.jm_toString_2 _index (JR.get-field f_HEXRADIX this)))
            (when (< _index (JR.get-field f_HEXRADIX this))
                (begin
                (JR.send _hexColorStringBuffer jm_append_1 (JR.get-field f_ZERO (JR.get-field f_commonPhoneStrings this)))))
            (JR.send _hexColorStringBuffer jm_append_1 (Integer.jm_toString_2 _index (JR.get-field f_HEXRADIX this)))
            (set! _colorNode (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ColorData.jm_getInstance_0)) (JR.send _hexColorStringBuffer jm_toString_0)))
            (JR.send _node jm_appendChild_1 _colorNode))
                (set! _index (JR.i32 (+ _index (JR.get-field f_delta this)))) (jloop)))))
        (set! _whiteNode (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ColorData.jm_getInstance_0)) "FFFFFF"))
        (JR.send _node jm_appendChild_1 _whiteNode)
        (begin
            (set! _blueIndex (JR.idiv (JR.get-field f_MAX this) 2))
            (let/ec jbreak (let jloop () (when (< _blueIndex (JR.get-field f_MAX this))
                (let/ec jcontinue
            (begin
                (set! _greenIndex 0)
                (let/ec jbreak (let jloop () (when (< _greenIndex (JR.idiv (JR.get-field f_MAX this) 2))
                    (let/ec jcontinue
                (begin
                    (set! _redIndex 0)
                    (let/ec jbreak (let jloop () (when (< _redIndex (JR.idiv (JR.get-field f_MAX this) 2))
                        (let/ec jcontinue
                    (JR.send _node jm_appendChild_1 (JR.send this jm_getColorNode_4 _document _redIndex _greenIndex _blueIndex)))
                        (set! _redIndex (JR.i32 (+ _redIndex (JR.get-field f_delta this)))) (jloop))))))
                    (set! _greenIndex (JR.i32 (+ _greenIndex (JR.get-field f_delta this)))) (jloop))))))
                (set! _blueIndex (JR.i32 (+ _blueIndex (JR.get-field f_delta this)))) (jloop)))))
        (begin
            (set! _redIndex (JR.idiv (JR.get-field f_MAX this) 2))
            (let/ec jbreak (let jloop () (when (< _redIndex (JR.get-field f_MAX this))
                (let/ec jcontinue
            (begin
                (set! _greenIndex 0)
                (let/ec jbreak (let jloop () (when (< _greenIndex (JR.idiv (JR.get-field f_MAX this) 2))
                    (let/ec jcontinue
                (begin
                    (set! _blueIndex 0)
                    (let/ec jbreak (let jloop () (when (< _blueIndex (JR.idiv (JR.get-field f_MAX this) 2))
                        (let/ec jcontinue
                    (JR.send _node jm_appendChild_1 (JR.send this jm_getColorNode_4 _document _redIndex _greenIndex _blueIndex)))
                        (set! _blueIndex (JR.i32 (+ _blueIndex (JR.get-field f_delta this)))) (jloop))))))
                    (set! _greenIndex (JR.i32 (+ _greenIndex (JR.get-field f_delta this)))) (jloop))))))
                (set! _redIndex (JR.i32 (+ _redIndex (JR.get-field f_delta this)))) (jloop)))))
        (begin
            (set! _greenIndex (JR.idiv (JR.get-field f_MAX this) 2))
            (let/ec jbreak (let jloop () (when (< _greenIndex (JR.get-field f_MAX this))
                (let/ec jcontinue
            (begin
                (set! _redIndex 0)
                (let/ec jbreak (let jloop () (when (< _redIndex (JR.idiv (JR.get-field f_MAX this) 2))
                    (let/ec jcontinue
                (begin
                    (set! _blueIndex 0)
                    (let/ec jbreak (let jloop () (when (< _blueIndex (JR.idiv (JR.get-field f_MAX this) 2))
                        (let/ec jcontinue
                    (JR.send _node jm_appendChild_1 (JR.send this jm_getColorNode_4 _document _redIndex _greenIndex _blueIndex)))
                        (set! _blueIndex (JR.i32 (+ _blueIndex (JR.get-field f_delta this)))) (jloop))))))
                    (set! _redIndex (JR.i32 (+ _redIndex (JR.get-field f_delta this)))) (jloop))))))
                (set! _greenIndex (JR.i32 (+ _greenIndex (JR.get-field f_delta this)))) (jloop)))))
        (begin
            (set! _greenIndex 0)
            (let/ec jbreak (let jloop () (when (< _greenIndex (JR.get-field f_MAX this))
                (let/ec jcontinue
            (begin
                (set! _redIndex 0)
                (let/ec jbreak (let jloop () (when (< _redIndex (JR.get-field f_MAX this))
                    (let/ec jcontinue
                (begin
                    (set! _blueIndex 0)
                    (let/ec jbreak (let jloop () (when (< _blueIndex (JR.get-field f_MAX this))
                        (let/ec jcontinue
                    (JR.send _node jm_appendChild_1 (JR.send this jm_getColorNode_4 _document _redIndex _greenIndex _blueIndex)))
                        (set! _blueIndex (JR.i32 (+ _blueIndex (JR.i32 (* 2 (JR.get-field f_delta this)))))) (jloop))))))
                    (set! _redIndex (JR.i32 (+ _redIndex (JR.i32 (* 2 (JR.get-field f_delta this)))))) (jloop))))))
                (set! _greenIndex (JR.i32 (+ _greenIndex (JR.i32 (* 2 (JR.get-field f_delta this)))))) (jloop)))))
        (jreturn _node))))))
(define (ColorsView.jclassValue) ColorsView%)
(JR.registerType "ColorsView" ColorsView%)

(define (ColorsView.jinit_0 this)
    (set-field! f_commonPhoneStrings this (CommonPhoneStrings.jm_getInstance_0))
    (set-field! f_HEXRADIX this 16)
    (set-field! f_MAX this 255)
    (set-field! f_delta this 20)
    (let ()
      (let/ec jreturn (void))))
(define (ColorsView.jnew_0)
  (define this (new ColorsView% [jclass "ColorsView"]))
  (ColorsView.jinit_0 this)
  this)



