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
;; package org.allbinary.logic.communication.ftp.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./FtpConfiguration.rkt" (FtpConfiguration.jnew_0)])
(lazy-require ["./FtpConfigurationData.rkt" (FtpConfigurationData.jstatic_SERVER FtpConfigurationData.jstatic_USERNAME FtpConfigurationData.jstatic_PASSWORD FtpConfigurationData.jstatic_PATH FtpConfigurationData.jstatic_NAME)])
(lazy-require ["./FtpConfigurationMapping.rkt" (FtpConfigurationMapping.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define FtpConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView")
    (field [f_ftpConfigurationInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_ftpConfigurationMapping JR.null][_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _ftpConfigurationMapping (FtpConfigurationMapping.jnew_1 (JR.send this jm_getFtpConfigurationInterface_0)))
        (set! _hashMap (JR.send _ftpConfigurationMapping jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (FtpConfigurationData.jstatic_NAME) _hashMap))
        (jreturn _node))))
    (define/public (jm_getFtpConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpConfigurationInterface this)))))
    (define/public (jm_setFtpConfigurationInterface_1 _ftpConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpConfigurationInterface this _ftpConfigurationInterface))))))
(define (FtpConfigurationView.jclassValue) FtpConfigurationView%)
(JR.registerType "FtpConfigurationView" FtpConfigurationView%)

(define (FtpConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    
    (let ([_chileNodeList JR.null][_server JR.null][_userName JR.null][_password JR.null][_path JR.null])
      (let/ec jreturn
        (JR.send this jm_setFtpConfigurationInterface_1 (FtpConfiguration.jnew_0))
        (set! _chileNodeList (JR.send _node jm_getChildNodes_0))
        (set! _server (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_SERVER) _chileNodeList))
        (JR.send (JR.send this jm_getFtpConfigurationInterface_0) jm_setServer_1 _server)
        (set! _userName (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_USERNAME) _chileNodeList))
        (JR.send (JR.send this jm_getFtpConfigurationInterface_0) jm_setUserName_1 _userName)
        (set! _password (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_PASSWORD) _chileNodeList))
        (JR.send (JR.send this jm_getFtpConfigurationInterface_0) jm_setPassword_1 _password)
        (set! _path (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_PATH) _chileNodeList))
        (JR.send (JR.send this jm_getFtpConfigurationInterface_0) jm_setPath_1 _path)))) jp1)]
        [else
         ((lambda (_ftpConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setFtpConfigurationInterface_1 _ftpConfigurationInterface)))) jp1)]))

(define (FtpConfigurationView.jnew_1 jp1)
  (define this (new FtpConfigurationView% [jclass "FtpConfigurationView"]))
  (FtpConfigurationView.jinit_1 this jp1)
  this)



