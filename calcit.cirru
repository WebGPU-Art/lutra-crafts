
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |quaternion/ |lagopus/ |respo.calcit/ |respo-ui.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.state/Op
  :files $ {}
    'app.cmop.sedimentary $ %{} 'FileEntry
      :defs $ {}
        'comp-concentric $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-concentric ()
            let
                r0 2
                t0 $ performance-now
              group ({})
                comp-polylines-marked $ {}
                  :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from concentric-shader
                  :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                    hint-fn $ Fn
                      Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                      -> Unit
                    -> 60 range $ each $ fn (hi)
                      let
                          r $ + 2 r0 $ * 4 hi
                          size $ + 40 $ * r 1
                          angle-unit $ / (* 2 &PI) size
                        -> size inc range $ each $ fn (idx)
                          let
                              angle $ * idx angle-unit
                              x $ * r $ cos angle
                              y $ * r $ sin angle
                            write! $ [] $ lagopus.comp.curves/AxisStrokePoint :vertex (v3 x y 0) 1. hi
                        write! break-mark
                    , &unit
                  :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                    fn () $ shader-params
                      * 0.01 $ - (performance-now) t0 20000
                      , 0 0 0
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'comp-sedimentary $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-sedimentary ()
            let
                r0 80
              group ({})
                comp-polylines-marked $ {}
                  :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from sedimentary-shader
                  :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                    hint-fn $ Fn
                      Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                      -> Unit
                    -> 4000 range $ each $ fn (hi)
                      let
                          r $ + r0 $ random/rand 1600
                          size 4
                          angle-unit $ / (* 2 &PI) size
                          dh $ * -4 hi
                        -> size inc range $ each $ fn (idx)
                          let
                              angle $ * idx angle-unit
                            write! $ [] $ lagopus.comp.curves/AxisStrokePoint :vertex
                              v3
                                * r $ cos angle
                                * r $ sin angle
                                , dh
                              , 3 hi
                        write! break-mark
                    , &unit
                  :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                    fn () $ shader-params 0 0 0 0
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.cmop.sedimentary
          :require
            lagopus.alias :refer $ group object object-writer
            |../shaders/sedimentary.wgsl :default sedimentary-shader
            |../shaders/concentric.wgsl :default concentric-shader
            lagopus.comp.curves :refer $ comp-curves comp-polylines comp-polylines-marked break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.util :refer $ shader-params
            js-ffi.shared :refer $ performance-now
            app.random :as random
    'app.comp.blinks $ %{} 'FileEntry
      :defs $ {} $ 'comp-blinks
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-blinks ()
            object $ {}
              :shader $ lagopus.alias/opt $ js-value:from wgsl-blinks
              :topology $ lagopus.alias/opt :triangle-list
              :attrs-list $ lagopus.alias/opt $ [] (lagopus.alias/AttrShorthand :float32x3 :position) (lagopus.alias/AttrShorthand :float32x3 :direction)
              :data $ lagopus.alias/opt $ -> (range 20000)
                map $ fn (idx)
                  let
                      r0 400
                      r1 4
                      p0 $ v3 (random/rand-shift 0 r0) (random/rand-shift 0 r0) (random/rand-shift 0 r0)
                      v1 $ v3 (random/rand-shift 0 r1) (random/rand-shift 0 r1) (random/rand-shift 0 r1)
                      v2 $ v3 (random/rand-shift 0 r1) (random/rand-shift 0 r1) (random/rand-shift 0 r1)
                      p1 $ &v+ p0 v1
                      p2 $ &v+ p0 v2
                      direction $ v-cross v1 v2
                    [] (lagopus.alias/VertexRow :v2 p0 direction) (lagopus.alias/VertexRow :v2 p1 direction) (lagopus.alias/VertexRow :v2 p2 direction)
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.blinks
          :require
            lagopus.alias :refer $ group object
            |../shaders/blinks.wgsl :default wgsl-blinks
            lagopus.comp.curves :refer $ comp-curves
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.random :as random
    'app.comp.blow $ %{} 'FileEntry
      :defs $ {} $ 'comp-blow
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-blow ()
            let
                points $ fibo-grid-range 400
                width 0.016
              comp-curves $ {}
                :shader $ lagopus.alias/opt $ js-value:from wgsl-blow
                :curves $ lagopus.alias/opt $ -> points
                  mapcat $ fn (p)
                    loop
                        acc $ []
                        a $ random/rand 100
                        step 4
                      if (<= step 0) acc $ let
                          l $ + 40 $ random/rand 160
                          gap $ + 3 $ random/rand 8
                        recur
                          conj acc $ []
                            app.state/curve-point
                              v-scale p $ + gap a
                              * (+ gap a) width
                            app.state/curve-point
                              v-scale p $ + a gap l
                              * (+ a gap l) width
                          + a gap l
                          dec step
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.blow
          :require
            lagopus.alias :refer $ group object
            |../shaders/blow.wgsl :default wgsl-blow
            lagopus.comp.curves :refer $ comp-curves
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.random :as random
    'app.comp.christmas-tree $ %{} 'FileEntry
      :defs $ {}
        '&PHI $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def &PHI
            * 0.5 $ - (sqrt 5) 1
          :examples $ []
          :schema $ quote Number
        'comp-tree-1 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-tree-1 ()
            comp-polylines-marked $ {}
              :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-tree-1
              :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                hint-fn $ Fn
                  Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  -> Unit
                let
                    r0 160
                    size 8000
                    rot $ * &PHI 0.473
                    h0 480
                  -> size range $ each $ fn (idx)
                    let
                        ratio $ / idx size
                        r $ * r0 $ - 1 ratio
                        angle $ * idx rot
                        h $ * ratio h0
                      write! $ [] break-mark
                        lagopus.comp.curves/AxisStrokePoint :vertex (v3 0 h 0) 2 ratio
                        lagopus.comp.curves/AxisStrokePoint :vertex
                          v+
                            v3
                              * r $ cos angle
                              , h $ * r $ sin angle
                            v3 (random/rand-shift 0 22) (random/rand-shift 0 22) (random/rand-shift 0 22)
                          , 10 ratio
                , &unit
              :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                fn () $ let
                    v $ * 0.000001 $ now-ms
                  shader-params
                    - v $ round-js v
                    , 0 0 0
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'comp-tree-2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-tree-2 ()
            let
                r0 180
                h0 540
              group ({})
                comp-polylines-marked $ {}
                  :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-tree-2-strip
                  :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                    hint-fn $ Fn
                      Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                      -> Unit
                    let
                        size 1200
                        rot $ * &PHI 0.06
                        top-rot $ / (* &PI) 0.5
                      -> 1 range $ each $ fn (j)
                        -> size range $ each $ fn (idx)
                          let
                              ratio $ / idx size
                              r $ * r0 $ - 1 ratio
                              angle $ *
                                + (* j top-rot) (* idx rot)
                                - 1 $ pow ratio 20
                              h $ * ratio h0
                              position $ v3
                                * r $ cos angle
                                , h $ * r (sin angle)
                            when
                              = 0 $ .rem idx 16
                              write! $ [] $ lagopus.comp.curves/AxisStrokePoint :vertex position 2 ratio
                              let
                                  out-direction $ v3 (cos angle) 0 $ sin angle
                                  up-direction $ v3 0 1 0
                                  right-direction $ v-cross out-direction up-direction
                                  base-angle $ random-number
                                  a1 $ + base-angle
                                  a2 $ + base-angle $ / &PI 3
                                  a3 $ + base-angle $ * 2 (/ &PI 3.2)
                                write! $ []
                                  lagopus.comp.curves/AxisStrokePoint :vertex
                                    v+ position
                                      v-scale up-direction $ * 10 $ cos a1
                                      v-scale right-direction $ * 10 $ sin a1
                                    , 2 ratio
                                  lagopus.comp.curves/AxisStrokePoint :vertex
                                    v+ position
                                      v-scale up-direction $ * -10 $ cos a1
                                      v-scale right-direction $ * -10 $ sin a1
                                    , 2 ratio
                                  , break-mark
                                    lagopus.comp.curves/AxisStrokePoint :vertex
                                      v+ position
                                        v-scale up-direction $ * 10 $ cos a2
                                        v-scale right-direction $ * 10 $ sin a2
                                      , 2 ratio
                                    lagopus.comp.curves/AxisStrokePoint :vertex
                                      v+ position
                                        v-scale up-direction $ * -10 $ cos a2
                                        v-scale right-direction $ * -10 $ sin a2
                                      , 2 ratio
                                    , break-mark
                                      lagopus.comp.curves/AxisStrokePoint :vertex
                                        v+ position
                                          v-scale up-direction $ * 10 $ cos a3
                                          v-scale right-direction $ * 10 $ sin a3
                                        , 2 ratio
                                      lagopus.comp.curves/AxisStrokePoint :vertex
                                        v+ position
                                          v-scale up-direction $ * -10 $ cos a3
                                          v-scale right-direction $ * -10 $ sin a3
                                        , 2 ratio
                                      , break-mark
                              write! break-mark
                            write! $ [] $ lagopus.comp.curves/AxisStrokePoint :vertex position 2 ratio
                        write! break-mark
                    , &unit
                  :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                    fn () $ let
                        v $ * 0.000001 $ now-ms
                      shader-params
                        - v $ round-js v
                        , 0 0 0
                comp-polylines-marked $ {}
                  :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-tree-2-strip
                  :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                    hint-fn $ Fn
                      Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                      -> Unit
                    let
                        size 40
                        angle-unit $ / (* 2 &PI) size
                      -> size inc range $ each $ fn (idx)
                        let
                            angle $ * idx angle-unit
                          write! $ [] $ lagopus.comp.curves/AxisStrokePoint :vertex
                            v3
                              * r0 $ cos angle
                              , 0 $ * r0 $ sin angle
                            , 1 1
                    , &unit
                  :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                    fn () $ let
                        v $ * 0.000001 $ now-ms
                      shader-params
                        - v $ round-js v
                        , 0 0 0
                comp-tree-1
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'comp-tree-3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-tree-3 ()
            let
                r0 180
                h0 540
              group ({})
                comp-polylines-marked $ {}
                  :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-tree-3-strip
                  :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                    hint-fn $ Fn
                      Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                      -> Unit
                    -> 28 range $ each $ fn (hi)
                      let
                          r $ - r0 $ * 6.4 hi
                          size $ floor r
                          angle-unit $ / (* 2 &PI) size
                          dh $ * 20 hi
                        -> size inc range $ each $ fn (idx)
                          let
                              angle $ * idx angle-unit
                            write! $ [] $ lagopus.comp.curves/AxisStrokePoint :vertex
                              v3
                                * r $ cos angle
                                , dh $ * r $ sin angle
                              , 8 hi
                        write! break-mark
                    , &unit
                  :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                    fn () $ shader-params 0 0 0 0
                comp-tree-dark-area r0 h0
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'comp-tree-dark-area $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-tree-dark-area (r0 h0)
            object $ {}
              :shader $ lagopus.alias/opt $ js-value:from wgsl-tree-2-dark
              :topology $ lagopus.alias/opt :triangle-list
              :attrs-list $ lagopus.alias/opt $ [] (lagopus.alias/AttrShorthand :float32x3 :position)
              :data $ lagopus.alias/opt $ let
                  size 10
                  angle-unit $ / (* 2 &PI) size
                -> size range $ map $ fn (idx)
                  let
                      angle $ * idx angle-unit
                      angle2 $ * (inc idx) angle-unit
                    []
                      lagopus.alias/VertexRow :v1 $ v3 0 (- h0 4) 0
                      lagopus.alias/VertexRow :v1 $ v3
                        * (- r0 4) (cos angle)
                        , 0 $ * (- r0 4) (sin angle)
                      lagopus.alias/VertexRow :v1 $ v3
                        * (- r0 4) (cos angle2)
                        , 0 $ * (- r0 4) (sin angle2)
          :examples $ []
          :schema $ quote $ Fn Number Number (-> JsObject) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.christmas-tree
          :require
            lagopus.alias :refer $ group object object-writer
            |../shaders/tree-1.wgsl :default wgsl-tree-1
            |../shaders/tree-2-strip.wgsl :default wgsl-tree-2-strip
            |../shaders/tree-2-dark.wgsl :default wgsl-tree-2-dark
            |../shaders/tree-3-strip.wgsl :default wgsl-tree-3-strip
            lagopus.comp.curves :refer $ comp-curves comp-polylines comp-polylines-marked break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.util :refer $ shader-params round-js random-number
            js-ffi.shared :refer $ now-ms
            app.random :as random
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-container (store)
            let
                states $ :states store
                show? $ :show-tabs? store
              ; js/console.log $ :tab store
              group ({})
                match (:tab store)
                  :cube $ comp-cubes
                  :helicoid $ comp-helicoid
                  :hyperbolic-helicoid $ comp-hyperbolic-helicoid $ cursor-state states ([] :hh)
                  :globe $ comp-globe
                  :fur $ comp-fur
                  :petal-wireframe $ comp-petal-wireframe
                  :mums $ comp-mums
                  :flower-ball $ with-cpu-time $ comp-flower-ball
                  :blow $ comp-blow
                  :triangles $ comp-triangles
                  :segments $ comp-segments-fractal
                  :quaternion-fold $ comp-quaternion-fold
                  :hopf $ comp-hopf-fiber
                    cursor-state states $ [] :hopf
                    , show?
                  :fireworks $ comp-fireworks
                  :blinks $ comp-blinks
                  :split-triangles $ comp-split-triangles
                  :cubes-tree $ comp-cubes-tree
                  :prime-walk $ comp-prime-walk
                  :prime-pyramid $ comp-prime-pyramid
                  :tree-1 $ comp-tree-1
                  :tree-2 $ comp-tree-2
                  :tree-3 $ comp-tree-3
                  :sedimentary $ comp-sedimentary
                  :concentric $ comp-concentric
                  :snowing $ comp-snowflakes-demo
                  _ $ do
                    eprintln "|Unknown tab" $ :tab store
                    group $ {}
          :examples $ []
          :schema $ quote $ Fn app.state/Store (-> JsObject) (:features :io :state)
        'comp-fur $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-fur ()
            comp-curves $ {}
              :shader $ lagopus.alias/opt $ js-value:from wgsl-fur
              :curves $ lagopus.alias/opt $ -> (range 200)
                map $ fn (idx)
                  let
                      radian $ * 0.2 idx
                      r $ * 0.8 $ sqrt idx
                      base $ v3
                        * r $ cos radian
                        , 0 $ * r (sin radian)
                    -> (range 100)
                      map $ fn (hi)
                        app.state/curve-point
                          v+ base $ v3 0 (* 2 hi) 0
                          , 0.6
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            lagopus.alias :refer $ group object
            |../shaders/cube.wgsl :default cube-wgsl
            |../shaders/fur.wgsl :default wgsl-fur
            lagopus.comp.button :refer $ comp-button
            lagopus.comp.curves :refer $ comp-curves
            lagopus.comp.spots :refer $ comp-spots
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.comp.cube-combo :refer $ comp-cubes
            app.config :refer $ hide-tabs?
            app.comp.helicoid :refer $ comp-helicoid comp-hyperbolic-helicoid
            app.comp.globe :refer $ comp-globe
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.comp.mums :refer $ comp-mums
            app.comp.patels :refer $ comp-petal-wireframe
            app.comp.flower-ball :refer $ comp-flower-ball
            app.comp.blow :refer $ comp-blow
            app.comp.triangles :refer $ comp-triangles
            app.comp.segments-fractal :refer $ comp-segments-fractal
            app.comp.quaterion-fold :refer $ comp-quaternion-fold
            app.comp.hopf-fiber :refer $ comp-hopf-fiber
            app.comp.fireworks :refer $ comp-fireworks
            app.comp.blinks :refer $ comp-blinks
            app.comp.split-triangles :refer $ comp-split-triangles
            app.comp.cubes-tree :refer $ comp-cubes-tree
            app.comp.prime-walk :refer $ comp-prime-walk comp-prime-pyramid
            app.comp.christmas-tree :refer $ comp-tree-1 comp-tree-2 comp-tree-3
            app.cmop.sedimentary :refer $ comp-sedimentary comp-concentric
            app.comp.snowflakes-demo :refer $ comp-snowflakes-demo
            app.state :refer $ cursor-state
    'app.comp.cube-combo $ %{} 'FileEntry
      :defs $ {}
        'comp-cubes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-cubes ()
            let
                cube-count 60
              object $ {}
                :shader $ lagopus.alias/opt $ js-value:from cube-combo-wgsl
                :topology $ lagopus.alias/opt $ do :line-strip :triangle-list
                :attrs-list $ lagopus.alias/opt $ [] (lagopus.alias/AttrShorthand :float32x3 :position) (lagopus.alias/AttrShorthand :float32x3 :metrics) (lagopus.alias/AttrShorthand :uint32 :idx) (lagopus.alias/AttrShorthand :float32x3 :offsets)
                :data $ lagopus.alias/opt $ -> (range cube-count)
                  map $ fn (idx)
                    let
                        area 460
                        base $ v3 (random/rand-shift 0 area) (random/rand-shift 0 area) (random/rand-shift 0 area)
                        size-bound 80
                        offset-x $ + 10 $ random/rand size-bound
                        offset-y $ + 10 $ random/rand size-bound
                        offset-z $ + 10 $ random/rand size-bound
                        offsets $ v3 offset-x offset-y offset-z
                      []
                        cube-vertex idx offsets ([] -1 -1 1)
                          &v+ base $ v3 (negate offset-x) (negate offset-y) offset-z
                        cube-vertex idx offsets ([] 1 -1 1)
                          &v+ base $ v3 offset-x (negate offset-y) offset-z
                        cube-vertex idx offsets ([] 1 -1 -1)
                          &v+ base $ v3 offset-x (negate offset-y) (negate offset-z)
                        cube-vertex idx offsets ([] -1 -1 -1)
                          &v+ base $ v3 (negate offset-x) (negate offset-y) (negate offset-z)
                        cube-vertex idx offsets ([] -1 1 1)
                          &v+ base $ v3 (negate offset-x) offset-y offset-z
                        cube-vertex idx offsets ([] 1 1 1)
                          &v+ base $ v3 offset-x offset-y offset-z
                        cube-vertex idx offsets ([] 1 1 -1)
                          &v+ base $ v3 offset-x offset-y $ negate offset-z
                        cube-vertex idx offsets ([] -1 1 -1)
                          &v+ base $ v3 (negate offset-x) offset-y $ negate offset-z
                :indices $ lagopus.alias/opt $ let
                    indices $ concat & $ [] ([] 0 1 2 0 2 3) ([] 0 1 5 0 4 5) ([] 1 2 6 1 6 5) ([] 2 3 6 3 6 7) ([] 0 3 4 3 4 7) ([] 4 5 6 4 6 7)
                  -> (range cube-count)
                    map $ fn (idx)
                      -> indices $ map $ fn (x)
                        + x $ * 8 idx
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
        'cube-vertex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn cube-vertex (idx offsets metrics position)
            {}
              :idx $ lagopus.alias/opt idx
              :offsets $ lagopus.alias/opt offsets
              :metrics $ lagopus.alias/opt metrics
              :position $ lagopus.alias/opt position
          :examples $ []
          :schema $ quote $ Fn Number quaternion.vector/V3 (List Number) quaternion.vector/V3
            -> $ Map Tag lagopus.alias/OptionValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.cube-combo
          :require
            lagopus.alias :refer $ group object
            |../shaders/cube-combo.wgsl :default cube-combo-wgsl
            lagopus.comp.button :refer $ comp-button
            lagopus.comp.curves :refer $ comp-curves
            lagopus.comp.spots :refer $ comp-spots
            quaternion.vector :refer $ v+ v3 &v+
            app.random :as random
    'app.comp.cubes-tree $ %{} 'FileEntry
      :defs $ {}
        'Cube $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Cube
            :cube quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3
          :examples $ []
          :schema $ quote EnumDef
        'branch-next $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn branch-next (cube write! level)
            when (>= level 0) (render-cube cube write!)
              let
                  cube2 $ rotate-d1 cube 0.2 0.8
                  cube3 $ rotate-d2 cube 0.1 0.9
                branch-next cube2 write! $ dec level
                branch-next cube3 write! $ dec level
            , &unit
          :examples $ []
          :schema $ quote $ Fn Cube
            Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
            , Number (-> Unit) (:features :io)
          :tests $ [] $ %{} 'TestEntry (:name |cube-writer)
            :code $ quote $ branch-next
              Cube :cube (quaternion.vector/v3 0 0 0) (quaternion.vector/v3 1 0 0) (quaternion.vector/v3 1 0 -1) (quaternion.vector/v3 0 0 -1) (quaternion.vector/v3 0 1 0) (quaternion.vector/v3 1 1 0) (quaternion.vector/v3 1 1 -1) (quaternion.vector/v3 0 1 -1)
              fn (chunk)
                hint-fn $ Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                match chunk
                  (List records)
                    do
                      assert= 20 $ count records
                      assert= break-mark $ .unwrap $ last records
                  _ $ raise "|Expected list chunk"
              , 0
            :tags $ #{} :unit
        'comp-cubes-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-cubes-tree ()
            comp-polylines-marked $ {} $ :writer
              lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                hint-fn $ Fn
                  Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  -> Unit
                let
                    cube $ Cube :cube (v3 0 0 0) (v3 100 0 0) (v3 100 0 -100) (v3 0 0 -100) (v3 0 100 0) (v3 100 100 0) (v3 100 100 -100) (v3 0 100 -100)
                  branch-next cube write! 10
                , &unit
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :state)
        'reflect $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reflect (a base)
            let
                base0 $ v-normalize base
                a-l $ v-dot a base0
                a-perp $ v-scale base0 a-l
                a-drop $ &v- a a-perp
              &v- a-perp a-drop
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 (-> quaternion.vector/V3) (:features :io)
        'render-cube $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-cube (cube write!)
            let
                w 1
                l 2
              match cube $
                :cube p0 p1 p2 p3 p4 p5 p6 p7
                write! $ [] (lagopus.comp.curves/AxisStrokePoint :vertex p0 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p1 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p2 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p3 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p0 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p4 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p5 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p6 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p7 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p4 w l) break-mark (lagopus.comp.curves/AxisStrokePoint :vertex p1 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p5 w l) break-mark (lagopus.comp.curves/AxisStrokePoint :vertex p2 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p6 w l) break-mark (lagopus.comp.curves/AxisStrokePoint :vertex p3 w l) (lagopus.comp.curves/AxisStrokePoint :vertex p7 w l) break-mark
          :examples $ []
          :schema $ quote $ Fn Cube
            Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
            -> Unit
        'rotate-d1 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-d1 (cube ratio scale)
            match cube $
              :cube p0 p1 p2 p3 p4 p5 p6 p7
              let
                  p00 $ &v- p0 p0
                  p10 $ &v- p1 p0
                  p20 $ &v- p2 p0
                  p30 $ &v- p3 p0
                  p40 $ &v- p4 p0
                  p50 $ &v- p5 p0
                  p60 $ &v- p6 p0
                  p70 $ &v- p7 p0
                  v1 p10
                  v2 $ &v+ p10 $ v-scale p40 ratio
                  p00' $ reflect (reflect p00 v1) v2
                  p10' $ reflect (reflect p10 v1) v2
                  p20' $ reflect (reflect p20 v1) v2
                  p30' $ reflect (reflect p30 v1) v2
                  p40' $ reflect (reflect p40 v1) v2
                  p50' $ reflect (reflect p50 v1) v2
                  p60' $ reflect (reflect p60 v1) v2
                  p70' $ reflect (reflect p70 v1) v2
                Cube :cube
                  v+ p0 p40 $ v-scale p00' scale
                  v+ p0 p40 $ v-scale p10' scale
                  v+ p0 p40 $ v-scale p20' scale
                  v+ p0 p40 $ v-scale p30' scale
                  v+ p0 p40 $ v-scale p40' scale
                  v+ p0 p40 $ v-scale p50' scale
                  v+ p0 p40 $ v-scale p60' scale
                  v+ p0 p40 $ v-scale p70' scale
          :examples $ []
          :schema $ quote $ Fn Cube Number Number (-> Cube) (:features :io)
        'rotate-d2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-d2 (cube ratio scale)
            match cube $
              :cube p0 p1 p2 p3 p4 p5 p6 p7
              let
                  p01 $ &v- p0 p1
                  p11 $ &v- p1 p1
                  p21 $ &v- p2 p1
                  p31 $ &v- p3 p1
                  p41 $ &v- p4 p1
                  p51 $ &v- p5 p1
                  p61 $ &v- p6 p1
                  p71 $ &v- p7 p1
                  v1 p21
                  v2 $ &v+ p21 $ v-scale p51 ratio
                  p01' $ reflect (reflect p01 v1) v2
                  p11' $ reflect (reflect p11 v1) v2
                  p21' $ reflect (reflect p21 v1) v2
                  p31' $ reflect (reflect p31 v1) v2
                  p41' $ reflect (reflect p41 v1) v2
                  p51' $ reflect (reflect p51 v1) v2
                  p61' $ reflect (reflect p61 v1) v2
                  p71' $ reflect (reflect p71 v1) v2
                Cube :cube
                  v+ p1 p51 $ v-scale p01' scale
                  v+ p1 p51 $ v-scale p11' scale
                  v+ p1 p51 $ v-scale p21' scale
                  v+ p1 p51 $ v-scale p31' scale
                  v+ p1 p51 $ v-scale p41' scale
                  v+ p1 p51 $ v-scale p51' scale
                  v+ p1 p51 $ v-scale p61' scale
                  v+ p1 p51 $ v-scale p71' scale
          :examples $ []
          :schema $ quote $ Fn Cube Number Number (-> Cube) (:features :io)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.cubes-tree
          :require
            lagopus.alias :refer $ group object
            |../shaders/split-triangles.wgsl :default wgsl-split-triangles
            lagopus.comp.curves :refer $ comp-curves comp-polylines comp-polylines-marked break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v-dot v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
    'app.comp.fireworks $ %{} 'FileEntry
      :defs $ {} $ 'comp-fireworks
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-fireworks ()
            group ({})
              comp-polylines-marked $ {}
                :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-fireworks
                :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                  hint-fn $ Fn
                    Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                    -> Unit
                  loop
                      n 0
                    if (&< n 2000)
                      let
                          base $ v3 (random/rand-shift 0 20000) (random/rand-shift 0 2080) (random/rand-shift 0 20000)
                          color $ random/rand 10
                          w $ &+ 2 $ random/rand 6
                        ->
                          fibo-grid-range $ random/rand-int-between 40 400
                          each $ fn (v)
                            let
                                a1 $ random/rand 4
                                a2 $ random/rand 4
                                upper $ random/rand-int 12
                              loop
                                  i 0
                                let
                                    n $ &+ i $ &+ 3 a2
                                    t $ &* 2.2 n
                                    p $ v+ base
                                      v-scale v $ &* 6 $ &* t a1
                                      v-scale (v3 0 -0.4 0)
                                        &* (&* t t) 0.5
                                  write! $ lagopus.comp.curves/AxisStrokePoint :vertex p w color
                                  if (&< i upper)
                                    recur $ inc i
                            write! break-mark
                        recur $ inc n
                  , &unit
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.fireworks
          :require
            lagopus.alias :refer $ group object
            |../shaders/fireworks.wgsl :default wgsl-fireworks
            lagopus.comp.curves :refer $ comp-curves comp-polylines comp-polylines-marked break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.random :as random
    'app.comp.flower-ball $ %{} 'FileEntry
      :defs $ {}
        'build-umbrella $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn build-umbrella (p0 v0 relative parts elevation decay step write!)
            if (&> step 0)
              let
                  l0 $ v-length v0
                  forward $ v-scale v0 $ &/ 1 l0
                  rightward $ v-normalize $ v-cross v0 relative
                  upward $ v-cross rightward forward
                  line0 $ v-scale
                    &v+
                      v-scale forward $ cos elevation
                      v-scale upward $ sin elevation
                    &* l0 decay
                  p-next $ &v+ p0 v0
                  theta0 $ &/ (&* 2 &PI) parts
                  lines $ -> (range parts)
                    map $ fn (idx)
                      rotate-3d v-zero forward (&* theta0 idx) line0
                  width 0.2
                write! $ [] (lagopus.comp.curves/PolylinePoint :vertex p0 width)
                  lagopus.comp.curves/PolylinePoint :vertex (&v+ p0 v0) width
                  , break-mark
                -> lines $ each $ fn (line)
                  build-umbrella p-next line v0 parts elevation decay (dec step) write!
            , &unit
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 Number Number Number Number
            Fn lagopus.comp.curves/PolylineChunk $ -> Unit
            -> Unit
            :features :io
        'comp-flower-ball $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-flower-ball ()
            let
                parts 8
                elevation $ * &PI 0.5
                decay 0.36
                iteration 7
                unit 800
                origin $ v3 0 (negate unit) 0
              comp-polylines $ {}
                :shader $ lagopus.comp.curves/polyline-opt $ js-value:from wgsl-flower-ball
                :writer $ lagopus.comp.curves/polyline-opt $ fn (write!)
                  hint-fn $ Fn
                    Fn lagopus.comp.curves/PolylineChunk $ -> Unit
                    -> Unit
                  ->
                    []
                      [] (v3 0 unit 0) (v3 0 0 1)
                      []
                        v3 0 (negate unit) 0
                        v3 0 0 1
                      [] (v3 unit 0 0) (v3 0 1 0)
                      []
                        v3 (negate unit) 0 0
                        v3 0 1 0
                      [] (v3 0 0 unit) (v3 0 1 0)
                      []
                        v3 0 0 $ negate unit
                        v3 0 1 0
                    take 1
                    each $ fn (pair)
                      build-umbrella origin
                        .unwrap $ nth pair 0
                        .unwrap $ nth pair 1
                        , parts elevation decay iteration write!
                  , &unit
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'v-zero $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def v-zero (v3 0 0 0)
          :examples $ []
          :schema $ quote quaternion.vector/V3
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.flower-ball
          :require
            lagopus.alias :refer $ group object
            |../shaders/flower-ball.wgsl :default wgsl-flower-ball
            lagopus.comp.curves :refer $ comp-curves comp-polylines break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
    'app.comp.globe $ %{} 'FileEntry
      :defs $ {}
        'comp-globe $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-globe ()
            comp-sphere $ {} (; :topology :line-strip) (:shader wgsl-globe) (:iteration 7) (:radius 1800)
              :color $ [] 0.6 0.9 0.7
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :state)
        'wgsl-globe $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def wgsl-globe (inline-shader |globe)
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.globe
          :require
            lagopus.alias :refer $ group object
            |../shaders/cube-combo.wgsl :default cube-combo-wgsl
            lagopus.comp.button :refer $ comp-button
            lagopus.comp.curves :refer $ comp-curves
            lagopus.comp.spots :refer $ comp-spots
            quaternion.core :refer $ c+ v+
            |@calcit/std :refer $ rand rand-shift
            lagopus.comp.sphere :refer $ comp-sphere
            app.config :refer $ inline-shader
    'app.comp.helicoid $ %{} 'FileEntry
      :defs $ {}
        'build-01-grid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn build-01-grid (size s)
            ->
              let
                  range-end size
                range
                  inc $ negate range-end
                  , range-end
              map $ fn (x)
                ->
                  let
                      range-end size
                    range
                      inc $ negate range-end
                      , range-end
                  map $ fn (y)
                    let
                        r $ * s $ &/ 1 size
                        p0 $ [] (* r x) (* r y)
                        p1 $ []
                          * r $ inc x
                          * r y
                        p2 $ [] (* r x)
                          * r $ inc y
                        p3 $ []
                          * r $ inc x
                          * r $ inc y
                      [] (&{} :position p0) (&{} :position p1) (&{} :position p2) (&{} :position p1) (&{} :position p2) (&{} :position p3)
          :examples $ []
          :schema $ quote $ Fn Number Number
            -> $ List $ List
              List $ Map Tag $ List Number
        'comp-helicoid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-helicoid ()
            comp-plate $ {} (; :topology :line-strip)
              :shader $ inline-shader |helicoid
              :iteration 120
              :radius 160
              :color $ [] 0.56 0.8 0.84
              ; :x-direction $ [] 1 0 0
              ; :y-direction $ [] 0 1 0
              :chromatism 0.14
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io)
        'comp-hyperbolic-helicoid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-hyperbolic-helicoid (states)
            let
                cursor $ :cursor states
                tau $ tau-at states
              group ({})
                object $ {}
                  :shader $ lagopus.alias/opt $ js-value:from hyperbolic-helicoid-wgsl
                  :topology $ lagopus.alias/opt $ do :triangle-list :line-strip
                  :attrs-list $ lagopus.alias/opt $ [] (lagopus.alias/AttrShorthand :float32x2 :position)
                  :data $ lagopus.alias/opt $ build-01-grid 80 6
                  :get-params $ lagopus.alias/opt $ fn ()
                    hint-fn $ Fn (-> JsValue) (:features :js-ffi)
                    js-value:from $ shader-params tau 0 0 0
                comp-slider
                  {}
                    :position $ [] 0 240 0
                    :size 12
                    :color $ [] 0.7 0.6 0.5 1.0
                  fn (delta d!)
                    hint-fn $ Fn quaternion.complex/Complex
                      Fn Op $ -> Unit
                      -> Unit
                    match delta $
                      :complex dx _dy
                      d! $ Op :state cursor $ LocalState :hh
                        + tau $ * 0.01 dx
          :examples $ []
          :schema $ quote $ Fn app.state/StateCursor (-> JsObject) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.helicoid
          :require
            lagopus.alias :refer $ group object
            |../shaders/hyperbolic-helicoid.wgsl :default hyperbolic-helicoid-wgsl
            lagopus.comp.button :refer $ comp-button comp-slider
            lagopus.comp.curves :refer $ comp-curves
            lagopus.comp.spots :refer $ comp-spots
            quaternion.core :refer $ c+ v+
            |@calcit/std :refer $ rand rand-shift
            lagopus.comp.plate :refer $ comp-plate
            app.config :refer $ inline-shader
            app.state :refer $ tau-at LocalState Op
            app.util :refer $ shader-params
    'app.comp.hopf-fiber $ %{} 'FileEntry
      :defs $ {}
        'Circle $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Circle (:circle quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3)
          :examples $ []
          :schema $ quote EnumDef
        'calc-k $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calc-k (p0 p1)
            match p0 $
              :v3 x0 _y0 z0
              match p1 $
                :v3 x1 _y1 z1
                * 0.5 $ &/
                  - (v-length2 p1) (v-length2 p0)
                  + (* x0 x1) (* z0 z1)
                    negate $ v-length2 p0
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 (-> Number)
        'comp-hopf-fiber $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-hopf-fiber (states show?)
            let
                cursor $ :cursor states
                base $ base-at states
                rh $ v-normalize $ v-cross base (v3 0 1 0)
                rv $ v-normalize $ v-cross rh base
              group ({})
                if show? (comp-axis) js/null
                if show?
                  comp-drag-point
                    {} (:position base)
                      :color $ [] 1.6 0.6 1.0 1.0
                    fn (move d!)
                      hint-fn $ Fn quaternion.vector/V3
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :state cursor $ LocalState :hopf-base move
                  , js/null
                comp-polylines-marked $ {}
                  :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-hopf
                  :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                    hint-fn $ Fn
                      Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                      -> Unit
                    -> (range 16)
                      each $ fn (ring-idx)
                        let
                            circle-size 60
                          ->
                            range $ inc circle-size
                            map $ fn (idx)
                              let
                                  alpha $ * 0.2 $ + 0.2 ring-idx
                                  start $ v-scale base $ cos alpha
                                  l $ * (v-length base) (sin alpha)
                                  rh1 $ v-scale rh l
                                  rv1 $ v-scale rv l
                                  theta $ * 2 0.333 idx $ / &PI circle-size
                                  p $ v+ start
                                    v-scale rh1 $ cos theta
                                    v-scale rv1 $ sin theta
                                if show? $ write! $ lagopus.comp.curves/AxisStrokePoint :vertex p 1 1
                                , p
                            each $ fn (control)
                              let
                                  circle $ decide-circle control
                                  n 80
                                ->
                                  range $ inc n
                                  each $ fn (idx)
                                    let
                                        ratio $ * 2 idx $ / &PI n
                                      match circle $
                                        :circle center rh rv
                                        write! $ lagopus.comp.curves/AxisStrokePoint :vertex
                                          v-scale
                                            v+ center
                                              v-scale rh $ cos ratio
                                              v-scale rv $ sin ratio
                                            , 200
                                          * 0.8 $ pow ring-idx 0.4
                                          , ring-idx
                                write! break-mark
                    , &unit
          :examples $ []
          :schema $ quote $ Fn app.state/StateCursor Bool (-> JsObject) (:features :io :js-ffi :state)
        'decide-circle $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decide-circle (v0)
            let
                p1 $ v-normalize v0
              match p1 $
                :v3 x _y z
                let
                    p0 $ v3 z 0 $ negate x
                    k $ calc-k p0 p1
                    center $ v-scale p0 k
                    rh $ v- p0 center
                    v1 $ v-cross rh $ v- p1 center
                    rv $ v-scale
                      v-normalize $ v-cross v1 rh
                      v-length rh
                  Circle :circle center rh rv
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (-> Circle) (:features :io)
        'v-length2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-length2 (a)
            match a $
              :v3 x y z
              -> (&* x x)
                &+ $ &* y y
                &+ $ &* z z
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (-> Number)
          :tests $ [] $ %{} 'TestEntry (:name |vector-and-quaternion-projection)
            :code $ quote $ do
              assert= 169 $ v-length2 $ quaternion.vector/v3 3 4 12
              assert= ([] 2 4 6)
                app.comp.quaterion-fold/take3 (quaternion.core/quaternion 9 1 2 3) 2
              assert= 1.5 $ calc-k (quaternion.vector/v3 1 0 0) (quaternion.vector/v3 2 0 0)
              assert=
                [] (quaternion.vector/v3 0 0 0) (quaternion.vector/v3 1 0 0) (quaternion.vector/v3 2 0 0)
                app.comp.patels/build-quadratic-curve (quaternion.vector/v3 0 0 0) (quaternion.vector/v3 2 0 0) 1 $ quaternion.vector/v3 0 0 0
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.hopf-fiber
          :require
            lagopus.alias :refer $ group object
            |../shaders/hopf.wgsl :default wgsl-hopf
            lagopus.comp.curves :refer $ comp-curves comp-polylines comp-polylines-marked break-mark comp-axis
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v- v-normalize v-cross v3
            quaternion.complex :refer $ complex
            app.config :refer $ hide-tabs?
            lagopus.math :refer $ fibo-grid-range rotate-3d
            lagopus.comp.button :refer $ comp-drag-point
            app.state :refer $ base-at LocalState Op
    'app.comp.mums $ %{} 'FileEntry
      :defs $ {}
        'comp-mums $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-mums ()
            let
                points $ fibo-grid-range 400
              comp-curves $ {}
                :shader $ lagopus.alias/opt $ js-value:from wgsl-mums
                :curves $ lagopus.alias/opt $ -> points
                  map $ fn (p)
                    let
                        v $ v-scale p $ * 2
                          pow
                            v-length $ match p $
                              :v3 _x y z
                              v3 0 y z
                            , 3
                          + 0.3 $ random-number
                        path $ roll-curve v
                          v-normalize $ v-cross (v3 0 1 0) v
                          / 0.03 $ pow (v-length v) 2
                      -> path $ map $ fn (p2) (app.state/curve-point p2 2)
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
        'roll-curve $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn roll-curve (v0 axis0 delta)
            let
                steps 80
                dt 2
                p0 $ v3 0 0 0
                ad $ v3 (random-number) (random-number) (random-number)
              loop
                  acc $ .empty $ [] p0
                  position p0
                  v v0
                  axis axis0
                  s 0
                hint-fn $ Fn (List quaternion.vector/V3) quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 Number $ -> (List quaternion.vector/V3)
                if (&>= s steps) (conj acc position)
                  let
                      v-next $ rotate-3d (v3 0 0 0) axis
                        -
                          pow (&* s delta) 7
                          , 0.008
                        , v
                      axis-next $ rotate-3d (v3 0 0 0) ad
                        pow (&* s 0.011) 8
                        , axis
                      next $ &v+ position $ v-scale v dt
                    recur (conj acc position) next v-next axis-next $ inc s
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 Number
            -> $ List quaternion.vector/V3
            :features :io
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.mums
          :require
            lagopus.alias :refer $ group object
            |../shaders/mums.wgsl :default wgsl-mums
            lagopus.comp.curves :refer $ comp-curves
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.util :refer $ random-number
    'app.comp.nav $ %{} 'FileEntry
      :defs $ {}
        'comp-nav $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-nav (store)
            let
                tab $ :tab store
                show-tabs? $ and (not hide-tabs?) (:show-tabs? store)
              div
                {} $ :class-name style-nav
                , & $ if show-tabs?
                  [] $ list-> ({})
                    -> tabs $ map $ fn (pair)
                      let
                          t $ :key pair
                          name $ :title pair
                        [] t $ div
                          {}
                            :class-name $ str-spaced style-tab css/font-fancy!
                            :on-click $ fn (e d!)
                              hint-fn $ Fn respo.schema/RespoEvent
                                Fn Op $ -> Unit
                                -> Unit
                              d! $ Op :tab pair
                            :style $ if (= tab t)
                              {} $ :color :white
                              {}
                          <> name
                  []
          :examples $ []
          :schema $ quote $ Fn app.state/Store (-> respo.schema/Component)
        'style-nav $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-nav
            {} $ |& $ {} (:position :absolute) (:top 12)
          :examples $ []
          :schema $ quote String
        'style-tab $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-tab
            {}
              |& $ {} (:line-height |1.4) (:margin-top 2) (:padding "|0 8px") (:width :fit-content)
                :color $ hsl 0 0 100 0.5
                :cursor :pointer
                :transition-duration |200ms
                :border-radius |4px
                :background-color $ hsl 0 0 0 0.2
              |&:hover $ {}
                :background-color $ hsl 0 0 0 0.5
                :color :white
          :examples $ []
          :schema $ quote String
        'tabs $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def tabs
            [] (NavTab :key :cube :title |Cube :theme :light) (NavTab :key :helicoid :title |Helicoid :theme :dark) (NavTab :key :hyperbolic-helicoid :title |Hyperbolic-helicoid :theme :light) (NavTab :key :globe :title |Globe :theme :light) (NavTab :key :fur :title |Fur :theme :light) (NavTab :key :petal-wireframe :title |Petal-wireframe :theme :light) (NavTab :key :mums :title |Mums :theme :light) (NavTab :key :flower-ball :title |Ball :theme :light) (NavTab :key :blow :title |Blow :theme :light) (NavTab :key :triangles :title |Triangles :theme :light) (NavTab :key :segments :title |Segments :theme :light) (NavTab :key :quaternion-fold :title |Quaternion-fold :theme :dark) (NavTab :key :hopf :title |Hopf :theme :dark) (NavTab :key :fireworks :title |Fireworks :theme :dark) (NavTab :key :blinks :title |Blinks :theme :dark) (NavTab :key :split-triangles :title "|Split Triangles" :theme :light) (NavTab :key :cubes-tree :title "|Cubes tree" :theme :light) (NavTab :key :prime-walk :title "|Prime Walk" :theme :dark) (NavTab :key :prime-pyramid :title "|Prime pyramid" :theme :dark) (NavTab :key :tree-1 :title "|Tree 1" :theme :dark) (NavTab :key :tree-2 :title "|Tree 2" :theme :dark) (NavTab :key :tree-3 :title "|Tree 3" :theme :dark) (NavTab :key :sedimentary :title |Sedimentary :theme :dark) (NavTab :key :concentric :title |Concenytic :theme :dark) (NavTab :key :snowing :title |Snowing :theme :dark)
          :examples $ []
          :schema $ quote $ List NavTab
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.nav
          :require
            respo.core :refer $ defcomp defeffect <> >> div button textarea span input list->
            respo.comp.space :refer $ =<
            respo.css :refer $ defstyle
            respo-ui.css :as css
            respo.util.format :refer $ hsl
            app.config :refer $ hide-tabs?
            app.state :refer $ Op NavTab
    'app.comp.patels $ %{} 'FileEntry
      :defs $ {}
        'build-quadratic-curve $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn build-quadratic-curve (p q step gravity)
            let
                v $ &v- q p
                l $ v-length v
                dd $ &/ l step
                size $ floor dd
                left $ &* 0.5 $ - l (&* size step)
                unit $ v-normalize v
                dist $ ->
                  range $ inc size
                  map $ fn (idx)
                    + left $ * idx step
                l-middle $ * 0.25 l l
              -> dist $ map $ fn (ratio)
                let
                    s $ abs $ &- ratio (&* 0.5 l)
                  &v+
                    &v+ p $ v-scale unit ratio
                    v-scale gravity $ &- l-middle $ pow s 2
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 Number quaternion.vector/V3
            -> $ List quaternion.vector/V3
            :features :io
        'comp-petal-wireframe $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-petal-wireframe ()
            let
                large-frame $ fibo-grid-range 48
                small-frame $ fibo-grid-range 12
                lines $ -> large-frame $ mapcat
                  fn (x)
                    map small-frame $ fn (y) ([] x y)
              comp-curves $ {}
                :shader $ lagopus.alias/opt $ js-value:from wgsl-petal-wireframe
                :curves $ lagopus.alias/opt $ -> lines
                  map $ fn (pair)
                    let
                        from $ .unwrap $ nth pair 0
                        to $ .unwrap $ nth pair 1
                        points $ build-quadratic-curve
                          v-scale
                            match from $
                              :v3 x y z
                              v3 (* 0.4 x) y z
                            , 400
                          v-scale
                            match to $
                              :v3 x y z
                              v3
                                - (* 0.4 x) 0.5
                                , y z
                            , 180
                          , 16 $ v3 0 -0.0016 0
                      map points $ fn (p) (app.state/curve-point p 1.)
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.patels
          :require
            lagopus.alias :refer $ group object
            |../shaders/petal-wireframe.wgsl :default wgsl-petal-wireframe
            lagopus.comp.curves :refer $ comp-curves
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
    'app.comp.prime-walk $ %{} 'FileEntry
      :defs $ {}
        'comp-prime-pyramid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-prime-pyramid ()
            comp-polylines-marked $ {}
              :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-prime-walk
              :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                hint-fn $ Fn
                  Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  -> Unit
                prime-pyramid (v3 0 0 0) primes write! 8 0 0
                , &unit
              :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                fn () $ shader-params
                  * 0.8 $ - (now-ms) start-time 8000
                  , 0 0 0
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'comp-prime-walk $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-prime-walk ()
            comp-polylines-marked $ {}
              :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-prime-walk
              :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                hint-fn $ Fn
                  Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  -> Unit
                prime-walk (v3 0 0 0) primes write! 8 0 0
                , &unit
              :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                fn () $ shader-params
                  * 0.4 $ - (now-ms) start-time 8000
                  , 0 0 0
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'cube-middle-moves $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def cube-middle-moves
            [] (v3 1 0 0) (v3 0 1 0) (v3 0 0 -1) (v3 1 0 0) (v3 0 -1 0) (v3 0 0 -1) (v3 -1 0 0) (v3 0 -1 0) (v3 0 0 1) (v3 -1 0 0) (v3 0 1 0) (v3 0 0 1)
          :examples $ []
          :schema $ quote $ List quaternion.vector/V3
        'load-primes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro load-primes ()
            &data-to-code $ parse-cirru-edn-as (read-file |./primes.cirru) (List Number)
          :examples $ []
          :schema $ quote $ Macro
            -> $ Expr $ List Number
            :capabilities :fs-read
        'moves $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def moves
            [] (v3 1 0 0) (v3 0 0 -1) (v3 0 1 0) (v3 -1 0 0) (v3 0 0 1) (v3 0 -1 0)
          :examples $ []
          :schema $ quote $ List quaternion.vector/V3
        'oct-moves $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def oct-moves
            [] (v3 1 0 0) (v3 -1 0 0) (v3 -1 0 0) (v3 1 0 0) (v3 0 1 0) (v3 0 -1 0) (v3 0 -1 0) (v3 0 1 0) (v3 0 0 1) (v3 0 0 -1) (v3 0 0 -1) (v3 0 0 1)
          :examples $ []
          :schema $ quote $ List quaternion.vector/V3
        'octahedron-moves $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def octahedron-moves
            [] (v3 1 0 1) (v3 0 1 -1) (v3 1 -1 0) (v3 -1 0 -1) (v3 0 -1 1) (v3 -1 1 0)
          :examples $ []
          :schema $ quote $ List quaternion.vector/V3
        'prime-pyramid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prime-pyramid (base primes write! width step prev)
            match (destruct-list primes)
              (:some p0 ps)
                let
                    m octahedron-moves
                    move-direction $ .unwrap $ nth m
                      &number:rem step $ count m
                    len $ - p0 prev
                    move $ v-scale move-direction $ * len 10
                    next $ &v+ base move
                  write! $ lagopus.comp.curves/AxisStrokePoint :vertex base width prev
                  recur next ps write! width (inc step) p0
              (:none) :ok
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (List Number)
            Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
            , Number Number Number (-> Tag)
        'prime-walk $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prime-walk (base primes write! width step prev)
            match (destruct-list primes)
              (:some p0 ps)
                let
                    move-direction $ .unwrap $ nth moves (&number:rem step 6)
                    len $ - p0 prev
                    move $ v-scale move-direction $ * len 10
                    next $ &v+ base move
                  write! $ lagopus.comp.curves/AxisStrokePoint :vertex base width prev
                  recur next ps write! width (inc step) p0
              (:none) :ok
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (List Number)
            Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
            , Number Number Number (-> Tag)
          :tests $ [] $ %{} 'TestEntry (:name |prime-path-writers)
            :code $ quote $ do
              assert= :ok $ prime-walk (quaternion.vector/v3 0 0 0) ([] 2)
                fn (record)
                  hint-fn $ Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  assert=
                    lagopus.comp.curves/AxisStrokePoint :vertex (quaternion.vector/v3 0 0 0) 1 0
                    , record
                , 1 0 0
              assert= :ok $ prime-pyramid (quaternion.vector/v3 0 0 0) ([] 2)
                fn (record)
                  hint-fn $ Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  assert=
                    lagopus.comp.curves/AxisStrokePoint :vertex (quaternion.vector/v3 0 0 0) 1 0
                    , record
                , 1 0 0
            :tags $ #{} :unit
        'primes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def primes (load-primes)
          :examples $ []
          :schema $ quote $ List Number
        'pyramid-moves $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def pyramid-moves
            let
                p1 $ v3 -1 0 $ / -1 (sqrt 2)
                p2 $ v3 1 0 $ / -1 (sqrt 2)
                p3 $ v3 0 -1 $ / 1 (sqrt 2)
                p4 $ v3 0 1 $ / 1 (sqrt 2)
              [] (&v- p2 p1) (&v- p3 p2) (&v- p4 p3) (&v- p1 p4)
          :examples $ []
          :schema $ quote $ List quaternion.vector/V3
        'start-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def start-time (now-ms)
          :examples $ []
          :schema $ quote Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.prime-walk
          :require
            lagopus.alias :refer $ group object
            |../shaders/prime-walk.wgsl :default wgsl-prime-walk
            lagopus.comp.curves :refer $ comp-curves comp-polylines break-mark comp-polylines-marked
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            js-ffi.shared :refer $ now-ms
            app.util :refer $ shader-params
    'app.comp.quaterion-fold $ %{} 'FileEntry
      :defs $ {}
        'comp-quaternion-fold $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-quaternion-fold ()
            let () $ with-cpu-time $ lagopus.alias/object-writer-with
              {}
                :topology $ lagopus.alias/opt :line-strip
                :shader $ lagopus.alias/opt $ js-value:from wgsl-quaternion-fold
                :attrs-list $ lagopus.alias/opt $ [] (lagopus.alias/AttrShorthand :float32x3 :position)
              fn (write!)
                hint-fn $ Fn
                  Fn (List app.state/PositionVertex) (-> Unit)
                  -> Unit
                fold-line4 8 (quaternion 0 0 0 0) (quaternion 200 0 0 0) (quaternion 0 0 0 25) (quaternion 10 10 10 25) (quaternion 10 10 -10 25) (quaternion 0 0 0 25)
                  q-inverse $ quaternion 0 0 0 50
                  , 0.1 write!
                , &unit
              fn (record _idx)
                hint-fn $ Fn app.state/PositionVertex Number $ -> lagopus.alias/VertexAttribute
                match record $
                  :vertex pos
                  , pos
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi)
        'fold-line3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn fold-line3
            level base v a b c full' minimal-seg write!
            let
                v' $ &q* v full'
                branch-a $ &q* v' a
                branch-b $ &q* v' b
                branch-c $ &q* v' c
              if
                or (<= level 0)
                  &< (q-length2 v) minimal-seg
                write! $ []
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-a) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-b) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-c) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base v) 20
                do
                  fold-line3 (dec level) base branch-a a b c full' minimal-seg write!
                  fold-line3 (dec level) (&q+ base branch-a) (&q- branch-b branch-a) a b c full' minimal-seg write!
                  fold-line3 (dec level) (&q+ base branch-b) (&q- branch-c branch-b) a b c full' minimal-seg write!
                  fold-line3 (dec level) (&q+ base branch-c) (&q- v branch-c) a b c full' minimal-seg write!
          :examples $ []
          :schema $ quote $ Fn Number quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion Number
            Fn (List app.state/PositionVertex) (-> Unit)
            -> Unit
        'fold-line4 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn fold-line4
            level base v a b c d full' minimal-seg write!
            let
                v' $ &q* v full'
                branch-a $ &q* v' a
                branch-b $ &q* v' b
                branch-c $ &q* v' c
                branch-d $ &q* v' d
                s 10
                dec-level $ &- level 1
              if
                or (&<= level 0)
                  &< (q-length2 v) minimal-seg
                write! $ []
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-b) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-b) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-c) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base branch-d) 20
                  app.state/PositionVertex :vertex $ take3 (&q+ base v) 20
                do
                  fold-line4 dec-level base branch-a a b c d full' minimal-seg write!
                  fold-line4 dec-level (&q+ base branch-a) (&q- branch-b branch-a) a b c d full' minimal-seg write!
                  fold-line4 dec-level (&q+ base branch-b) (&q- branch-c branch-b) a b c d full' minimal-seg write!
                  fold-line4 dec-level (&q+ base branch-c) (&q- branch-d branch-c) a b c d full' minimal-seg write!
                  fold-line4 dec-level (&q+ base branch-d) (&q- v branch-d) a b c d full' minimal-seg write!
          :examples $ []
          :schema $ quote $ Fn Number quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion Number
            Fn (List app.state/PositionVertex) (-> Unit)
            -> Unit
        'take3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn take3 (v s)
            match v $
              :quaternion w x y z
              [] (&* s x) (&* s y) (&* s z)
          :examples $ []
          :schema $ quote $ Fn quaternion.core/Quaternion Number
            -> $ List Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.quaterion-fold
          :require
            lagopus.alias :refer $ group object object-writer
            |../shaders/petal-wireframe.wgsl :default wgsl-petal-wireframe
            lagopus.comp.curves :refer $ comp-polylines break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            quaternion.core :refer $ &q* &q+ &q- q-length2 q-inverse quaternion
            |../shaders/quaternion-fold.wgsl :default wgsl-quaternion-fold
    'app.comp.segments-fractal $ %{} 'FileEntry
      :defs $ {}
        'apply-basis $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn apply-basis (p forward upward right)
            match p $
              :v3 x y z
              v+ (v-scale forward x) (v-scale upward y) (v-scale right z)
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 (-> quaternion.vector/V3)
        'comp-segments-fractal $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-segments-fractal ()
            let
                p1 $ v3 0.46 0.01 0
                p2 $ v3 0.48 0.4 0.1
                p3 $ v3 0.5 0.0 0
                p4 $ v3 0.52 0.4 0.1
                p5 $ v3 0.54 0.01 0
                level 6
                target $ v3 1000 0 0
              comp-polylines $ {} $ :writer
                lagopus.comp.curves/polyline-opt $ fn (write!)
                  hint-fn $ Fn
                    Fn lagopus.comp.curves/PolylineChunk $ -> Unit
                    -> Unit
                  write! $ []
                    lagopus.comp.curves/PolylinePoint :vertex (v3 0 0 0) 4
                    lagopus.comp.curves/PolylinePoint :vertex target 4
                    , break-mark
                  fold-fractal (v3 0 0 0) target (v3 0 0 1) p1 p2 p3 p4 p5 level write!
                  , &unit
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :state)
        'fold-fractal $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn fold-fractal
            base target right p1 p2 p3 p4 p5 level write!
            let
                w $ / 0.5 $ pow level 1.6
                next $ &v- target base
                forward $ v-normalize next
                upward $ v-cross right forward
                l $ v-length next
                point1 $ &v+ base $ v-scale (apply-basis p1 forward upward right) l
                point2 $ &v+ base $ v-scale (apply-basis p2 forward upward right) l
                point3 $ &v+ base $ v-scale (apply-basis p3 forward upward right) l
                point4 $ &v+ base $ v-scale (apply-basis p4 forward upward right) l
                point5 $ &v+ base $ v-scale (apply-basis p5 forward upward right) l
                m $ middle base target
              if (&> level 1)
                do
                  ; write! $ [] (: vertex base w) (: vertex point1 w) (: vertex point2 w) (: vertex point3 w) (: vertex point4 w) (: vertex target w) break-mark
                  let
                      right1 $ v-normalize $ safe-right
                        v-cross (&v- point1 base)
                          &v- (middle base point1) m
                        , right
                    fold-fractal base point1 right1 p1 p2 p3 p4 p5 (dec level) write!
                  let
                      right2 $ v-normalize $ safe-right
                        v-cross (&v- point2 point1)
                          &v- (middle point1 point2) m
                        , right
                    fold-fractal point1 point2 right2 p1 p2 p3 p4 p5 (dec level) write!
                  let
                      right3 $ v-normalize $ safe-right
                        v-cross (&v- point3 point2)
                          &v- (middle point2 point3) m
                        , right
                    fold-fractal point2 point3 right3 p1 p2 p3 p4 p5 (dec level) write!
                  let
                      right4 $ v-normalize $ safe-right
                        v-cross (&v- point4 point3)
                          &v- (middle point3 point4) m
                        , right
                    fold-fractal point3 point4 right4 p1 p2 p3 p4 p5 (dec level) write!
                  let
                      right5 $ v-normalize $ safe-right
                        v-cross (&v- point4 point4)
                          &v- (middle point4 point5) m
                        , right
                    fold-fractal point4 target right5 p1 p2 p3 p4 p5 (dec level) write!
                  let
                      right6 $ v-normalize $ safe-right
                        v-cross (&v- target point5)
                          &v- (middle point5 target) m
                        , right
                    fold-fractal point4 target right6 p1 p2 p3 p4 p5 (dec level) write!
                write! $ [] (lagopus.comp.curves/PolylinePoint :vertex base w) (lagopus.comp.curves/PolylinePoint :vertex point1 w) (lagopus.comp.curves/PolylinePoint :vertex point2 w) (lagopus.comp.curves/PolylinePoint :vertex point3 w) (lagopus.comp.curves/PolylinePoint :vertex point4 w) (lagopus.comp.curves/PolylinePoint :vertex point5 w) (lagopus.comp.curves/PolylinePoint :vertex target w) break-mark
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 Number
            Fn lagopus.comp.curves/PolylineChunk $ -> Unit
            -> Unit
            :features :io
        'middle $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn middle (base target)
            v-scale (&v+ base target) 0.5
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 (-> quaternion.vector/V3)
        'safe-right $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn safe-right (v right)
            if
              &= 0 $ v-length v
              , right v
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 (-> quaternion.vector/V3)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.segments-fractal
          :require
            lagopus.alias :refer $ group object
            |../shaders/petal-wireframe.wgsl :default wgsl-petal-wireframe
            lagopus.comp.curves :refer $ comp-polylines break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
    'app.comp.snowflakes-demo $ %{} 'FileEntry
      :defs $ {}
        'Placement $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Placement (:x quaternion.vector/V3) (:y quaternion.vector/V3) (:p quaternion.vector/V3) (:size Number)
          :examples $ []
          :schema $ quote StructDef
        'comp-snowflakes-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-snowflakes-demo ()
            let
                area 80
                item-count 6000
                d-size 2.2
                placements $ -> (range item-count)
                  map $ fn (i)
                    let
                        p $ v3 (random-shift 0 area)
                          do (random-shift 0 area) 0
                          random-shift 0 area
                        a $ v3 (random-scaled 100) (random-scaled 100) (random-scaled 100)
                        b $ v3 (random-scaled 100) (random-scaled 100) (random-scaled 100)
                        c $ v-cross a b
                        a1 $ v-normalize a
                        c1 $ v-normalize c
                      Placement :x a1 :y c1 :p p :size $ pow (random-scaled d-size) 2
              comp-polylines-marked $ {}
                :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-snowing
                :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                  hint-fn $ Fn
                    Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                    -> Unit
                  each
                    range $ .len placements
                    fn (idx)
                      let
                          info $ .unwrap $ get placements idx
                          x $ :x info
                          y $ :y info
                          size $ :size info
                          picked-shape $ match
                            floor $ * (random-scaled 1) 7
                            0 snowflake-shape
                            1 snowflake-shape-bare
                            2 snowflake-shape-sparse
                            3 snowflake-shape-hairy
                            4 snowflake-shape-ring
                            5 snowflake-shape-branch
                            6 snowflake-shape-star
                            _ snowflake-shape-sparse
                          seed $ random-scaled 20
                        each picked-shape $ fn (path)
                          let
                              from $ .unwrap $ get path :from
                              to $ .unwrap $ get path :to
                            write! $ []
                              lagopus.comp.curves/AxisStrokePoint :vertex (project-point x y size from) 0.4 idx
                              lagopus.comp.curves/AxisStrokePoint :vertex (project-point x y size to) 0.4 idx
                              , break-mark
                            , &unit
                  , &unit
                :get-params $ lagopus.comp.curves/marked-polyline-opt $ js-value:from
                  fn () $ time-params $ &* 0.08
                    - (performance-now) start-time
                :compute-options $ lagopus.comp.curves/marked-polyline-opt $ js-value:from (particle-options item-count)
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'particle-options $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn particle-options (item-count)
            let
                values $ mapcat (range item-count)
                  fn (_idx)
                    map (range 12)
                      fn (_component) (random-shift 0 100)
              js-object (:particleCount item-count)
                :initialBuffer $ calcit.js/new js/Float32Array $ calcit.js/to-js-data values
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn Number (-> JsObject) (:features :js-ffi)
        'project-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn project-point (x y size point)
            match point $
              :complex a b
              v+
                v-scale x $ * size a
                v-scale y $ * size b
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 Number quaternion.complex/Complex (-> quaternion.vector/V3)
        'random-scaled $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn random-scaled (size)
            js-ffi.contract/expect-number |rand $ random/rand size
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'random-shift $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn random-shift (center radius)
            js-ffi.contract/expect-number |rand_shift $ random/rand-shift center radius
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
        'rotate-branches $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-branches (branch0)
            loop
                acc branch0
                template branch0
                level 5
              if (= level 0) acc $ let
                  xs $ -> template $ map
                    fn (info)
                      let
                          from $ .unwrap $ get info :from
                          to $ .unwrap $ get info :to
                        {}
                          :from $ &c* from snowflake-rotation
                          :to $ &c* to snowflake-rotation
                recur (concat acc xs) xs $ dec level
          :examples $ []
          :schema $ quote $ Fn
            List $ Map Tag quaternion.complex/Complex
            -> $ List $ Map Tag quaternion.complex/Complex
        'snowflake-rotation $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-rotation
            complex 0.5 $ * 0.5 sqrt3
          :examples $ []
          :schema $ quote quaternion.complex/Complex
        'snowflake-shape $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape
            let
                branch0 $ []
                  {}
                    :from $ complex 0 0
                    :to $ complex 1 0
                  {}
                    :from $ complex 0 0
                    :to $ complex 0.24 0.16
                  {}
                    :from $ complex 0.6 0
                    :to $ complex 0.84 0.34
                  {}
                    :from $ complex 0.6 0
                    :to $ complex 0.84 -0.34
                  {}
                    :from $ complex 0.3 0
                    :to $ complex 0.56 0.26
                  {}
                    :from $ complex 0.3 0
                    :to $ complex 0.56 -0.26
                  {}
                    :from $ complex 0.80 0
                    :to $ complex 0.92 0.16
                  {}
                    :from $ complex 0.80 0
                    :to $ complex 0.92 -0.16
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'snowflake-shape-bare $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-bare
            let
                branch0 $ [] $ {}
                  :from $ complex 0 0
                  :to $ complex 0.6 0
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'snowflake-shape-branch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-branch
            let
                branch0 $ []
                  {}
                    :from $ complex 0 0
                    :to $ complex 0.8 0
                  {}
                    :from $ complex 0 0
                    :to $ complex 0.4 0.16
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'snowflake-shape-hairy $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-hairy
            let
                branch0 $ []
                  {}
                    :from $ complex 0 0
                    :to $ complex 1 0
                  {}
                    :from $ complex 0.6 0
                    :to $ complex 0.84 0.34
                  {}
                    :from $ complex 0.6 0
                    :to $ complex 0.84 -0.34
                  {}
                    :from $ complex 0.7 0
                    :to $ complex 0.9 0.27
                  {}
                    :from $ complex 0.7 0
                    :to $ complex 0.9 -0.27
                  {}
                    :from $ complex 0.80 0
                    :to $ complex 0.92 0.16
                  {}
                    :from $ complex 0.80 0
                    :to $ complex 0.92 -0.16
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'snowflake-shape-ring $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-ring
            let
                branch0 $ [] $ {}
                  :from $ complex 0.4 0.44
                  :to $ complex 0.4 -0.44
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'snowflake-shape-sparse $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-sparse
            let
                branch0 $ []
                  {}
                    :from $ complex 0 0
                    :to $ complex 0.9 0
                  {}
                    :from $ complex 0.32 0
                    :to $ complex 0.66 0.54
                  {}
                    :from $ complex 0.32 0
                    :to $ complex 0.66 -0.54
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'snowflake-shape-star $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-star
            let
                branch0 $ []
                  {}
                    :from $ complex 0 0
                    :to $ complex 0.8 0
                  {}
                    :from $ complex 0.42 0.12
                    :to $ complex 0.58 -0.12
                  {}
                    :from $ complex 0.58 0.12
                    :to $ complex 0.42 -0.12
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List (Map Tag quaternion.complex/Complex)
        'sqrt3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def sqrt3 (sqrt 3)
          :examples $ []
          :schema $ quote Number
        'start-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def start-time (performance-now)
          :examples $ []
          :schema $ quote Number
        'time-params $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn time-params (elapsed) (calcit.js/js-array elapsed)
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn Number (-> JsObject) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.snowflakes-demo
          :require
            quaternion.vector :refer $ v+ v-scale v-cross v-normalize v3
            quaternion.complex :refer $ &c* complex
            |../shaders/snowing.wgsl :default wgsl-snowing
            lagopus.comp.curves :refer $ comp-polylines-marked break-mark
            js-ffi.shared :refer $ performance-now
            app.random :as random
    'app.comp.split-triangles $ %{} 'FileEntry
      :defs $ {}
        'comp-split-triangles $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-split-triangles ()
            comp-polylines-marked $ {}
              :shader $ lagopus.comp.curves/marked-polyline-opt $ js-value:from wgsl-split-triangles
              :writer $ lagopus.comp.curves/marked-polyline-opt $ fn (write!)
                hint-fn $ Fn
                  Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
                  -> Unit
                let
                    s 1
                  split-triangles
                    v-scale (v3 1000 0 0) s
                    v-scale (v3 -500 0 -800) s
                    v-scale (v3 -500 0 800) s
                    v-scale (v3 0 1200 0) s
                    , 0 true write!
                , &unit
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'split-triangles $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn split-triangles (p1 p2 p3 p4 level root? write!)
            let
                w 4
                p5 $ v-scale (v+ p1 p2 p3 p4) 0.25
                max-level 5
              if (>= level max-level)
                write! $ [] (lagopus.comp.curves/AxisStrokePoint :vertex p1 w level) (lagopus.comp.curves/AxisStrokePoint :vertex p5 w level) (lagopus.comp.curves/AxisStrokePoint :vertex p2 w level) break-mark (lagopus.comp.curves/AxisStrokePoint :vertex p3 w level) (lagopus.comp.curves/AxisStrokePoint :vertex p5 w level) (lagopus.comp.curves/AxisStrokePoint :vertex p4 w level) break-mark
              when (< level max-level)
                split-triangles p1 p2 p3 p5 (inc level) false write!
                split-triangles p1 p2 p4 p5 (inc level) false write!
                split-triangles p1 p3 p4 p5 (inc level) false write!
                split-triangles p2 p3 p4 p5 (inc level) false write!
            , &unit
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 Number Bool
            Fn lagopus.comp.curves/MarkedPolylineChunk $ -> Unit
            -> Unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.split-triangles
          :require
            lagopus.alias :refer $ group object
            |../shaders/split-triangles.wgsl :default wgsl-split-triangles
            lagopus.comp.curves :refer $ comp-curves comp-polylines comp-polylines-marked break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
    'app.comp.triangles $ %{} 'FileEntry
      :defs $ {}
        'build-sierpinski-triangles $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn build-sierpinski-triangles (p1 p2 p3 p4 level w dup? write!)
            if dup?
              write! $ [] (lagopus.comp.curves/PolylinePoint :vertex p2 w) (lagopus.comp.curves/PolylinePoint :vertex p3 w) (lagopus.comp.curves/PolylinePoint :vertex p4 w) (lagopus.comp.curves/PolylinePoint :vertex p2 w) break-mark
              write! $ [] (lagopus.comp.curves/PolylinePoint :vertex p1 w) (lagopus.comp.curves/PolylinePoint :vertex p2 w) (lagopus.comp.curves/PolylinePoint :vertex p3 w) (lagopus.comp.curves/PolylinePoint :vertex p4 w) (lagopus.comp.curves/PolylinePoint :vertex p2 w) break-mark (lagopus.comp.curves/PolylinePoint :vertex p4 w) (lagopus.comp.curves/PolylinePoint :vertex p1 w) (lagopus.comp.curves/PolylinePoint :vertex p3 w) break-mark
            if (&> level 0)
              let
                  p1-2 $ v-scale (&v+ p1 p2) 0.5
                  p1-3 $ v-scale (&v+ p1 p3) 0.5
                  p1-4 $ v-scale (&v+ p1 p4) 0.5
                  p2-3 $ v-scale (&v+ p2 p3) 0.5
                  p2-4 $ v-scale (&v+ p2 p4) 0.5
                  p3-4 $ v-scale (&v+ p3 p4) 0.5
                  p-all $ &v+
                    &v+ p1 $ &v+ p2 p3
                    , p4
                  p-04 $ v-scale (&v- p-all p4) third
                  p-03 $ v-scale (&v- p-all p3) third
                  p-02 $ v-scale (&v- p-all p2) third
                  p-01 $ v-scale (&v- p-all p1) third
                if
                  > (random-number) 0.1
                  build-sierpinski-triangles p1 p1-2 p1-3 p1-4 (dec level) w true write!
                build-sierpinski-triangles p2 p1-2 p2-3 p2-4 (dec level) w true write!
                build-sierpinski-triangles p3 p1-3 p2-3 p3-4 (dec level) w true write!
                build-sierpinski-triangles p4 p1-4 p2-4 p3-4 (dec level) w true write!
            , &unit
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 Number Number Bool
            Fn lagopus.comp.curves/PolylineChunk $ -> Unit
            -> Unit
        'comp-triangles $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-triangles ()
            comp-polylines $ {}
              :shader $ lagopus.comp.curves/polyline-opt $ js-value:from wgsl-triangles
              :writer $ lagopus.comp.curves/polyline-opt $ fn (write!)
                hint-fn $ Fn
                  Fn lagopus.comp.curves/PolylineChunk $ -> Unit
                  -> Unit
                build-sierpinski-triangles (v3 1000 0 0) (v3 -500 0 -800) (v3 -500 0 800) (v3 0 1200 0) 10 0.1 false write!
                , &unit
          :examples $ []
          :schema $ quote $ Fn (-> JsObject) (:features :io :js-ffi :state)
        'third $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def third (&/ 1 3)
          :examples $ []
          :schema $ quote Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.triangles
          :require
            lagopus.alias :refer $ group object
            |../shaders/triangles.wgsl :default wgsl-triangles
            lagopus.comp.curves :refer $ comp-curves comp-polylines break-mark
            quaternion.vector :refer $ v+ &v+ v-scale v-length &v- v-normalize v-cross v3
            app.config :refer $ hide-tabs?
            lagopus.cursor :refer $ >>
            lagopus.math :refer $ fibo-grid-range rotate-3d
            app.util :refer $ random-number
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'IsMobileResult $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait IsMobileResult
            .any $ Fn Self $ -> Bool
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :any |any
          :schema $ quote Trait
        'bloom? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def bloom?
            = |true $ .unwrap-or (get-env |bloom) |false
          :examples $ []
          :schema $ quote Bool
        'detect-mobile? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn detect-mobile? ()
            let
                call-ismobile $ js-cast ismobile $ Fn (JsNullish JsObject) (-> IsMobileResult) (:features :js-ffi)
                result $ call-ismobile js/window.navigator
              expect-bool |ismobile.any $ .-any result
          :examples $ []
          :schema $ quote $ Fn (-> Bool) (:features :js-ffi)
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            &= |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'hide-tabs? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def hide-tabs?
            = |true $ .unwrap-or (get-env |hide-tabs) |false
          :examples $ []
          :schema $ quote Bool
        'inline-shader $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro inline-shader (path)
            read-file $ str |shaders/ path |.wgsl
          :examples $ []
          :schema $ quote $ Macro (Expr String)
            -> $ Expr String
            :capabilities :fs-read
        'mobile? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mobile? (detect-mobile?)
          :examples $ []
          :schema $ quote Bool
        'remote-control? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def remote-control?
            .some? $ get-env |remote-control
          :examples $ []
          :schema $ quote Bool
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
          :require (|ismobilejs :default ismobile)
            js-ffi.contract :refer $ expect-bool
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store
            Store :states (empty-tree) :tab
              to-tag $ .unwrap-or (get-env |tab) |concentric
              , :theme :dark :show-tabs? true :show-controls? true
          :examples $ []
          :schema $ quote $ Ref Store
        'RemoteActionHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait RemoteActionHost
            .button $ Fn Self $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :button |button
          :schema $ quote Trait
        'canvas $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def canvas
            .unwrap $ query-selector |canvas
          :examples $ []
          :schema $ quote js-ffi.browser/DomElementHost
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            if dev? $ log-op! op
            let
                store @*store
                next-store $ updater store op
              if (not= next-store store)
                do (reset! *store next-store) (render-app!)
            , &unit
          :examples $ []
          :schema $ quote $ Fn Op (-> Unit) (:features :io :js-ffi :state)
        'log-op! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn log-op! (op) (js/console.log op) &unit
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn Op (-> Unit) (:features :js-ffi)
        'loop-paint! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn loop-paint! ()
            let
                paint! $ js-cast paintLagopusTree $ Fn (-> Unit) (:features :js-ffi)
              request-animation-frame! $ fn (_timestamp)
                hint-fn $ Fn Number (-> Unit) (:features :js-ffi)
                paint!
                loop-paint!
                , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (hint-fn Async)
            let
                enable-bloom! $ js-cast enableBloom $ Fn (-> Unit) (:features :js-ffi)
                init-context! $ js-cast initializeContext $ Fn (-> JsObject) (:features :js-ffi)
                init-textures! $ js-cast initializeCanvasTextures $ Fn (-> Unit) (:features :js-ffi)
                start-control! $ js-cast startControlLoop $ Fn Number JsValue (-> Unit) (:features :js-ffi)
                register-shader! $ js-cast registerShaderResult $ Fn JsValue (-> Unit) (:features :js-ffi)
                reset-canvas! $ js-cast resetCanvasSize $ Fn js-ffi.browser/DomElementHost (-> Unit) (:features :js-ffi)
                setup-mouse! $ js-cast setupMouseEvents $ Fn js-ffi.browser/DomElementHost (-> Unit) (:features :js-ffi)
                setup-remote! $ js-cast setupRemoteControl $ Fn
                  Fn RemoteActionHost (-> Unit) (:features :io :js-ffi :state)
                  -> Unit
                  :features :js-ffi
                load-gamepad! $ js-cast loadGamepadControl $ Fn (-> Unit) (:features :js-ffi)
              if
                and bloom? $ not mobile?
                enable-bloom!
              if dev? $ calcit.js/load-console-formatter!
              calcit.js/js-await $ init-context!
              init-textures!
              render-app!
              start-control! 10 $ js-value:from onControlEvent
              register-shader! $ js-value:from handle-compilation
              calcit.js/set! js/window.onresize $ fn (_e)
                hint-fn $ Fn JsObject (-> Unit) (:features :js-ffi)
                reset-canvas! canvas
                init-textures!
              reset-canvas! canvas
              setup-mouse! canvas
              if remote-control? $ setup-remote! $ fn (action)
                hint-fn $ Fn RemoteActionHost (-> Unit) (:features :io :js-ffi :state)
                let
                    button $ js-ffi.contract/expect-string |remote.button $ .-button action
                  if (&= button |toggle)
                    dispatch! $ Op :toggle
                    if (&= button |switch)
                      dispatch! $ Op :switch
                      js/console.warn "|Unknown Action" action
                  , &unit
              loop-paint!
              load-gamepad!
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target
            .unwrap $ respo-browser/query-selector |.app
          :examples $ []
          :schema $ quote respo.dom/DomElement
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!) (render-app!) (println |Reloaded.)
                (js-cast hud! (Fn String String (-> Unit) (:features :js-ffi)))
                  , |ok~ |OK
              (js-cast hud! (Fn String (JsNullish JsObject) (-> Unit) (:features :js-ffi)))
                , |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            let
                store @*store
                tree $ comp-container store
                nav $ assert-type
                  respo.memo/with-memo-frame $ fn () $ respo.memo/memo-comp-by :header comp-nav store
                  , respo.schema/Component
                render-tree! $ js-cast renderLagopusTree $ Fn JsObject JsValue (-> Unit) (:features :js-ffi)
              reset-clear-color! $ .unwrap-or bg-color $ theme-color (:theme store)
              render-tree! tree $ js-value:from dispatch!
              render! mount-target nav $ fn (op) (dispatch! op)
              , &unit
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'theme-color $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn theme-color (theme)
            match theme
              :white $ lagopus.config/ClearColor :rgba 0.9 0.9 0.9 0.98
              :dark $ lagopus.config/ClearColor :rgba 0.04 0 0.1 0.98
              :gray $ lagopus.config/ClearColor :rgba 0.3 0.3 0.3 0.98
              _ $ lagopus.config/ClearColor :rgba 0.04 0 0.1 0.98
          :examples $ []
          :schema $ quote $ Fn Tag (-> lagopus.config/ClearColor)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            app.comp.container :refer $ comp-container
            |@triadica/lagopus :refer $ setupMouseEvents onControlEvent paintLagopusTree renderLagopusTree initializeContext resetCanvasSize initializeCanvasTextures registerShaderResult enableBloom loadGamepadControl
            |@triadica/touch-control :refer $ renderControl startControlLoop
            app.config :refer $ dev? mobile? bloom? remote-control?
            |bottom-tip :default hud!
            |./calcit.build-errors :default build-errors
            lagopus.util :refer $ handle-compilation reset-clear-color!
            app.updater :refer $ updater
            |@triadica/lagopus/lib/remote-control.mjs :refer $ setupRemoteControl
            app.comp.nav :refer $ comp-nav
            respo.core :refer $ render! clear-cache!
            js-ffi.browser :refer $ query-selector request-animation-frame!
            app.state :refer $ Store empty-tree Op
            lagopus.config :refer $ bg-color
            respo.ffi.browser :as respo-browser
    'app.random $ %{} 'FileEntry
      :defs $ {}
        'rand $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand (n)
            js-ffi.contract/expect-number |@calcit/std/rand $ std/rand n
          :examples $ []
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'rand-int $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-int (n)
            js-ffi.contract/expect-number |@calcit/std/rand-int $ std/rand-int n
          :examples $ []
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'rand-int-between $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-int-between (n m)
            js-ffi.contract/expect-number |@calcit/std/rand-int $ std/rand-int n m
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
        'rand-shift $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-shift (n dn)
            js-ffi.contract/expect-number |@calcit/std/rand-shift $ std/rand-shift n dn
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.random
          :require $ |@calcit/std :as std
    'app.state $ %{} 'FileEntry
      :defs $ {}
        'LineItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion LineItem app.state/LinePoint lagopus.comp.curves/PolylineBreak
          :examples $ []
          :schema $ quote UnionDef
        'LinePoint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum LinePoint (:vertex quaternion.vector/V3 Number)
          :examples $ []
          :schema $ quote EnumDef
        'LocalState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum LocalState (:hh Number) (:hopf-base quaternion.vector/V3)
          :examples $ []
          :schema $ quote EnumDef
        'MarkedItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion MarkedItem app.state/MarkedPoint lagopus.comp.curves/PolylineBreak
          :examples $ []
          :schema $ quote UnionDef
        'MarkedPoint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum MarkedPoint (:vertex quaternion.vector/V3 Number Number)
          :examples $ []
          :schema $ quote EnumDef
        'NavTab $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct NavTab (:key Tag) (:title String) (:theme Tag)
          :examples $ []
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :state (List Tag) app.state/LocalState
            :tab app.state/NavTab
            :tau Number
            :toggle
            :switch
          :examples $ []
          :schema $ quote EnumDef
        'PositionVertex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum PositionVertex
            :vertex $ List Number
          :examples $ []
          :schema $ quote EnumDef
        'StateCursor $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct StateCursor
            :cursor $ List Tag
            :data $ Option app.state/LocalState
          :examples $ []
          :schema $ quote StructDef
        'StateTree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct StateTree
            :data $ Option app.state/LocalState
            :branches $ Map Tag app.state/StateTree
          :examples $ []
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:states app.state/StateTree) (:tab Tag) (:theme Tag) (:show-tabs? Bool) (:show-controls? Bool)
            :tau $ Option Number
          :examples $ []
          :schema $ quote StructDef
        'base-at $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn base-at (states)
            match (:data states)
              (:none) (quaternion.vector/v3 90 8 4)
              (:some value)
                match value
                  (:hopf-base base) base
                  _ $ raise |Expected-Hopf-state
          :examples $ []
          :schema $ quote $ Fn StateCursor (-> quaternion.vector/V3)
        'cursor-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn cursor-state (tree cursor)
            StateCursor :cursor cursor :data $ state-at tree cursor
          :examples $ []
          :schema $ quote $ Fn StateTree (List Tag) (-> StateCursor)
        'curve-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn curve-point (p w)
            {} (:position p) (:width w)
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 Number
            -> $ Map Tag lagopus.alias/OptionValue
        'empty-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn empty-tree ()
            StateTree :data None :branches $ {}
          :examples $ []
          :schema $ quote $ Fn (-> StateTree)
        'put-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn put-state (tree cursor value)
            match (destruct-list cursor)
              (:none)
                assoc tree :data $ Some value
              (:some key more)
                assoc tree :branches $ assoc (:branches tree) key $ put-state
                  .unwrap-or
                    get (:branches tree) key
                    empty-tree
                  , more value
          :examples $ []
          :schema $ quote $ Fn StateTree (List Tag) LocalState (-> StateTree)
        'state-at $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn state-at (tree cursor)
            match (destruct-list cursor)
              (:some key more)
                state-at
                  .unwrap-or
                    get (:branches tree) key
                    empty-tree
                  , more
              (:none) (:data tree)
          :examples $ []
          :schema $ quote $ Fn StateTree (List Tag)
            -> $ Option LocalState
        'tau-at $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn tau-at (states)
            match (:data states)
              (:none) 4.0
              (:some value)
                match value
                  (:hh tau) tau
                  _ $ raise |Expected-helicoid-state
          :examples $ []
          :schema $ quote $ Fn StateCursor (-> Number)
        'warn-op! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn warn-op! (op) (js/console.warn "|Unknown op:" op) &unit
          :examples $ []
          :schema $ quote $ Fn Op (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.state
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op)
            match op
              (:state cursor state)
                assoc store :states $ put-state (:states store) cursor state
              (:tab tab)
                -> store
                  assoc :tab $ :key tab
                  assoc :theme $ :theme tab
              (:tau tau)
                assoc store :tau $ Some tau
              (:toggle)
                assoc store :show-tabs? $ not $ :show-tabs? store
              _ $ do (warn-op! op) store
          :examples $ []
          :schema $ quote $ Fn app.state/Store app.state/Op (-> app.state/Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ app.state :refer $ put-state warn-op!
    'app.util $ %{} 'FileEntry
      :defs $ {}
        'interoplate-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn interoplate-line (from to n)
            ->
              range $ inc n
              map $ fn (i)
                let
                    a $ / i n
                    b $ - 1 a
                  v+ (v-scale from a) (v-scale to b)
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 Number
            -> $ List quaternion.vector/V3
        'random-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn random-number ()
            js-ffi.contract/expect-number |Math.random $ js/Math.random
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'round-js $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn round-js (value)
            js-ffi.contract/expect-number |Math.round $ js/Math.round value
          :examples $ []
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'shader-params $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn shader-params (a b c d) (calcit.js/js-array a b c d)
          :examples $ []
          :schema $ quote $ Fn Number Number Number Number (-> JsObject) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.util
          :require $ quaternion.vector :refer $ v+ v-scale
