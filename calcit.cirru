
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (store)
            let
                states $ match (get store :states)
                  (:some raw)
                    if (js-present? raw)
                      match raw
                        (Map m) m
                        _ $ {} $ :cursor ([])
                      {} $ :cursor $ []
                  (:none)
                    {} $ :cursor $ []
                scaled 0.01
              scene ({})
                group
                  {}
                    :scale $ [] scaled scaled scaled
                    :position $ [] -0.4 1 -0.4
                  ambient-light $ {} $ :color 0x666666
                  comp-hopf $ >> states :hopf
                  point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                    :position $ [] 20 40 50
                  point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 200)
                    :position $ [] 0 60 0
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          quatrefoil.alias :refer $ group box sphere point-light ambient-light perspective-camera scene text
          quatrefoil.core :refer $ defcomp >>
          app.comp.hopf :refer $ comp-hopf
    'app.comp.hopf $ %{} 'FileEntry
      :defs $ {}
        'HopfCircle $ %{} 'CodeEntry
          :code $ quote $ defstruct HopfCircle
            :center $ Tuple Number Number Number
            :vx $ Tuple Number Number Number
            :vy $ Tuple Number Number Number
            :scale Number
          :schema $ quote StructDef
        'HopfControlValue $ %{} 'CodeEntry
          :code $ quote $ defunion HopfControlValue Number Bool (List Number)
          :schema $ quote UnionDef
        'as-bool $ %{} 'CodeEntry
          :code $ quote $ defn as-bool (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Bool
          :schema $ quote $ Fn HopfControlValue (-> Bool)
        'as-number $ %{} 'CodeEntry
          :code $ quote $ defn as-number (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Number
          :schema $ quote $ Fn HopfControlValue (-> Number)
        'as-number-list $ %{} 'CodeEntry
          :code $ quote $ defn as-number-list (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value $ List Number
          :schema $ quote $ Fn HopfControlValue
            -> $ List Number
        'comp-hopf $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-hopf (states)
            let
                cursor $ match (get states :cursor)
                  (:some raw)
                    quatrefoil.util.core/require-decoded $ try-decode-map-as raw $ List Tag
                  (:none) ([])
                state $ let
                    default-state $ decode-map-as
                      {}
                        :from $ [] 0 0
                        :r0 1
                        :delta-r 0
                        :size 10
                        :scale 10
                        :layers 1
                        :spiral? false
                      Map Tag app.comp.hopf/HopfControlValue
                  match (get states :data)
                    (:some raw)
                      match
                        try-decode-map-as raw $ Map Tag app.comp.hopf/HopfControlValue
                        (:ok decoded) decoded
                        (:err _) default-state
                    (:none) default-state
                size $ ceil $ match (get state :size)
                  (:some v) (as-number v)
                  (:none) 10
                layers $ ceil $ match (get state :layers)
                  (:some v) (as-number v)
                  (:none) 1
                r0 $ match (get state :r0)
                  (:some v) (as-number v)
                  (:none) 1
                d-r $ match (get state :delta-r)
                  (:some v) (as-number v)
                  (:none) 0
                center $ match (get state :from)
                  (:some v) (as-number-list v)
                  (:none) ([] 0 0)
                center-x $ list-number-at center 0
                center-y $ list-number-at center 1
                center3 $ assert-type ([] center-x center-y 0) (Tuple Number Number Number)
                th-step $ / (* 2 &PI) size
                scale $ match (get state :scale)
                  (:some v) (as-number v)
                  (:none) 10
                spiral? $ match (get state :spiral?)
                  (:some v) (as-bool v)
                  (:none) false
              group ({})
                point-light $ {} (:color 0xffffff) (:intensity 10) (:distance 600)
                  :position $ [] 0 10 0
                group
                  {} $ :position $ [] 0 8 0
                  comp-value-2d
                    {} (:label |From) (:speed 2) (:color 0xffff55) (:show-text? true) (:fract-length 1) (:value center)
                      :position $ [] 0 10 0
                    fn (v d!)
                      fn-type $ Fn (List Number) quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :from v
                  comp-value
                    {} (:speed 2) (:color 0x5555ff) (:label |r0) (:show-text? true) (:fract-length 0) (:value r0)
                      :position $ [] 34 0 0
                    fn (v d!)
                      fn-type $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :r0 v
                  comp-value
                    {} (:speed 4) (:color 0xaaaaff) (:label |size) (:show-text? true) (:fract-length 0) (:value size)
                      :position $ [] 40 0 0
                    fn (v d!)
                      fn-type $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :size v
                  comp-value
                    {} (:speed 4) (:color 0x5555ff) (:label |scale) (:show-text? true) (:fract-length 0) (:value scale)
                      :position $ [] 44 0 0
                    fn (v d!)
                      fn-type $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :scale v
                  comp-value
                    {} (:speed 4) (:color 0x55ffaa) (:label |delta-r) (:show-text? true) (:fract-length 0) (:value d-r)
                      :position $ [] 44 -4 0
                    fn (v d!)
                      fn-type $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :delta-r v
                  comp-value
                    {} (:speed 4) (:color 0x5555ff) (:label |layers) (:show-text? true) (:fract-length 0) (:value layers)
                      :position $ [] 48 -4 0
                    fn (v d!)
                      fn-type $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :layers v
                  comp-switch
                    {} (:color 0xaaffdd) (:label |spiral?) (:show-text? true) (:fract-length 0) (:value spiral?)
                      :position $ [] 48 8 0
                    fn (v d!)
                      fn-type $ Fn Bool quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :spiral? v
                sphere $ {} (:radius 0.4) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0)
                  :position $ [] 0 0 0
                  :material $ {} (:kind :mesh-basic) (:color 0xffffff) (:opacity 0.3) (:transparent true)
                group ({}) & $ -> layers (range)
                  map $ fn (idx)
                    fn-type $ Fn Number $ -> quatrefoil.schema/Shape
                    let
                        r $ + r0 $ * idx d-r
                      tube $ {}
                        :points-fn $ quatrefoil.schema/CurveFn :tube lowed-circle-fn
                        :factor $ {}
                          :center $ [] center-x center-y 0
                          :vx $ [] r 0 0
                          :vy $ [] 0 r 0
                          :scale scale
                        :radius 0.04
                        :tubular-segments 80
                        :radial-segments 8
                        :position $ [] 0 0 0
                        :material $ {} (:kind :mesh-standard) (:color 0x7777ff) (:opacity 0.4) (:transparent true)
                group ({}) & $ -> layers (range)
                  map $ fn (layer-idx)
                    fn-type $ Fn Number $ -> quatrefoil.schema/Shape
                    group ({}) & $ -> size (range)
                      map $ fn (idx)
                        fn-type $ Fn Number $ -> quatrefoil.schema/Shape
                        let
                            r1 $ + r0 (* d-r layer-idx)
                              if spiral?
                                * idx $ / d-r size
                                , 0
                            x $ + center-x $ * r1
                              cos $ * idx th-step
                            y $ + center-y $ * r1
                              sin $ * idx th-step
                            th $ get-angle x y
                            len $ c-length $ complex x y
                            r $ c-length $ complex len 2
                            vertical-angle $ get-angle 2 len
                            rail-r len
                            rail-center $ assert-type
                              []
                                * rail-r $ cos th
                                * rail-r $ sin th
                                , 0
                              Tuple Number Number Number
                            h $ * r $ sin vertical-angle
                            w $ * r $ cos vertical-angle
                            th2 $ + th $ * 0.5 &PI
                            vx $ assert-type
                              []
                                * r $ cos th
                                * r $ sin th
                                , 0
                              Tuple Number Number Number
                            vy $ assert-type
                              []
                                * w $ cos th2
                                * w $ sin th2
                                , h
                              Tuple Number Number Number
                          tube $ {}
                            :points-fn $ quatrefoil.schema/CurveFn :tube lowed-circle-fn
                            :factor $ {}
                              :center $ []
                                * rail-r $ cos th
                                * rail-r $ sin th
                                , 0
                              :vx $ []
                                * r $ cos th
                                * r $ sin th
                                , 0
                              :vy $ []
                                * w $ cos th2
                                * w $ sin th2
                                , h
                              :scale scale
                            :radius 0.08
                            :tubular-segments $ if
                              > (* scale r) 10
                              , 100 60
                            :radial-segments 3
                            :position $ [] 0 0 0
                            :material $ {} (:kind :mesh-standard)
                              :color $ layer-color layer-idx
                              :opacity 1
                              :transparent true
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'const-2PI $ %{} 'CodeEntry
          :code $ quote $ def const-2PI (&* 2 &PI)
          :schema $ quote Number
        'get-angle $ %{} 'CodeEntry
          :code $ quote $ defn get-angle (x y)
            cond
                > x 0
                math-atan $ / y x
              (< x 0)
                + &PI $ math-atan $ / y x
              (> y 0) (* 0.5 &PI)
              (< y 0) (* -0.5 &PI)
              true 0
          :schema $ quote $ Fn Number Number (-> Number)
        'layer-color $ %{} 'CodeEntry
          :code $ quote $ defn layer-color (idx)
            match idx (0 0xaaaa00) (1 0x685aff) (2 0x00ff85) (3 0x00fff9) (4 0xff66aa) (_ 0xaaaaff)
          :schema $ quote $ Fn Number (-> Number)
        'list-number-at $ %{} 'CodeEntry
          :code $ quote $ defn list-number-at (xs idx)
            .unwrap-or (nth xs idx) 0
          :schema $ quote $ Fn (List Number) Number (-> Number)
        'lowed-circle-fn $ %{} 'CodeEntry
          :code $ quote $ defn lowed-circle-fn (t raw-factor)
            let
                m $ match raw-factor
                  (Map v) v
                  _ $ raise "|Expected map factor for HopfCircle"
                read-vec $ fn (k)
                  fn-type $ Fn Tag $ -> (List Number)
                  match (get m k)
                    (:some v)
                      match v
                        (List xs)
                          map xs $ fn (item)
                            fn-type $ Fn quatrefoil.schema/PropValue $ -> Number
                            match item
                              (Number n) n
                              _ 0
                        _ $ [] 0 0 0
                    (:none) ([] 0 0 0)
                center $ read-vec :center
                vx $ read-vec :vx
                vy $ read-vec :vy
                scale $ match (get m :scale)
                  (:some v)
                    match v
                      (Number n) n
                      _ 1
                  (:none) 1
                th $ * t const-2PI
                cos-v $ cos th
                sin-v $ sin th
              []
                * scale $ + (list-number-at center 0)
                  * cos-v $ list-number-at vx 0
                  * sin-v $ list-number-at vy 0
                * scale $ + (list-number-at center 2)
                  * cos-v $ list-number-at vx 2
                  * sin-v $ list-number-at vy 2
                negate $ * scale $ + (list-number-at center 1)
                  * cos-v $ list-number-at vx 1
                  * sin-v $ list-number-at vy 1
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
        'math-atan $ %{} 'CodeEntry
          :code $ quote $ defn math-atan (x)
            quatrefoil.util.core/require-decoded $ try-decode-map-as (js/Math.atan x) 'Number
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.hopf $ :require
          quatrefoil.alias :refer $ group box sphere text line tube point-light
          quatrefoil.core :refer $ defcomp
          quaternion.complex :refer $ &c* &c+ &c- c-length complex
          quatrefoil.comp.control :refer $ comp-value comp-value-2d comp-switch
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store
            {} $ :states $ {}
              :cursor $ []
          :schema $ quote $ Ref quatrefoil.schema/StateMap
        'MobileDetectHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MobileDetectHost
            .mobile? $ Fn app.main/MobileDetectHost $ -> (JsNullish String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :mobile? |mobile
          :schema $ quote Trait
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op op-data)
            if (list? op)
              reset! *store $ updater @*store
                decode-map-as op $ List Tag
                decode-map-as op-data $ Map Tag app.updater/SceneStateValue
              let
                  tag $ decode-map-as op Tag
                  store $ if (= tag :states)
                    let
                        args $ decode-map-as op-data $ Tuple (List Tag) (Map Tag app.updater/SceneStateValue)
                      let[] (path state) args $ updater @*store path state
                    , @*store
                reset! *store store
                , &unit
            render-app!
            , &unit
          :schema $ quote $ Fn Action Payload (-> Unit) (:generics Action Payload) (:features :io :js-ffi :state) (:open :decode)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!)
            (js-cast inject_tree_methods (Fn (-> Unit)))
            set-perspective-camera! $ {} (:fov 40) (:near 0.1) (:far 100)
              :position $ [] 0 1 1
              :aspect $ / (viewport-width) (viewport-height)
            let
                canvas-el $ match (query-selector |canvas)
                  (:some el) el
                  (:none) (raise "|Missing canvas element")
              init-renderer! (js-ffi.contract/expect-object |canvas canvas-el)
                {} $ :background 0x110022
            render-app!
            calcit.js/set! js/window.onkeydown handle-key-event
            render-control!
            handle-control-events
            init-controls!
            println |App-started!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mobile? $ %{} 'CodeEntry
          :code $ quote $ defn mobile? ()
            let
                detector $ js-cast (calcit.js/new mobile-detect js/window.navigator.userAgent) 'app.main/MobileDetectHost
              js-present? $ detector .mobile?
          :schema $ quote $ Fn (-> Bool) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            let
                show! $ js-cast hud! $ Fn String (JsNullish String) (-> Unit)
              if (js-present? build-errors)
                show! |error $ str build-errors
                do
                    js-cast hud! $ Fn String $ -> Unit
                    , |ok~
                  clear-cache!
                  when (mobile?) (clear-control-loop!) (handle-control-events)
                  render-app!
                  calcit.js/set! js/window.onkeydown handle-key-event
                  println |Code-updated.
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! () (; println "|Render app:")
            render-canvas! (comp-container @*store) dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          quatrefoil.core :refer $ render-canvas! init-controls! *global-tree clear-cache! init-renderer! handle-key-event handle-control-events
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          |three :as THREE
          touch-control.core :refer $ render-control! start-control-loop! clear-control-loop!
          |mobile-detect :default mobile-detect
          |bottom-tip :default hud!
          |./calcit.build-errors :default build-errors
          quatrefoil.dsl.object3d-dom :refer $ set-perspective-camera!
          js-ffi.browser :refer $ viewport-width viewport-height query-selector
          |@quatrefoil/utils :refer $ inject_tree_methods
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'SceneStateAtom $ %{} 'CodeEntry
          :code $ quote $ defunion SceneStateAtom Tag Number
          :schema $ quote UnionDef
        'SceneStateNode $ %{} 'CodeEntry
          :code $ quote $ defunion SceneStateNode Tag Number Bool (List SceneStateAtom) (Map Tag SceneStateNode)
          :schema $ quote UnionDef
        'SceneStateValue $ %{} 'CodeEntry
          :code $ quote $ defunion SceneStateValue Tag app.comp.hopf/HopfControlValue
          :schema $ quote UnionDef
        'updater $ %{} 'CodeEntry
          :code $ quote $ defn updater (store path state)
            update-states store $ [] path state
          :schema $ quote $ Fn quatrefoil.schema/StateMap (List Tag) (Map Tag SceneStateValue) (-> quatrefoil.schema/StateMap) (:features :js-ffi)
          :tests $ [] $ %{} 'TestEntry (:name |typed-nested-scene-state)
            :code $ quote $ let
                store $ {} $ :states
                  {} $ :cursor $ []
                state $ decode-map-as
                  {}
                    :from $ [] 1 2
                    :spiral? true
                    :layers 3
                  Map Tag SceneStateValue
                next $ updater store ([] :hopf) state
                expected $ {} $ :states
                  {}
                    :cursor $ []
                    :hopf $ {} $ :data state
              assert= expected next
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          quatrefoil.cursor :refer $ update-states
