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
;; package org.allbinary.logic.system.hardware.components.linux

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/VideoInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/VideoInterface.rkt"))

(define Video%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.linux.Video")
    (field [f_data JR.null])
    (define/public (jm_compareTo_1 _componentInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_data this)))))))
(define (Video.jclassValue) Video%)
(JR.registerType "Video" Video%)

(define (Video.jinit_1 this _data)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_data this _data))))
(define (Video.jnew_1 _data)
  (define this (new Video% [jclass "Video"]))
  (Video.jinit_1 this _data)
  this)



