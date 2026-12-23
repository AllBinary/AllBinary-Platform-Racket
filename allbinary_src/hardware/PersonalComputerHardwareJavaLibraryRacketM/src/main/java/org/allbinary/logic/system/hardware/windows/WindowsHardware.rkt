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
;; package org.allbinary.logic.system.hardware.windows

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/system/hardware/HardwareInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/ComponentFactory.rkt" (ComponentFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/system/hardware/HardwareInterface.rkt"))

(define WindowsHardware%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.windows.WindowsHardware")
    (field [f_componentInterfaceVector JR.null])
    (field [f_videoInterfaceVector JR.null])
    (field [f_hardDriveControllerInterfaceVector JR.null])
    (field [f_cpuInterfaceVector JR.null])
    (field [f_usbInterfaceVector JR.null])
    (field [f_ethernetInterfaceVector JR.null])
    (field [f_multimediaInterfaceVector JR.null])
    (field [f_fireWireInterfaceVector JR.null])
    (field [f_bridgeInterfaceVector JR.null])
    (field [f_hardDriveInterfaceVector JR.null])
    (field [f_macInterfaceVector JR.null])
    (field [f_monitorInterfaceVector JR.null])
    (field [f_NAME JR.null])
    (field [f_MINHARDWARE 0])
    (field [f_componentFactory JR.null])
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
            (begin
            (jreturn JR.null))))))))))))
    (define/public (jm_getMultimedia_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_multimediaInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getBridge_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_bridgeInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getCpu_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cpuInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getEthernet_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_ethernetInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getFireWire_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_fireWireInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getHardDriveController_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hardDriveControllerInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getHardDrive_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hardDriveInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getMachineAccessControlAddress_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_macInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getMonitor_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_monitorInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getUsb_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_usbInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getVideo_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_videoInterfaceVector this) jm_get_1 _index)))))
    (define/public (jm_getComponent_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_componentInterfaceVector this) jm_get_1 _index)))))
    (define/override (jm_toString_0)
    (let ([_hardwareBuffer JR.null][_size JR.null][_componentInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _hardwareBuffer (StringMaker.jnew_0))
        (set! _size (JR.send (JR.get-field f_componentInterfaceVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _componentInterface (JR.send (JR.get-field f_componentInterfaceVector this) jm_get_1 _index))
            (JR.send _hardwareBuffer jm_append_1 (JR.send _componentInterface jm_toString_0))
            (JR.send _hardwareBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _hardwareBuffer jm_toString_0)))))
    (define/public (jm_compareTo_1 _hardwareInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_difference_1 _hardwareInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0))))))))
(define (WindowsHardware.jclassValue) WindowsHardware%)
(JR.registerType "WindowsHardware" WindowsHardware%)

(define (WindowsHardware.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_NAME this "Windows Hardware Profile")
    (set-field! f_MINHARDWARE this 0)
    (set-field! f_componentFactory this (ComponentFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.set-field! f_componentInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_videoInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_hardDriveControllerInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_cpuInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_usbInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_ethernetInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_multimediaInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_fireWireInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_bridgeInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_hardDriveInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_macInterfaceVector this (BasicArrayListD.jnew_0))
            (JR.set-field! f_monitorInterfaceVector this (BasicArrayListD.jnew_0))
            (when (< (JR.send (JR.get-field f_componentInterfaceVector this) jm_size_0) (JR.get-field f_MINHARDWARE this))
                (begin
                (raise (JR.newException "Exception" "Not Enough Data For A Valid License On Windows"))))))))
(define (WindowsHardware.jnew_0)
  (define this (new WindowsHardware% [jclass "WindowsHardware"]))
  (WindowsHardware.jinit_0 this)
  this)



