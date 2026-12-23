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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"
  "../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define CapturedImageWorkerResultsEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent")
    (field [f_frame JR.null])
    (field [f_bufferedImage JR.null])
    (define/public (jm_getBufferedImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bufferedImage this)))))
    (define/public (jm_setBufferedImage_1 _bufferedImage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bufferedImage this _bufferedImage))))
    (define/public (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frame this)))))))
(define (CapturedImageWorkerResultsEvent.jclassValue) CapturedImageWorkerResultsEvent%)
(JR.registerType "CapturedImageWorkerResultsEvent" CapturedImageWorkerResultsEvent%)

(JR.registerClass! CapturedImageWorkerResultsEvent% AllBinaryEventObject% #f)

(define (CapturedImageWorkerResultsEvent.jinit_3 this _anyType _frame _bufferedImage)
  (AllBinaryEventObject.jinit_1 this _anyType)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_frame this _frame)
        (JR.send this jm_setBufferedImage_1 _bufferedImage))))
(define (CapturedImageWorkerResultsEvent.jnew_3 _anyType _frame _bufferedImage)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new CapturedImageWorkerResultsEvent% [jclass "CapturedImageWorkerResultsEvent"]))
  (CapturedImageWorkerResultsEvent.jinit_3 this _anyType _frame _bufferedImage)
  this)



