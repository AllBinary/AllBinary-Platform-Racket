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
;; package org.allbinary.gui.swing.workers

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define JListSwingWorker%
  (class SwingWorker%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.swing.workers.JListSwingWorker")
    (field [f_jList JR.null])
    (field [f_listModel JR.null])
    (define/public (jm_doInBackground_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_done_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getJList_0) jm_setModel_1 (JR.send this jm_getListModel_0)))))
    (define/public (jm_getJList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jList this)))))
    (define/public (jm_setJList_1 _jList)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jList this _jList))))
    (define/public (jm_getListModel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_listModel this)))))
    (define/public (jm_setListModel_1 _listModel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_listModel this _listModel))))))
(define (JListSwingWorker.jclassValue) JListSwingWorker%)
(JR.registerType "JListSwingWorker" JListSwingWorker%)

(define (JListSwingWorker.jinit_2 this _jList _listModel)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setJList_1 _jList)
        (JR.send this jm_setListModel_1 _listModel))))
(define (JListSwingWorker.jnew_2 _jList _listModel)
  (define this (new JListSwingWorker% [jclass "JListSwingWorker"]))
  (JListSwingWorker.jinit_2 this _jList _listModel)
  this)



