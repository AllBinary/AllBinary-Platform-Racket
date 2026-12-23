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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Color.rkt"
  "../../../../../../../java/awt/Point.rkt"
  "../../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "./BasicProfileActionScriptCondition.rkt"
  "./ColorAtActionScriptConditionInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/graphics/color/ColorCacheFactory.rkt" (ColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton.rkt" (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/media/image/analysis/ColorRange.rkt" (ColorRange.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./ColorAtActionScriptConditionJPanel.rkt" (ColorAtActionScriptConditionJPanel.jnew_1)])
(lazy-require ["./ColorAtActionScriptConditionData.rkt" (ColorAtActionScriptConditionData.jstatic_LOCATION_X ColorAtActionScriptConditionData.jstatic_LOCATION_Y ColorAtActionScriptConditionData.jstatic_MIN_RED ColorAtActionScriptConditionData.jstatic_MAX_RED ColorAtActionScriptConditionData.jstatic_MIN_GREEN ColorAtActionScriptConditionData.jstatic_MAX_GREEN ColorAtActionScriptConditionData.jstatic_MIN_BLUE ColorAtActionScriptConditionData.jstatic_MAX_BLUE ColorAtActionScriptConditionData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./BasicProfileActionScriptCondition.rkt"))
(provide (all-from-out "./ColorAtActionScriptConditionInterface.rkt"))

(define ColorAtActionScriptCondition%
  (class BasicProfileActionScriptCondition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition")
    (field [f_colorAtActionScriptConditionJPanel JR.null])
    (field [f_point JR.null])
    (field [f_colorRangeInterface JR.null])
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorAtActionScriptConditionJPanel this (ColorAtActionScriptConditionJPanel.jnew_1 this)))))
    (define/public (jm_getPoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_point this)))))
    (define/public (jm_setPoint_1 _point)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_point this _point))))
    (define/override (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_colorAtActionScriptConditionJPanel this) jm_getColorAtActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_LOCATION_X) (JR.str (JR.get-field f_x (JR.send this jm_getPoint_0))))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_LOCATION_Y) (JR.str (JR.get-field f_y (JR.send this jm_getPoint_0))))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_MIN_RED) (JR.str (JR.send (JR.send this jm_getColorRangeInterface_0) jm_getMinRed_0)))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_MAX_RED) (JR.str (JR.send (JR.send this jm_getColorRangeInterface_0) jm_getMaxRed_0)))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_MIN_GREEN) (JR.str (JR.send (JR.send this jm_getColorRangeInterface_0) jm_getMinGreen_0)))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_MAX_GREEN) (JR.str (JR.send (JR.send this jm_getColorRangeInterface_0) jm_getMaxGreen_0)))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_MIN_BLUE) (JR.str (JR.send (JR.send this jm_getColorRangeInterface_0) jm_getMinBlue_0)))
        (JR.send _hashMap jm_put_2 (ColorAtActionScriptConditionData.jstatic_MAX_BLUE) (JR.str (JR.send (JR.send this jm_getColorRangeInterface_0) jm_getMaxBlue_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNodeWithValueNodes_3 _document (ColorAtActionScriptConditionData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (jreturn _node))))
    (define/override (jm_shouldProcess_1 _frame)
      (if (and (exact-integer? _frame)) (let () 
    (let ([_capturedBufferedImageCacheable JR.null][_bufferedImage JR.null][_automaticCacheInterface JR.null][_colorInteger JR.null][_colorCacheable JR.null][_color JR.null])
      (let/ec jreturn
        (set! _capturedBufferedImageCacheable (JR.send (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) jm_get_1 (Long.jm_valueOf_1 _frame)))
        (set! _bufferedImage (JR.send _capturedBufferedImageCacheable jm_getBufferedImage_0))
        (set! _automaticCacheInterface (ColorCacheFactory.jm_getInstance_0))
        (set! _colorInteger (Integer.jm_valueOf_1 (JR.send _bufferedImage jm_getRGB_2 (JR.get-field f_x (JR.send this jm_getPoint_0)) (JR.get-field f_y (JR.send this jm_getPoint_0)))))
        (set! _colorCacheable (JR.send _automaticCacheInterface jm_get_1 _colorInteger))
        (set! _color (JR.send _colorCacheable jm_getColor_0))
        (when (JR.send (JR.get-field f_colorRangeInterface this) jm_isInRange_1 _color)
            (begin
            (jreturn (super jm_shouldProcess_1 _frame))))
        (jreturn #f)))) (super jm_shouldProcess_1 _frame)))
    (define/public (jm_log_0)
    (let ([_message JR.null])
      (let/ec jreturn
        (set! _message (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "getPoint(): ") jm_append_1 (JR.send (JR.send this jm_getPoint_0) jm_toString_0)) jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send (JR.send this jm_getColorRangeInterface_0) jm_toString_0)) jm_toString_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 _message this "log"))))
    (define/public (jm_getColorRangeInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorRangeInterface this)))))
    (define/public (jm_setColorRangeInterface_1 _colorRangeInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorRangeInterface this _colorRangeInterface))))))
(define (ColorAtActionScriptCondition.jclassValue) ColorAtActionScriptCondition%)
(JR.registerType "ColorAtActionScriptCondition" ColorAtActionScriptCondition%)

(JR.registerClass! ColorAtActionScriptCondition% BasicProfileActionScriptCondition% #f)

(define ColorAtActionScriptCondition.jcell_NAME 'jnone)
(define (ColorAtActionScriptCondition.jstatic_NAME)
  (when (eq? ColorAtActionScriptCondition.jcell_NAME 'jnone) (set! ColorAtActionScriptCondition.jcell_NAME "If Color At"))
  ColorAtActionScriptCondition.jcell_NAME)
(define (ColorAtActionScriptCondition.jsetstatic_NAME value)
  (JR.clinitChain BasicProfileActionScriptCondition%) (set! ColorAtActionScriptCondition.jcell_NAME value))

(define (ColorAtActionScriptCondition.jinit_1 this _node)
  (BasicProfileActionScriptCondition.jinit_2 this (ColorAtActionScriptCondition.jstatic_NAME) _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (set-field! f_colorRangeInterface this (ColorRange.jnew_0))
    (let ([_actionNode JR.null][_nodeList JR.null][_childNode JR.null][_string JR.null][_locationY JR.null][_locationX JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_point this (Point.jnew_2 0 0))
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (ColorAtActionScriptConditionData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNode))
            (begin
            (set! _nodeList (JR.send _actionNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _childNode (JR.send _nodeList jm_item_1 _index))
                (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_LOCATION_X)) 0)
                    (begin
                    (set! _locationX (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.set-field! f_x (JR.get-field f_point this) (Integer.jm_valueOf_1 _locationX)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_LOCATION_Y)) 0)
                    (begin
                    (set! _locationY (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.set-field! f_y (JR.get-field f_point this) (Integer.jm_valueOf_1 _locationY)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_MIN_RED)) 0)
                    (begin
                    (set! _string (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send (JR.send this jm_getColorRangeInterface_0) jm_setMinRed_1 (Integer.jm_valueOf_1 _string)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_MAX_RED)) 0)
                    (begin
                    (set! _string (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send (JR.send this jm_getColorRangeInterface_0) jm_setMaxRed_1 (Integer.jm_valueOf_1 _string)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_MIN_GREEN)) 0)
                    (begin
                    (set! _string (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send (JR.send this jm_getColorRangeInterface_0) jm_setMinGreen_1 (Integer.jm_valueOf_1 _string)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_MAX_GREEN)) 0)
                    (begin
                    (set! _string (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send (JR.send this jm_getColorRangeInterface_0) jm_setMaxGreen_1 (Integer.jm_valueOf_1 _string)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_MIN_BLUE)) 0)
                    (begin
                    (set! _string (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send (JR.send this jm_getColorRangeInterface_0) jm_setMinBlue_1 (Integer.jm_valueOf_1 _string)))
                    (when (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ColorAtActionScriptConditionData.jstatic_MAX_BLUE)) 0)
                    (begin
                    (set! _string (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send (JR.send this jm_getColorRangeInterface_0) jm_setMaxBlue_1 (Integer.jm_valueOf_1 _string))))))))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (raise (JR.newException "Exception" "Color At Action Script Condition Node Null"))))
        (JR.send this jm_init_0))))
(define (ColorAtActionScriptCondition.jnew_1 _node)
  (JR.clinitChain BasicProfileActionScriptCondition%)
  (define this (new ColorAtActionScriptCondition% [jclass "ColorAtActionScriptCondition"]))
  (ColorAtActionScriptCondition.jinit_1 this _node)
  this)

(define (ColorAtActionScriptCondition.jinit_0 this)
  (BasicProfileActionScriptCondition.jinit_1 this (ColorAtActionScriptCondition.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (set-field! f_colorRangeInterface this (ColorRange.jnew_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_point this (Point.jnew_2 0 0))
        (JR.send this jm_init_0))))
(define (ColorAtActionScriptCondition.jnew_0)
  (JR.clinitChain BasicProfileActionScriptCondition%)
  (define this (new ColorAtActionScriptCondition% [jclass "ColorAtActionScriptCondition"]))
  (ColorAtActionScriptCondition.jinit_0 this)
  this)



