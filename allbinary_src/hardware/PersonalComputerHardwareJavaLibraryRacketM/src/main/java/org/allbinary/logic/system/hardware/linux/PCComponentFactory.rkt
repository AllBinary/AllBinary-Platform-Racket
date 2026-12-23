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
;; package org.allbinary.logic.system.hardware.linux

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/ComponentFactory.rkt" (ComponentFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Bridge.rkt" (Bridge.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Ethernet.rkt" (Ethernet.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/HardDriveController.rkt" (HardDriveController.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Media.rkt" (Media.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/PCI.rkt" (PCI.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Unknown.rkt" (Unknown.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Usb.rkt" (Usb.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Video.rkt" (Video.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define PCComponentFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.linux.PCComponentFactory")
    (field [f_logUtil JR.null])
    (field [f_componentFactory JR.null])
    (define/public (jm_getInstance_2 _component _componentData)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn (Unknown.jnew_1 (JR.get-field f_EXCEPTION _commonStrings)))))])
            (when (not (JR.null? _component))
                (begin
                (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_ETHERNET (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (Ethernet.jnew_1 _componentData)))
                    (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_BRIDGE (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (Bridge.jnew_1 _componentData)))
                    (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_IDE (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (HardDriveController.jnew_1 _componentData)))
                    (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_MULTIMEDIA (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (Media.jnew_1 _componentData)))
                    (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_SCSI (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (HardDriveController.jnew_1 _componentData)))
                    (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_USB (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (Usb.jnew_1 _componentData)))
                    (if (eq? (JR.compareTo _component (JR.toString (JR.get-field f_VGA (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (Video.jnew_1 _componentData)))
                    (when (eq? (JR.compareTo _component (JR.toString (JR.get-field f_PCI (JR.get-field f_componentFactory this)))) 0)
                    (begin
                    (jreturn (PCI.jnew_1 _componentData)))))))))))))
            (jreturn (Unknown.jnew_1 _componentData))))))
    (define/public (jm_getComponentType_1 _component)
    (let ()
      (let/ec jreturn
        (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_ETHERNET (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_ETHERNET (JR.get-field f_componentFactory this)))))
            (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_BRIDGE (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_BRIDGE (JR.get-field f_componentFactory this)))))
            (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_IDE (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_IDE (JR.get-field f_componentFactory this)))))
            (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_MULTIMEDIA (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_MULTIMEDIA (JR.get-field f_componentFactory this)))))
            (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_SCSI (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_SCSI (JR.get-field f_componentFactory this)))))
            (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_USB (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_USB (JR.get-field f_componentFactory this)))))
            (if (>= (JR.indexOf _component (JR.toString (JR.get-field f_VGA (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_VGA (JR.get-field f_componentFactory this)))))
            (when (eq? (JR.compareTo _component (JR.toString (JR.get-field f_PCI (JR.get-field f_componentFactory this)))) 0)
            (begin
            (jreturn (JR.toString (JR.get-field f_PCI (JR.get-field f_componentFactory this)))))))))))))
        (jreturn (JR.toString (JR.get-field f_UNKNOWN (JR.get-field f_componentFactory this)))))))))
(define (PCComponentFactory.jclassValue) PCComponentFactory%)
(JR.registerType "PCComponentFactory" PCComponentFactory%)

(define PCComponentFactory.jcell_instance 'jnone)
(define (PCComponentFactory.jstatic_instance)
  (when (eq? PCComponentFactory.jcell_instance 'jnone) (set! PCComponentFactory.jcell_instance (PCComponentFactory.jnew_0)))
  PCComponentFactory.jcell_instance)
(define (PCComponentFactory.jsetstatic_instance value) (set! PCComponentFactory.jcell_instance value))

(define (PCComponentFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_componentFactory this (ComponentFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PCComponentFactory.jnew_0)
  (define this (new PCComponentFactory% [jclass "PCComponentFactory"]))
  (PCComponentFactory.jinit_0 this)
  this)

(define (PCComponentFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PCComponentFactory.jstatic_instance)))))



