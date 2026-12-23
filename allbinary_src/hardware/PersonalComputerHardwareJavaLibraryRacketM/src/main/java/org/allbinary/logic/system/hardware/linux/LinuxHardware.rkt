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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/FileReader.rkt"
  "../../../../../../java/io/LineNumberReader.rkt"
  "../../../../../../org/allbinary/logic/system/hardware/HardwareInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/directory/SubDirectory.rkt" (SubDirectory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/hardware/components/linux/Cpu.rkt" (Cpu.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./PCComponentFactory.rkt" (PCComponentFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/system/hardware/HardwareInterface.rkt"))

(define LinuxHardware%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.linux.LinuxHardware")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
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
    (define/public (jm_init_1 _filePath)
    (let ([_lineNumberReader JR.null])
      (let/ec jreturn
        (set! _lineNumberReader JR.null)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Hardware Data: " (JR.send this jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (JR.send this jm_init_2 _lineNumberReader _filePath)))))
    (define/public (jm_init_2 _lineNumberReader _filePath)
    (let ([_pciFile JR.null][_fileVector JR.null][_file JR.null][_nextLine JR.null][_componentData JR.null][_componentType JR.null][_componentInterface JR.null])
      (let/ec jreturn
        (dynamic-wind void (lambda () (begin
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
            (set! _pciFile (FileReader.jnew_1 _filePath))
            (set! _lineNumberReader (LineNumberReader.jnew_1 _pciFile))
            (when (JR.null? _lineNumberReader)
                (begin
                (set! _fileVector (JR.send (SubDirectory.jm_getInstance_0) jm_search_2 _filePath (AbFile.jm_createAbFile_1 (JR.get-field f_PATH_START (FilePathData.jm_getInstance_0)))))
                (when (not (JR.send _fileVector jm_isEmpty_0))
                    (begin
                    (set! _file (JR.send _fileVector jm_get_1 0))
                    (set! _lineNumberReader (LineNumberReader.jnew_1 (FileReader.jnew_1 (JR.send _file jm_getPath_0))))))
                (when (JR.null? _lineNumberReader)
                    (begin
                    (raise (JR.newException "Exception" "No Linux File Data"))))))
            (if (not (JR.null? _lineNumberReader))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "PCI File Found" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
                (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))
                (let/ec jbreak (let jloop () (when (not (JR.null? _nextLine))
                        (let/ec jcontinue
                    (when (JR.send this jm_isNextHardware_1 _nextLine)
                        (begin
                        (jbreak (void))))
                    (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))) (jloop))))
                (let/ec jbreak (let jloop () (when (JR.send this jm_isNextHardware_1 _nextLine)
                        (let/ec jcontinue
                    (set! _componentData (StringMaker.jnew_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Found Hardware Device: " (JR.str (JR.send (JR.get-field f_componentInterfaceVector this) jm_size_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
                    (JR.send _componentData jm_append_1 _nextLine)
                    (JR.send _componentData jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
                    (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))
                    (set! _componentType (JR.send (PCComponentFactory.jm_getInstance_0) jm_getComponentType_1 _nextLine))
                    (let/ec jbreak (let jloop () (when #t
                            (let/ec jcontinue
                        (JR.send _componentData jm_append_1 _nextLine)
                        (JR.send _componentData jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
                        (set! _nextLine (JR.send _lineNumberReader jm_readLine_0))
                        (when (or (JR.null? _nextLine) (JR.send this jm_isNextHardware_1 _nextLine))
                            (begin
                            (jbreak (void))))) (jloop))))
                    (set! _componentInterface (JR.send (PCComponentFactory.jm_getInstance_0) jm_getInstance_2 _componentType (JR.send _componentData jm_toString_0)))
                    (when (not (JR.null? _componentInterface))
                        (begin
                        (JR.send (JR.get-field f_componentInterfaceVector this) jm_add_1 _componentInterface)))) (jloop)))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Could not load PCI File" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
            (JR.send _lineNumberReader jm_close_0)))
            (lambda ()
            (when (not (JR.null? _lineNumberReader))
                (begin
                (JR.send _lineNumberReader jm_close_0))))))))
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
            (JR.send _hardwareBuffer jm_append_1 "Component ")
            (JR.send _hardwareBuffer jm_appendint_1 _index)
            (JR.send _hardwareBuffer jm_append_1 ": \n")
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
        (jreturn (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0))))))
    (define/public (jm_isNextHardware_1 _nextLine)
    (let ([_index JR.null])
      (let/ec jreturn
        (when (not (JR.null? _nextLine))
            (begin
            (set! _index (JR.indexOf _nextLine "Bus"))
            (when (and (>= _index 0) (< _index 4))
                (begin
                (jreturn #t)))))
        (jreturn #f))))))
(define (LinuxHardware.jclassValue) LinuxHardware%)
(JR.registerType "LinuxHardware" LinuxHardware%)

(define LinuxHardware.jcell_PCIFILE 'jnone)
(define (LinuxHardware.jstatic_PCIFILE)
  (when (eq? LinuxHardware.jcell_PCIFILE 'jnone) (set! LinuxHardware.jcell_PCIFILE "/proc/pci"))
  LinuxHardware.jcell_PCIFILE)
(define (LinuxHardware.jsetstatic_PCIFILE value) (set! LinuxHardware.jcell_PCIFILE value))

(define (LinuxHardware.jinit_1 this _path)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_NAME this "Linux Hardware Profile")
    (set-field! f_MINHARDWARE this 5)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_1 _path))))
(define (LinuxHardware.jnew_1 _path)
  (define this (new LinuxHardware% [jclass "LinuxHardware"]))
  (LinuxHardware.jinit_1 this _path)
  this)

(define (LinuxHardware.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_NAME this "Linux Hardware Profile")
    (set-field! f_MINHARDWARE this 5)
    (let ([_cpu JR.null])
      (let/ec jreturn
        (JR.send this jm_init_1 (LinuxHardware.jstatic_PCIFILE))
        (when (< (JR.send (JR.get-field f_componentInterfaceVector this) jm_size_0) (JR.get-field f_MINHARDWARE this))
            (begin
            (raise (JR.newException "Exception" "Not Enough Data For A Valid License On Linux"))))
        (set! _cpu (Cpu.jnew_0))
        (when (not (JR.null? _cpu))
            (begin
            (JR.send (JR.get-field f_cpuInterfaceVector this) jm_add_1 _cpu)
            (JR.send (JR.get-field f_componentInterfaceVector this) jm_add_1 _cpu)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_OS (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Hardware Data: " (JR.send this jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (LinuxHardware.jnew_0)
  (define this (new LinuxHardware% [jclass "LinuxHardware"]))
  (LinuxHardware.jinit_0 this)
  this)



