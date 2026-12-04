#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/input/RTSLayerFormFactory.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/form/ScrollSelectionForm.rkt" (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)])
(lazy-require ["./RTSScrollSelectionFormFactory.rkt" (RTSScrollSelectionFormFactory.jm_getInstance_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/input/RTSLayerFormFactory.rkt"))

(define AdvancedRTSLayerFormFactory%
  (class RTSLayerFormFactory%
    (super-new)
    (field [f_logUtil JR.null])
    (field [f_scrollSelectionForm JR.null])
    (define/override (jm_getInstance_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_scrollSelectionForm this)))))))
(define (AdvancedRTSLayerFormFactory.jclassValue) AdvancedRTSLayerFormFactory%)

(JR.registerClass! AdvancedRTSLayerFormFactory% RTSLayerFormFactory% #f)

(define (AdvancedRTSLayerFormFactory.jinit_2 this _label _itemArrayFactoryInterface)
  (RTSLayerFormFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_scrollSelectionForm JR.null][_items JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _scrollSelectionForm (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_CONSTRUCTOR _commonStrings) _e))])
            (set! _items (send _itemArrayFactoryInterface jm_getItems_0))
            (set! _scrollSelectionForm (RTSScrollSelectionFormFactory.jm_getInstance_2 _label _items)))
        (set-field! f_scrollSelectionForm this _scrollSelectionForm))))
(define (AdvancedRTSLayerFormFactory.jnew_2 _label _itemArrayFactoryInterface)
  (JR.clinitChain RTSLayerFormFactory%)
  (define this (new AdvancedRTSLayerFormFactory% [jclass "AdvancedRTSLayerFormFactory"]))
  (AdvancedRTSLayerFormFactory.jinit_2 this _label _itemArrayFactoryInterface)
  this)



