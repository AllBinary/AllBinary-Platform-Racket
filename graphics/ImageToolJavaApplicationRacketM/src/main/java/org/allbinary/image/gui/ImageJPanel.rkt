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
;; package org.allbinary.image.gui

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Graphics.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/lang/Short.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.ImageJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_canvasStrings JR.null])
    (field [f_isDrawn #f])
    (field [f_bufferedImage JR.null])
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (when (not (JR.get-field f_isDrawn this))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PAINT (JR.get-field f_canvasStrings this)))
            (JR.send _graphics jm_drawImage_6 (JR.get-field f_bufferedImage this) 0 0 (JR.send (JR.get-field f_bufferedImage this) jm_getWidth_1 JR.null) (JR.send (JR.get-field f_bufferedImage this) jm_getHeight_1 JR.null) JR.null)
            (JR.set-field! f_isDrawn this #t))))))
    (define/public (jm_initComponents_0)
    (let ([_layout JR.null])
      (let/ec jreturn
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 400 (Short.jstatic_MAX_VALUE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 300 (Short.jstatic_MAX_VALUE))))))))
(define (ImageJPanel.jclassValue) ImageJPanel%)
(JR.registerType "ImageJPanel" ImageJPanel%)

(define (ImageJPanel.jinit_1 this _bufferedImage)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_canvasStrings this (CanvasStrings.jm_getInstance_0))
    (set-field! f_isDrawn this #f)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_bufferedImage this _bufferedImage)
        (JR.send this jm_setSize_2 (JR.send (JR.get-field f_bufferedImage this) jm_getWidth_1 JR.null) (JR.send (JR.get-field f_bufferedImage this) jm_getHeight_1 JR.null)))))
(define (ImageJPanel.jnew_1 _bufferedImage)
  (define this (new ImageJPanel% [jclass "ImageJPanel"]))
  (ImageJPanel.jinit_1 this _bufferedImage)
  this)



