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
;; package org.allbinary.graphics.j2me.workarea

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Component.rkt"
  "../../../../../java/awt/Dimension.rkt"
  "../../../../../java/awt/GridBagLayout.rkt"
  "../../../../../java/util/EventListener.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/LinkedList.rkt"
  "../../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventListener.rkt"
  "../../../../../java/awt/GridBagConstraints.rkt"
  "../../../../../java/awt/GridLayout.rkt"
  "../../../../../java/awt/event/KeyAdapter.rkt"
  "../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../java/lang/Integer.rkt"
  "../../../../../java/lang/Thread.rkt"
  "../../../../../java/lang/Runnable.rkt"
  "./WorkAreaJPanelInterface.rkt")
(lazy-require ["../../../../../org/allbinary/dom/DomHelper.rkt" (DomHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/StatusFactory.rkt" (StatusFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/CanvasDom.rkt" (CanvasDom.jnew_1)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/CanvasJPanel.rkt" (CanvasJPanel.jnew_4 CanvasJPanel.jnew_3)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventService.rkt" (MyCanvasEventService.jm_addListener_1)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/properties/PropertiesJPanel.rkt" (PropertiesJPanel.jnew_0)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/tools/ToolJPanel.rkt" (ToolJPanel.jnew_0)])
(lazy-require ["../../../../../org/allbinary/log/LOGGING.rkt" (LOGGING.jm_contains_1 LOGGING.jstatic_LOADINGERROR)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./WorkAreaJTreeJPanel.rkt" (WorkAreaJTreeJPanel.jnew_1)])
(lazy-require ["./WorkAreaDom.rkt" (WorkAreaDom.jstatic_WORKAREA WorkAreaDom.jstatic_NAME WorkAreaDom.jstatic_FRAMES)])
(provide (all-defined-out))
(provide (all-from-out "./WorkAreaJPanelInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventListener.rkt"))

(define WorkAreaJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel")
    (inherit/super jm_setVisible_1)
    (field [f_logUtil JR.null])
    (field [f_canvasJPanelList JR.null])
    (field [f_canvasHolderJPanel JR.null])
    (field [f_name JR.null])
    (field [f_selectedFrame 0])
    (field [f_propertiesJPanel JR.null])
    (field [f_workAreaJTreeJPanel JR.null])
    (field [f_isPlaying #f])
    (field [f_innerJPanel JR.null])
    (define/public (jm_initMyComponents_1 _dimension)
    (let ([_gridBagLayout JR.null][_gridBagConstraints JR.null][_toolJPanel JR.null])
      (let/ec jreturn
        (JR.set-field! f_workAreaJTreeJPanel this (WorkAreaJTreeJPanel.jnew_1 (JR.get-field f_name this)))
        (JR.set-field! f_canvasHolderJPanel this (JPanel.jnew_0))
        (JR.send (JR.get-field f_canvasHolderJPanel this) jm_setSize_1 _dimension)
        (JR.send (JR.get-field f_canvasHolderJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (JR.send this jm_setSize_1 _dimension)
        (JR.set-field! f_canvasJPanelList this (LinkedList.jnew_0))
        (set! _gridBagLayout (GridBagLayout.jnew_0))
        (set! _gridBagConstraints (GridBagConstraints.jnew_0))
        (JR.send (JR.get-field f_innerJPanel this) jm_setLayout_1 _gridBagLayout)
        (JR.set-field! f_gridx _gridBagConstraints 0)
        (JR.set-field! f_gridy _gridBagConstraints 0)
        (JR.set-field! f_gridwidth _gridBagConstraints 1)
        (JR.set-field! f_fill _gridBagConstraints (GridBagConstraints.jstatic_BOTH))
        (JR.set-field! f_weightx _gridBagConstraints .05)
        (JR.set-field! f_weighty _gridBagConstraints .05)
        (set! _toolJPanel (ToolJPanel.jnew_0))
        (JR.send _gridBagLayout jm_setConstraints_2 _toolJPanel _gridBagConstraints)
        (JR.send (JR.get-field f_innerJPanel this) jm_add_1 _toolJPanel)
        (set! _gridBagConstraints (GridBagConstraints.jnew_0))
        (JR.set-field! f_gridx _gridBagConstraints 1)
        (JR.set-field! f_gridy _gridBagConstraints 0)
        (JR.set-field! f_gridwidth _gridBagConstraints 6)
        (JR.set-field! f_fill _gridBagConstraints (GridBagConstraints.jstatic_BOTH))
        (JR.set-field! f_weightx _gridBagConstraints 1)
        (JR.set-field! f_weighty _gridBagConstraints 1)
        (JR.send _gridBagLayout jm_setConstraints_2 (JR.get-field f_canvasHolderJPanel this) _gridBagConstraints)
        (JR.send (JR.get-field f_innerJPanel this) jm_add_1 (JR.get-field f_canvasHolderJPanel this))
        (set! _gridBagConstraints (GridBagConstraints.jnew_0))
        (JR.set-field! f_gridx _gridBagConstraints 8)
        (JR.set-field! f_gridy _gridBagConstraints 0)
        (JR.set-field! f_gridwidth _gridBagConstraints (GridBagConstraints.jstatic_REMAINDER))
        (JR.set-field! f_fill _gridBagConstraints (GridBagConstraints.jstatic_BOTH))
        (JR.set-field! f_weightx _gridBagConstraints .1)
        (JR.set-field! f_weighty _gridBagConstraints .1)
        (JR.set-field! f_propertiesJPanel this (PropertiesJPanel.jnew_0))
        (JR.send _gridBagLayout jm_setConstraints_2 (JR.get-field f_propertiesJPanel this) _gridBagConstraints)
        (JR.send (JR.get-field f_innerJPanel this) jm_add_1 (JR.get-field f_propertiesJPanel this))
        (MyCanvasEventService.jm_addListener_1 this))))
    (define/public (jm_getCanvasHashMap_0)
    (let ([_canvasJPanelHashMap JR.null][_size JR.null][_canvasJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (set! _canvasJPanelHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _size (JR.send (JR.get-field f_canvasJPanelList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _canvasJPanel (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 _index))
            (JR.send _canvasJPanelHashMap jm_put_2 (JR.send _canvasJPanel jm_getTreeNode_0) _index))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _canvasJPanelHashMap))))
    (define/public (jm_play_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isPlaying this #t))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isPlaying this #f))))
    (define/public (jm_isPlaying_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isPlaying this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_disableCanvas_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_canvasHolderJPanel this) jm_removeAll_0))))
    (define/public (jm_enableCanvas_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_canvasHolderJPanel this) jm_add_1 (JR.send this jm_getCurrentFrame_0)))))
    (define/public (jm_deselect_0)
    (let ()
      (let/ec jreturn
        (super jm_setVisible_1 #f))))
    (define/public (jm_select_0)
    (let ([_component JR.null])
      (let/ec jreturn
        (super jm_setVisible_1 #t)
        (when (eq? (JR.send (JR.get-field f_canvasHolderJPanel this) jm_getComponentCount_0) 1)
            (begin
            (set! _component (JR.send (JR.get-field f_canvasHolderJPanel this) jm_getComponent_1 0))
            (when (not (JR.null? _component))
                (begin
                (JR.send _component jm_repaint_0))))))))
    (define/public (jm_changeZoom_1 _factor)
    (let ([_size JR.null][_canvasJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_canvasJPanelList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _canvasJPanel (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 _index))
            (JR.send (JR.send _canvasJPanel jm_getGrid_0) jm_setZoom_1 (JR.i32 (+ (JR.send (JR.send _canvasJPanel jm_getGrid_0) jm_getZoom_0) _factor))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getCurrentFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 (JR.get-field f_selectedFrame this))))))
    (define/public (jm_initDuplicate_1 _newCanvasJPanel)
    (let ()
      (let/ec jreturn
        (when (not (JR.null? _newCanvasJPanel))
            (begin
            (JR.send (JR.get-field f_canvasJPanelList this) jm_add_1 _newCanvasJPanel)
            (JR.send this jm_select_1 (JR.i32 (- (JR.send (JR.get-field f_canvasJPanelList this) jm_size_0) 1))))))))
    (define/public (jm_duplicate_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "MutableTreeNode"))
         ((lambda (_treeNode)
    (let ([_canvasJPanelHashMap JR.null][_frameInteger JR.null][_canvasJPanel JR.null])
      (let/ec jreturn
        (set! _canvasJPanelHashMap (JR.send this jm_getCanvasHashMap_0))
        (when (JR.send _canvasJPanelHashMap jm_containsKey_1 _treeNode)
            (begin
            (set! _frameInteger (JR.send _canvasJPanelHashMap jm_get_1 _treeNode))
            (set! _canvasJPanel (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 (JR.i32 (JR.toIntegral _frameInteger))))
            (JR.send this jm_initDuplicate_1 (JR.send _canvasJPanel jm_duplicate_0))))))) jp1)]
        [else
         ((lambda (_evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_duplicate_1 (JR.send _evt jm_getTreeNode_0))))) jp1)]))
    (define/public (jm_autoRotate_2 _increments _totalAngle)
    (let ([_incrementAngle JR.null][_canvasJPanel JR.null][_newCanvasJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (set! _incrementAngle (JR.castIntegral 'INT (JR.idiv _totalAngle _increments)))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _increments)
                (let/ec jcontinue
            (set! _canvasJPanel (JR.send this jm_getCurrentFrame_0))
            (set! _newCanvasJPanel (JR.send _canvasJPanel jm_duplicate_0))
            (JR.send _newCanvasJPanel jm_setAngle_1 (JR.i32 (* _incrementAngle _index)))
            (JR.send this jm_initDuplicate_1 _newCanvasJPanel))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_explodeAll_0)
    (let ([_canvasJPanel JR.null])
      (let/ec jreturn
        (set! _canvasJPanel (JR.send this jm_getCurrentFrame_0))
        (JR.send _canvasJPanel jm_explodeAll_0))))
    (define/public (jm_autoExplode_2 _numberOfFrames _explodeType)
    (let ([_canvasJPanel JR.null][_newCanvasJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _numberOfFrames)
                (let/ec jcontinue
            (set! _canvasJPanel (JR.send this jm_getCurrentFrame_0))
            (set! _newCanvasJPanel (JR.send _canvasJPanel jm_duplicate_0))
            (JR.send _newCanvasJPanel jm_explode_2 (JR.i32 (+ _index 1)) _explodeType)
            (JR.send this jm_initDuplicate_1 _newCanvasJPanel))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_autoMirror_0)
    (let ([_canvasJPanel JR.null][_newCanvasJPanel JR.null])
      (let/ec jreturn
        (set! _canvasJPanel (JR.send this jm_getCurrentFrame_0))
        (set! _newCanvasJPanel (JR.send _canvasJPanel jm_duplicate_0))
        (JR.send _newCanvasJPanel jm_mirror_0)
        (JR.send this jm_initDuplicate_1 _newCanvasJPanel))))
    (define/public (jm_select_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_index)
    (let ([_canvasJPanel JR.null])
      (let/ec jreturn
        (when (< _index (JR.send (JR.get-field f_canvasJPanelList this) jm_size_0))
            (begin
            (set! _canvasJPanel (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 _index))
            (when (not (JR.null? _canvasJPanel))
                (begin
                (JR.send (JR.get-field f_canvasHolderJPanel this) jm_removeAll_0)
                (JR.send (JR.get-field f_canvasHolderJPanel this) jm_add_1 _canvasJPanel)
                (JR.set-field! f_selectedFrame this _index)
                (JR.send _canvasJPanel jm_changed_0)
                (JR.send (JR.get-field f_canvasHolderJPanel this) jm_repaint_0)
                (JR.send _canvasJPanel jm_repaint_0)))))))) jp1)]
        [(and (JR.namedInstance? jp1 "MutableTreeNode"))
         ((lambda (_treeNode)
    (let ([_canvasJPanelHashMap JR.null][_frameInteger JR.null])
      (let/ec jreturn
        (set! _canvasJPanelHashMap (JR.send this jm_getCanvasHashMap_0))
        (set! _frameInteger (JR.send _canvasJPanelHashMap jm_get_1 _treeNode))
        (when (not (JR.null? _frameInteger))
            (begin
            (JR.send this jm_select_1 (JR.i32 (JR.toIntegral _frameInteger)))))))) jp1)]
        [else
         ((lambda (_evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_select_1 (JR.send _evt jm_getTreeNode_0))
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Frame Selected")))) jp1)]))
    (define/public (jm_toDocument_0)
    (let ([_workAreaNode JR.null][_nameNode JR.null][_nameTextNode JR.null][_framesNode JR.null][_size JR.null][_canvasJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (set! WorkAreaJPanel.jcell_document (JR.send (DomHelper.jm_getInstance_0) jm_createDocument_0))
        (set! _workAreaNode (JR.send (WorkAreaJPanel.jstatic_document) jm_createElement_1 (WorkAreaDom.jstatic_WORKAREA)))
        (set! _nameNode (JR.send (WorkAreaJPanel.jstatic_document) jm_createElement_1 (WorkAreaDom.jstatic_NAME)))
        (set! _nameTextNode (JR.send (WorkAreaJPanel.jstatic_document) jm_createTextNode_1 (JR.get-field f_name this)))
        (JR.send _nameNode jm_appendChild_1 _nameTextNode)
        (set! _framesNode (JR.send (WorkAreaJPanel.jstatic_document) jm_createElement_1 (WorkAreaDom.jstatic_FRAMES)))
        (set! _size (JR.send (JR.get-field f_canvasJPanelList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _canvasJPanel (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 _index))
            (JR.send _framesNode jm_appendChild_1 (JR.send _canvasJPanel jm_toDom_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _workAreaNode jm_appendChild_1 _nameNode)
        (JR.send _workAreaNode jm_appendChild_1 _framesNode)
        (JR.send (WorkAreaJPanel.jstatic_document) jm_appendChild_1 _workAreaNode)
        (jreturn (WorkAreaJPanel.jstatic_document)))))
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_innerJPanel this (JPanel.jnew_0))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (JR.send (JR.get-field f_innerJPanel this) jm_addKeyListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_innerJPanelKeyTyped_1 _evt))))]
      [janon_m2 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_innerJPanelKeyPressed_1 _evt))))]
      [janon_m3 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_innerJPanelKeyReleased_1 _evt))))]
      [janon (new (class KeyAdapter% (super-new)
        (define/public (jm_keyTyped_1 _evt) (janon_m1 this _evt))
        (define/public (jm_keyPressed_1 _evt) (janon_m2 this _evt))
        (define/public (jm_keyReleased_1 _evt) (janon_m3 this _evt))) [jclass "KeyAdapter"])])
    janon))
        (JR.send this jm_add_1 (JR.get-field f_innerJPanel this)))))
    (define/public (jm_innerJPanelKeyReleased_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Key Pressed1"))))
    (define/public (jm_innerJPanelKeyPressed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Key Pressed2"))))
    (define/public (jm_innerJPanelKeyTyped_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Key Pressed3"))))
    (define/public (jm_keyPressed_1 _keyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getCurrentFrame_0) jm_keyPressed_1 _keyEvent))))
    (define/public (jm_keyReleased_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_keyTyped_1 _keyEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_delete_1 _evt)
    (let ([_canvasJPanelHashMap JR.null][_frameInt JR.null])
      (let/ec jreturn
        (set! _canvasJPanelHashMap (JR.send this jm_getCanvasHashMap_0))
        (when (JR.send _canvasJPanelHashMap jm_containsKey_1 (JR.send _evt jm_getTreeNode_0))
            (begin
            (JR.send (JR.get-field f_canvasHolderJPanel this) jm_removeAll_0)
            (set! _frameInt (JR.send _canvasJPanelHashMap jm_get_1 (JR.send _evt jm_getTreeNode_0)))
            (JR.send (JR.get-field f_canvasJPanelList this) jm_remove_1 (JR.i32 (JR.toIntegral _frameInt)))
            (JR.send this jm_select_1 (JR.i32 (JR.toIntegral _frameInt))))))))
    (define/public (jm_rotate_1 _evt)
    (let ([_canvasJPanelHashMap JR.null][_treeNode JR.null][_frameInt JR.null][_canvasJPanel JR.null])
      (let/ec jreturn
        (set! _canvasJPanelHashMap (JR.send this jm_getCanvasHashMap_0))
        (set! _treeNode (JR.send _evt jm_getTreeNode_0))
        (set! _frameInt (JR.send _canvasJPanelHashMap jm_get_1 (JR.send _evt jm_getTreeNode_0)))
        (set! _canvasJPanel (JR.send (JR.get-field f_canvasJPanelList this) jm_get_1 (JR.i32 (JR.toIntegral _frameInt))))
        (when (not (JR.null? _canvasJPanel))
            (begin
            (JR.send _canvasJPanel jm_addAngle_1 (JR.send _evt jm_getAngle_0))
            (JR.send this jm_select_1 (JR.i32 (JR.toIntegral _frameInt)))))
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 "Canvas Rotated"))))
    (define/public (jm_explode_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_explodeAll_0))))
    (define/public (jm_autoExplode_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_autoExplode_2 10 0))))
    (define/public (jm_center_0)
    (let ([_canvasJPanel JR.null])
      (let/ec jreturn
        (set! _canvasJPanel (JR.send this jm_getCurrentFrame_0))
        (JR.send _canvasJPanel jm_center_0))))
    (define/public (jm_center_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_center_0))))
    (define/public (jm_run_0)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (let/ec jbreak (let jloop () (when #t
                    (let/ec jcontinue
                (if (JR.send this jm_isPlaying_0)
                    (begin
                    (set! _size (JR.send (JR.get-field f_canvasJPanelList this) jm_size_0))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index _size)
                            (let/ec jcontinue
                        (when (not (JR.send this jm_isPlaying_0))
                            (begin
                            (jbreak (void))))
                        (JR.send this jm_select_1 _index)
                        (Thread.jm_sleep_1 100))
                            (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                    (begin
                    (Thread.jm_sleep_1 500)))
                (Thread.jm_sleep_1 250)) (jloop))))))))))
(define (WorkAreaJPanel.jclassValue) WorkAreaJPanel%)
(JR.registerType "WorkAreaJPanel" WorkAreaJPanel%)

(define WorkAreaJPanel.jcell_document 'jnone)
(define (WorkAreaJPanel.jstatic_document)
  (when (eq? WorkAreaJPanel.jcell_document 'jnone) (set! WorkAreaJPanel.jcell_document JR.null))
  WorkAreaJPanel.jcell_document)
(define (WorkAreaJPanel.jsetstatic_document value) (set! WorkAreaJPanel.jcell_document value))

(define (WorkAreaJPanel.jinit_4 this _name _dimension _x _y)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (set-field! f_isPlaying this #f)
    
    (let ([_canvasJPanel JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send this jm_initComponents_0)
            (JR.set-field! f_name this _name)
            (JR.send this jm_initMyComponents_1 _dimension)
            (JR.set-field! f_workAreaJTreeJPanel this (WorkAreaJTreeJPanel.jnew_1 (JR.get-field f_name this)))
            (set! _canvasJPanel (CanvasJPanel.jnew_4 (JR.get-field f_workAreaJTreeJPanel this) (JR.send this jm_getSize_0) _x _y))
            (JR.send (JR.get-field f_canvasJPanelList this) jm_add_1 _canvasJPanel)
            (JR.set-field! f_selectedFrame this 0)
            (JR.send (JR.get-field f_propertiesJPanel this) jm_set_1 (JR.get-field f_workAreaJTreeJPanel this))
            (JR.send (JR.get-field f_canvasHolderJPanel this) jm_add_1 _canvasJPanel)))))
(define (WorkAreaJPanel.jnew_4 _name _dimension _x _y)
  (define this (new WorkAreaJPanel% [jclass "WorkAreaJPanel"]))
  (WorkAreaJPanel.jinit_4 this _name _dimension _x _y)
  this)

(define (WorkAreaJPanel.jinit_2 this _workAreaDom _dimension)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (set-field! f_isPlaying this #f)
    
    (let ([_canvasNodeList JR.null][_numberOfFrames JR.null][_node JR.null][_canvasJPanel JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (LOGGING.jm_contains_1 (LOGGING.jstatic_LOADINGERROR))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Constructor Error" this "WorkAreaJPanel" _e)))
            (raise _e)))])
            (JR.send this jm_initComponents_0)
            (JR.set-field! f_name this (JR.send _workAreaDom jm_getName_0))
            (JR.send this jm_initMyComponents_1 _dimension)
            (set! _canvasNodeList (JR.send _workAreaDom jm_getCanvasNodes_0))
            (set! _numberOfFrames (JR.send _canvasNodeList jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _numberOfFrames)
                    (let/ec jcontinue
                (set! _node (JR.send _canvasNodeList jm_get_1 _index))
                (set! _canvasJPanel (CanvasJPanel.jnew_3 (JR.get-field f_workAreaJTreeJPanel this) (JR.send this jm_getSize_0) (CanvasDom.jnew_1 _node)))
                (JR.send (JR.get-field f_canvasJPanelList this) jm_add_1 _canvasJPanel))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.set-field! f_selectedFrame this 0)
            (JR.send (JR.get-field f_canvasHolderJPanel this) jm_add_1 (JR.send this jm_getCurrentFrame_0))
            (JR.send (JR.get-field f_propertiesJPanel this) jm_set_1 (JR.get-field f_workAreaJTreeJPanel this))))))
(define (WorkAreaJPanel.jnew_2 _workAreaDom _dimension)
  (define this (new WorkAreaJPanel% [jclass "WorkAreaJPanel"]))
  (WorkAreaJPanel.jinit_2 this _workAreaDom _dimension)
  this)

(define (WorkAreaJPanel.jm_getDocument_0)
    (let ()
      (let/ec jreturn
        (jreturn (WorkAreaJPanel.jstatic_document)))))



