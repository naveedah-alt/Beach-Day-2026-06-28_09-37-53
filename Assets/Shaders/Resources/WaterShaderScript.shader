Shader "Shader Graphs/WaterShaderScript"
    {
        Properties
        {
            _Water_Color("Water Color", Color) = (0, 0, 0, 0)
            _Absorption_Color("Absorption Color", Color) = (0, 0, 0, 0)
            _Absorption_Coefficient("Absorption Coefficient", Range(0, 1)) = 0
            _FoamSpeed("FoamSpeed", Float) = 1
            _FoamSize("FoamSize", Float) = 30
            _FoamAmount("FoamAmount", Float) = 0
            _FoamCutoff("FoamCutoff", Float) = 0
            [HDR]_FoamColor("FoamColor", Color) = (4, 4, 4, 1)
            _Direction("Direction", Float) = 0
            _UV("UV", Vector, 2) = (0, 0, 0, 0)
            _Tiling("Tiling", Float) = 0
            _Offset("Offset", Float) = 0
            _TilingFoam("TilingFoam", Range(1, 100)) = 7.4
            _DirectionFoam("DirectionFoam", Range(0, 1)) = 0
            _SpeedFoam("SpeedFoam", Range(0, 1)) = 0.255
            _ColorFoam("ColorFoam", Color) = (1, 1, 1, 0)
            _DistortionFoam("DistortionFoam", Range(0, 10)) = 0
            _RefractionStrength("RefractionStrength", Range(0, 0.05)) = 0.0091
            _RefractionSpeed("RefractionSpeed", Range(0, 1)) = 0.548
            _RefractionScale("RefractionScale", Range(0.01, 0.5)) = 0.219
            [NonModifiableTextureData][NoScaleOffset]_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D("Texture2D", 2D) = "white" {}
            [HideInInspector]_QueueOffset("_QueueOffset", Float) = 0
            [HideInInspector]_QueueControl("_QueueControl", Float) = -1
            [HideInInspector][NoScaleOffset]unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
            [HideInInspector][NoScaleOffset]unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
            [HideInInspector][NoScaleOffset]unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}
            
        }
        SubShader
        {
            Tags
            {
                "RenderPipeline"="UniversalPipeline"
                "RenderType"="Opaque"
                "UniversalMaterialType" = "Lit"
                "Queue"="Geometry"
                "DisableBatching"="False"
                "ShaderGraphShader"="true"
                "ShaderGraphTargetId"="UniversalLitSubTarget"
            }
            Pass
            {
                Name "Universal Forward"
                Tags
                {
                    "LightMode" = "UniversalForward"
                }
            
            // Render State
            Cull Back
                Blend One Zero
                ZTest LEqual
                ZWrite On
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma multi_compile_instancing
                #pragma instancing_options renderinglayer
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            #pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
                #pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
                #pragma multi_compile _ LIGHTMAP_ON
                #pragma multi_compile _ DYNAMICLIGHTMAP_ON
                #pragma multi_compile _ DIRLIGHTMAP_COMBINED
                #pragma multi_compile _ USE_LEGACY_LIGHTMAPS
                #pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
                #pragma multi_compile _ REFLECTION_PROBE_ROTATION
                #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
                #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
                #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
                #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
                #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
                #pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
                #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
                #pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
                #pragma multi_compile _ SHADOWS_SHADOWMASK
                #pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
                #pragma multi_compile_fragment _ _LIGHT_LAYERS
                #pragma multi_compile_fragment _ DEBUG_DISPLAY
                #pragma multi_compile_fragment _ _LIGHT_COOKIES
                #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
                #pragma multi_compile _ EVALUATE_SH_MIXED EVALUATE_SH_VERTEX
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
            #define VARYINGS_NEED_SHADOW_COORD
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_FORWARD
                #define REQUIRE_DEPTH_TEXTURE
                #define REQUIRE_OPAQUE_TEXTURE
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                     float4 uv0 : TEXCOORD0;
                     float4 uv1 : TEXCOORD1;
                     float4 uv2 : TEXCOORD2;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 positionWS;
                     float3 normalWS;
                     float4 tangentWS;
                     float4 texCoord0;
                    #if defined(LIGHTMAP_ON)
                     float2 staticLightmapUV;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                     float2 dynamicLightmapUV;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                     float3 sh;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                     float4 probeOcclusion;
                    #endif
                     float4 fogFactorAndVertexLight;
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                     float4 shadowCoord;
                    #endif
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                     float3 TangentSpaceNormal;
                     float3 WorldSpacePosition;
                     float4 ScreenPosition;
                     float2 NDCPosition;
                     float2 PixelPosition;
                     float4 uv0;
                     float3 TimeParameters;
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                    #if defined(LIGHTMAP_ON)
                     float2 staticLightmapUV : INTERP0;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                     float2 dynamicLightmapUV : INTERP1;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                     float3 sh : INTERP2;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                     float4 probeOcclusion : INTERP3;
                    #endif
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                     float4 shadowCoord : INTERP4;
                    #endif
                     float4 tangentWS : INTERP5;
                     float4 texCoord0 : INTERP6;
                     float4 fogFactorAndVertexLight : INTERP7;
                     float3 positionWS : INTERP8;
                     float3 normalWS : INTERP9;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    #if defined(LIGHTMAP_ON)
                    output.staticLightmapUV = input.staticLightmapUV;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                    output.dynamicLightmapUV = input.dynamicLightmapUV;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                    output.sh = input.sh;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                    output.probeOcclusion = input.probeOcclusion;
                    #endif
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                    output.shadowCoord = input.shadowCoord;
                    #endif
                    output.tangentWS.xyzw = input.tangentWS;
                    output.texCoord0.xyzw = input.texCoord0;
                    output.fogFactorAndVertexLight.xyzw = input.fogFactorAndVertexLight;
                    output.positionWS.xyz = input.positionWS;
                    output.normalWS.xyz = input.normalWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    #if defined(LIGHTMAP_ON)
                    output.staticLightmapUV = input.staticLightmapUV;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                    output.dynamicLightmapUV = input.dynamicLightmapUV;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                    output.sh = input.sh;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                    output.probeOcclusion = input.probeOcclusion;
                    #endif
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                    output.shadowCoord = input.shadowCoord;
                    #endif
                    output.tangentWS = input.tangentWS.xyzw;
                    output.texCoord0 = input.texCoord0.xyzw;
                    output.fogFactorAndVertexLight = input.fogFactorAndVertexLight.xyzw;
                    output.positionWS = input.positionWS.xyz;
                    output.normalWS = input.normalWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Hashes.hlsl"
            #include_with_pragmas "Assets/Stylized Water Shader/Shaders/DistortUV.hlsl"
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            
                void Unity_Reciprocal_Fast_float(float In, out float Out)
                {
                    Out = rcp(In);
                }
                
                void Unity_Multiply_float_float(float A, float B, out float Out)
                {
                Out = A * B;
                }
                
                void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
                {
                    Out = UV * Tiling + Offset;
                }
                
                float2 Unity_GradientNoise_LegacyMod_Dir_float(float2 p)
                {
                float x; Hash_LegacyMod_2_1_float(p, x);
                return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_LegacyMod_float (float2 UV, float3 Scale, out float Out)
                {
                float2 p = UV * Scale.xy;
                float2 ip = floor(p);
                float2 fp = frac(p);
                float d00 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip), fp);
                float d01 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                float d10 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                float d11 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Remap_float(float In, float2 InMinMax, float2 OutMinMax, out float Out)
                {
                    Out = OutMinMax.x + (In - InMinMax.x) * (OutMinMax.y - OutMinMax.x) / (InMinMax.y - InMinMax.x);
                }
                
                void Unity_Add_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A + B;
                }
                
                void Unity_ViewVectorWorld_float(out float3 Out, float3 WorldSpacePosition)
                {
                    Out = _WorldSpaceCameraPos.xyz - GetAbsolutePositionWS(WorldSpacePosition);
                    if(!IsPerspectiveProjection())
                    {
                        Out = GetViewForwardDir() * dot(Out, GetViewForwardDir());
                    }
                }
                
                void Unity_Negate_float3(float3 In, out float3 Out)
                {
                    Out = -1 * In;
                }
                
                void Unity_Divide_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A / B;
                }
                
                void Unity_SceneDepth_Eye_float(float4 UV, out float Out)
                {
                    if (unity_OrthoParams.w == 1.0)
                    {
                        Out = LinearEyeDepth(ComputeWorldSpacePosition(UV.xy, SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), UNITY_MATRIX_I_VP), UNITY_MATRIX_V);
                    }
                    else
                    {
                        Out = LinearEyeDepth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                    }
                }
                
                void Unity_Multiply_float3_float3(float3 A, float3 B, out float3 Out)
                {
                Out = A * B;
                }
                
                void Unity_Add_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A + B;
                }
                
                struct Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                };
                
                void SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float(float2 _UV, Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float IN, out float3 Out_1)
                {
                float3 _ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3;
                Unity_ViewVectorWorld_float(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, IN.WorldSpacePosition);
                float3 _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3;
                Unity_Negate_float3(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3);
                float4 _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4 = IN.ScreenPosition;
                float _Split_add9947d9c99412ebeb698529411e671_R_1_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[0];
                float _Split_add9947d9c99412ebeb698529411e671_G_2_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[1];
                float _Split_add9947d9c99412ebeb698529411e671_B_3_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[2];
                float _Split_add9947d9c99412ebeb698529411e671_A_4_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[3];
                float3 _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3;
                Unity_Divide_float3(_Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3, (_Split_add9947d9c99412ebeb698529411e671_A_4_Float.xxx), _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3);
                float2 _Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2 = _UV;
                float _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float;
                Unity_SceneDepth_Eye_float((float4(_Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2, 0.0, 1.0)), _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float);
                float3 _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3;
                Unity_Multiply_float3_float3(_Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3, (_SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float.xxx), _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3);
                float3 _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                Unity_Add_float3(_Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3, _WorldSpaceCameraPos, _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3);
                Out_1 = _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                }
                
                void Unity_Subtract_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Comparison_GreaterOrEqual_float(float A, float B, out float Out)
                {
                    Out = A >= B ? 1 : 0;
                }
                
                void Unity_Branch_float4(float Predicate, float4 True, float4 False, out float4 Out)
                {
                    Out = Predicate ? True : False;
                }
                
                struct Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                float2 NDCPosition;
                half4 uv0;
                float3 TimeParameters;
                };
                
                void SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(float _Scale, float _Speed, float _Strength, Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float IN, out float2 Expensive_2, out float2 Cheap_1)
                {
                float4 _ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float _Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float = _Scale;
                float _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float;
                Unity_Reciprocal_Fast_float(_Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float, _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float);
                float _Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float = _Speed;
                float _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float;
                Unity_Multiply_float_float(_Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float, IN.TimeParameters.x, _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float);
                float2 _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2;
                Unity_TilingAndOffset_float(IN.uv0.xy, (_Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float.xx), (_Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float.xx), _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2);
                float _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float;
                Unity_GradientNoise_LegacyMod_float(_TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2, float(10), _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float);
                float _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float;
                Unity_Remap_float(_GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float, float2 (0, 1), float2 (-1, 1), _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float);
                float _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float = _Strength;
                float _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float;
                Unity_Multiply_float_float(_Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float, _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float, _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float);
                float4 _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4;
                Unity_Add_float4(_ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4, (_Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float.xxxx), _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4);
                Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.WorldSpacePosition = IN.WorldSpacePosition;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.ScreenPosition = IN.ScreenPosition;
                half3 _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3;
                SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float((_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy), _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3);
                float3 _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3;
                Unity_Subtract_float3(IN.WorldSpacePosition, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3, _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3);
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_R_1_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[0];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[1];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_B_3_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[2];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_A_4_Float = 0;
                float _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean;
                Unity_Comparison_GreaterOrEqual_float(_Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float, float(0), _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean);
                float4 _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float4 _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4;
                Unity_Branch_float4(_Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean, _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4, _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4, _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4);
                Expensive_2 = (_Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4.xy);
                Cheap_1 = (_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy);
                }
                
                void Unity_Add_float2(float2 A, float2 B, out float2 Out)
                {
                    Out = A + B;
                }
                
                void Unity_SceneColor_float(float4 UV, out float3 Out)
                {
                    Out = SHADERGRAPH_SAMPLE_SCENE_COLOR(UV.xy);
                }
                
                void Unity_Multiply_float2_float2(float2 A, float2 B, out float2 Out)
                {
                Out = A * B;
                }
                
                void Unity_Subtract_float(float A, float B, out float Out)
                {
                    Out = A - B;
                }
                
                void Unity_Cosine_float(float In, out float Out)
                {
                    Out = cos(In);
                }
                
                void Unity_Sine_float(float In, out float Out)
                {
                    Out = sin(In);
                }
                
                void Unity_Normalize_float2(float2 In, out float2 Out)
                {
                    Out = normalize(In);
                }
                
                struct Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float
                {
                float3 TimeParameters;
                };
                
                void SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float(float2 _UV, float _Tiling, float _Direction, float _Speed, float2 _Offset, Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float IN, out float2 UV_0)
                {
                float2 _Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2 = _UV;
                float _Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float = _Tiling;
                float2 _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2, (_Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float.xx), _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2);
                float _Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float = _Direction;
                float _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float;
                Unity_Multiply_float_float(_Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float, 2, _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float);
                float _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float;
                Unity_Subtract_float(_Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float, float(1), _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float);
                float Constant_f4d59cebfe0f4c329f183f208a954ba0 = 3.141593;
                float _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float;
                Unity_Multiply_float_float(_Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float, Constant_f4d59cebfe0f4c329f183f208a954ba0, _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float);
                float _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float;
                Unity_Cosine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float);
                float _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float;
                Unity_Sine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2 = float2(_Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2;
                Unity_Normalize_float2(_Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2, _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2);
                float _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float = _Speed;
                float _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float;
                Unity_Multiply_float_float(IN.TimeParameters.x, _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float, _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float);
                float2 _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2, (_Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float.xx), _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2);
                float2 _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2;
                Unity_Add_float2(_Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2, _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2, _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2);
                float2 _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2 = _Offset;
                float2 _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                Unity_Add_float2(_Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2, _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2, _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2);
                UV_0 = _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                }
                
                void Unity_Step_float(float Edge, float In, out float Out)
                {
                    Out = step(Edge, In);
                }
                
                void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A * B;
                }
                
                void Unity_Subtract_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Lerp_float4(float4 A, float4 B, float4 T, out float4 Out)
                {
                    Out = lerp(A, B, T);
                }
                
                void Unity_Exponential_float(float In, out float Out)
                {
                    Out = exp(In);
                }
                
                void Unity_SceneDepth_Linear01_float(float4 UV, out float Out)
                {
                    Out = Linear01Depth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                }
                
                void Unity_Add_float(float A, float B, out float Out)
                {
                    Out = A + B;
                }
                
                float2 Unity_GradientNoise_Deterministic_Dir_float(float2 p)
                {
                    float x; Hash_Tchou_2_1_float(p, x);
                    return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_Deterministic_float (float2 UV, float3 Scale, out float Out)
                {
                    float2 p = UV * Scale.xy;
                    float2 ip = floor(p);
                    float2 fp = frac(p);
                    float d00 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip), fp);
                    float d01 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                    float d10 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                    float d11 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                    fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                    Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Lerp_float3(float3 A, float3 B, float3 T, out float3 Out)
                {
                    Out = lerp(A, B, T);
                }
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                    float3 BaseColor;
                    float3 NormalTS;
                    float3 Emission;
                    float Metallic;
                    float Smoothness;
                    float Occlusion;
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    float4 _Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4 = _Water_Color;
                    float _Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float = _RefractionScale;
                    float _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float = _RefractionSpeed;
                    float _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float = _RefractionStrength;
                    Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float _RefractedUV_7ed30d030ec249adbc172012c5cd140a;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.WorldSpacePosition = IN.WorldSpacePosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.ScreenPosition = IN.ScreenPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.NDCPosition = IN.NDCPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.uv0 = IN.uv0;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.TimeParameters = IN.TimeParameters;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2;
                    SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(_Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float, _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float, _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float, _RefractedUV_7ed30d030ec249adbc172012c5cd140a, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2);
                    float2 _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2;
                    Unity_Add_float2(_RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, float2(0, 0), _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2);
                    float3 _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3;
                    Unity_SceneColor_float((float4(_Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2, 0.0, 1.0)), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3);
                    float3 _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3;
                    Unity_Subtract_float3((_Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4.xyz), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3, _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3);
                    float4 _UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4 = IN.uv0;
                    float _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float = _TilingFoam;
                    float _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float = _DirectionFoam;
                    float _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float = _SpeedFoam;
                    Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float _PanningUV_316911606d134022a4dac9f43999fa7d;
                    _PanningUV_316911606d134022a4dac9f43999fa7d.TimeParameters = IN.TimeParameters;
                    float2 _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2;
                    SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float((_UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4.xy), _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float, _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float, _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float, float2 (0, 0), _PanningUV_316911606d134022a4dac9f43999fa7d, _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2);
                    float _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float = _DistortionFoam;
                    float2 _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2;
                    DistortUV_float(_PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2, _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float, _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2);
                    float4 _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).tex, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).samplerstate, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).GetTransformedUV(_DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2) );
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.r;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_G_5_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.g;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_B_6_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.b;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_A_7_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.a;
                    float _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float;
                    Unity_Step_float(float(0.5), _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float, _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float);
                    float4 _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4 = _ColorFoam;
                    float4 _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4;
                    Unity_Multiply_float4_float4((_Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float.xxxx), _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4, _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4);
                    float4 Color_6c14b3dc3fc6411f87c9a88d9e471930 = IsGammaSpace() ? float4(1, 1, 1, 0) : float4(SRGBToLinear(float3(1, 1, 1)), 0);
                    float4 _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4 = _Water_Color;
                    float4 _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4;
                    Unity_Subtract_float4(Color_6c14b3dc3fc6411f87c9a88d9e471930, _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4);
                    float4 _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4;
                    Unity_Lerp_float4(_Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4, float4(0, 0, 0, 0), _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4);
                    float _Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float = float(-0.5);
                    float _Float_e00562a065994627ab65717389f75b47_Out_0_Float = float(-1);
                    float _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float = _Absorption_Coefficient;
                    float _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float;
                    Unity_Multiply_float_float(_Float_e00562a065994627ab65717389f75b47_Out_0_Float, _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float, _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float);
                    float _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float;
                    Unity_SceneDepth_Eye_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float);
                    float4 _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_R_1_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[0];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_G_2_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[1];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_B_3_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[2];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[3];
                    float _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float;
                    Unity_Subtract_float(_SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float, _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float);
                    float _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float;
                    Unity_Multiply_float_float(_Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float, _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float);
                    float _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float;
                    Unity_Exponential_float(_Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float);
                    float _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float;
                    Unity_Subtract_float(_Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float, _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float);
                    float4 _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4;
                    Unity_Multiply_float4_float4(_Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4, (_Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float.xxxx), _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4);
                    float3 _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3;
                    Unity_Subtract_float3(_Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3, (_Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4.xyz), _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3);
                    float4 _Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4 = IsGammaSpace() ? LinearToSRGB(_FoamColor) : _FoamColor;
                    float _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float;
                    Unity_SceneDepth_Linear01_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float);
                    float _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float;
                    Unity_Multiply_float_float(_SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float, _ProjectionParams.z, _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float);
                    float4 _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_e7666676eef243e68f8977e56fa057e0_R_1_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[0];
                    float _Split_e7666676eef243e68f8977e56fa057e0_G_2_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[1];
                    float _Split_e7666676eef243e68f8977e56fa057e0_B_3_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[2];
                    float _Split_e7666676eef243e68f8977e56fa057e0_A_4_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[3];
                    float _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float = _FoamAmount;
                    float _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float;
                    Unity_Add_float(_Split_e7666676eef243e68f8977e56fa057e0_A_4_Float, _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float);
                    float _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float;
                    Unity_Subtract_float(_Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float, _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float);
                    float _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float = _FoamCutoff;
                    float _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float;
                    Unity_Multiply_float_float(_Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float, _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float, _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float);
                    float _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float = _FoamSpeed;
                    float _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float;
                    Unity_Multiply_float_float(IN.TimeParameters.x, _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float, _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float);
                    float2 _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2;
                    Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), (_Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float.xx), _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2);
                    float _Property_07809bed470b4140a591d12ef263e534_Out_0_Float = _FoamSize;
                    float _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float;
                    Unity_GradientNoise_Deterministic_float(_TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2, _Property_07809bed470b4140a591d12ef263e534_Out_0_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float);
                    float _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float;
                    Unity_Step_float(_Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float, _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float);
                    float3 _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    Unity_Lerp_float3(_Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3, (_Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4.xyz), (_Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float.xxx), _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3);
                    surface.BaseColor = _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    surface.NormalTS = IN.TangentSpaceNormal;
                    surface.Emission = float3(0, 0, 0);
                    surface.Metallic = float(0);
                    surface.Smoothness = float(0.5);
                    surface.Occlusion = float(1);
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                    output.TangentSpaceNormal = float3(0.0f, 0.0f, 1.0f);
                
                
                    output.WorldSpacePosition = input.positionWS;
                    output.ScreenPosition = ComputeScreenPos(TransformWorldToHClip(input.positionWS), _ProjectionParams.x);
                
                    #if UNITY_UV_STARTS_AT_TOP
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x < 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #else
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x > 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #endif
                
                    output.NDCPosition = output.PixelPosition.xy / _ScaledScreenParams.xy;
                    output.NDCPosition.y = 1.0f - output.NDCPosition.y;
                
                    output.uv0 = input.texCoord0;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                    output.TimeParameters = _TimeParameters.xyz; // This is mainly for LW as HD overwrite this value
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/PBRForwardPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "GBuffer"
                Tags
                {
                    "LightMode" = "UniversalGBuffer"
                }
            
            // Render State
            Cull Back
                Blend One Zero
                ZTest LEqual
                ZWrite On
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 4.5
                #pragma exclude_renderers gles3 glcore
                #pragma multi_compile_instancing
                #pragma instancing_options renderinglayer
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            #pragma multi_compile_fragment _ _SCREEN_SPACE_IRRADIANCE
                #pragma multi_compile _ LIGHTMAP_ON
                #pragma multi_compile _ DYNAMICLIGHTMAP_ON
                #pragma multi_compile _ DIRLIGHTMAP_COMBINED
                #pragma multi_compile _ USE_LEGACY_LIGHTMAPS
                #pragma multi_compile _ LIGHTMAP_BICUBIC_SAMPLING
                #pragma multi_compile _ REFLECTION_PROBE_ROTATION
                #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
                #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
                #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
                #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
                #pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
                #pragma multi_compile _ SHADOWS_SHADOWMASK
                #pragma multi_compile _ _MIXED_LIGHTING_SUBTRACTIVE
                #pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
                #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
                #pragma multi_compile_fragment _ _RENDER_PASS_ENABLED
                #pragma multi_compile_fragment _ DEBUG_DISPLAY
                #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_FOG_AND_VERTEX_LIGHT
            #define VARYINGS_NEED_SHADOW_COORD
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_GBUFFER
                #define _FOG_FRAGMENT 1
                #define REQUIRE_DEPTH_TEXTURE
                #define REQUIRE_OPAQUE_TEXTURE
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ProbeVolumeVariants.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                     float4 uv0 : TEXCOORD0;
                     float4 uv1 : TEXCOORD1;
                     float4 uv2 : TEXCOORD2;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 positionWS;
                     float3 normalWS;
                     float4 tangentWS;
                     float4 texCoord0;
                    #if defined(LIGHTMAP_ON)
                     float2 staticLightmapUV;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                     float2 dynamicLightmapUV;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                     float3 sh;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                     float4 probeOcclusion;
                    #endif
                     float4 fogFactorAndVertexLight;
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                     float4 shadowCoord;
                    #endif
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                     float3 TangentSpaceNormal;
                     float3 WorldSpacePosition;
                     float4 ScreenPosition;
                     float2 NDCPosition;
                     float2 PixelPosition;
                     float4 uv0;
                     float3 TimeParameters;
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                    #if defined(LIGHTMAP_ON)
                     float2 staticLightmapUV : INTERP0;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                     float2 dynamicLightmapUV : INTERP1;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                     float3 sh : INTERP2;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                     float4 probeOcclusion : INTERP3;
                    #endif
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                     float4 shadowCoord : INTERP4;
                    #endif
                     float4 tangentWS : INTERP5;
                     float4 texCoord0 : INTERP6;
                     float4 fogFactorAndVertexLight : INTERP7;
                     float3 positionWS : INTERP8;
                     float3 normalWS : INTERP9;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    #if defined(LIGHTMAP_ON)
                    output.staticLightmapUV = input.staticLightmapUV;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                    output.dynamicLightmapUV = input.dynamicLightmapUV;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                    output.sh = input.sh;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                    output.probeOcclusion = input.probeOcclusion;
                    #endif
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                    output.shadowCoord = input.shadowCoord;
                    #endif
                    output.tangentWS.xyzw = input.tangentWS;
                    output.texCoord0.xyzw = input.texCoord0;
                    output.fogFactorAndVertexLight.xyzw = input.fogFactorAndVertexLight;
                    output.positionWS.xyz = input.positionWS;
                    output.normalWS.xyz = input.normalWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    #if defined(LIGHTMAP_ON)
                    output.staticLightmapUV = input.staticLightmapUV;
                    #endif
                    #if defined(DYNAMICLIGHTMAP_ON)
                    output.dynamicLightmapUV = input.dynamicLightmapUV;
                    #endif
                    #if !defined(LIGHTMAP_ON)
                    output.sh = input.sh;
                    #endif
                    #if defined(USE_APV_PROBE_OCCLUSION)
                    output.probeOcclusion = input.probeOcclusion;
                    #endif
                    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
                    output.shadowCoord = input.shadowCoord;
                    #endif
                    output.tangentWS = input.tangentWS.xyzw;
                    output.texCoord0 = input.texCoord0.xyzw;
                    output.fogFactorAndVertexLight = input.fogFactorAndVertexLight.xyzw;
                    output.positionWS = input.positionWS.xyz;
                    output.normalWS = input.normalWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Hashes.hlsl"
            #include_with_pragmas "Assets/Stylized Water Shader/Shaders/DistortUV.hlsl"
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            
                void Unity_Reciprocal_Fast_float(float In, out float Out)
                {
                    Out = rcp(In);
                }
                
                void Unity_Multiply_float_float(float A, float B, out float Out)
                {
                Out = A * B;
                }
                
                void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
                {
                    Out = UV * Tiling + Offset;
                }
                
                float2 Unity_GradientNoise_LegacyMod_Dir_float(float2 p)
                {
                float x; Hash_LegacyMod_2_1_float(p, x);
                return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_LegacyMod_float (float2 UV, float3 Scale, out float Out)
                {
                float2 p = UV * Scale.xy;
                float2 ip = floor(p);
                float2 fp = frac(p);
                float d00 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip), fp);
                float d01 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                float d10 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                float d11 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Remap_float(float In, float2 InMinMax, float2 OutMinMax, out float Out)
                {
                    Out = OutMinMax.x + (In - InMinMax.x) * (OutMinMax.y - OutMinMax.x) / (InMinMax.y - InMinMax.x);
                }
                
                void Unity_Add_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A + B;
                }
                
                void Unity_ViewVectorWorld_float(out float3 Out, float3 WorldSpacePosition)
                {
                    Out = _WorldSpaceCameraPos.xyz - GetAbsolutePositionWS(WorldSpacePosition);
                    if(!IsPerspectiveProjection())
                    {
                        Out = GetViewForwardDir() * dot(Out, GetViewForwardDir());
                    }
                }
                
                void Unity_Negate_float3(float3 In, out float3 Out)
                {
                    Out = -1 * In;
                }
                
                void Unity_Divide_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A / B;
                }
                
                void Unity_SceneDepth_Eye_float(float4 UV, out float Out)
                {
                    if (unity_OrthoParams.w == 1.0)
                    {
                        Out = LinearEyeDepth(ComputeWorldSpacePosition(UV.xy, SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), UNITY_MATRIX_I_VP), UNITY_MATRIX_V);
                    }
                    else
                    {
                        Out = LinearEyeDepth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                    }
                }
                
                void Unity_Multiply_float3_float3(float3 A, float3 B, out float3 Out)
                {
                Out = A * B;
                }
                
                void Unity_Add_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A + B;
                }
                
                struct Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                };
                
                void SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float(float2 _UV, Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float IN, out float3 Out_1)
                {
                float3 _ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3;
                Unity_ViewVectorWorld_float(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, IN.WorldSpacePosition);
                float3 _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3;
                Unity_Negate_float3(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3);
                float4 _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4 = IN.ScreenPosition;
                float _Split_add9947d9c99412ebeb698529411e671_R_1_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[0];
                float _Split_add9947d9c99412ebeb698529411e671_G_2_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[1];
                float _Split_add9947d9c99412ebeb698529411e671_B_3_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[2];
                float _Split_add9947d9c99412ebeb698529411e671_A_4_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[3];
                float3 _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3;
                Unity_Divide_float3(_Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3, (_Split_add9947d9c99412ebeb698529411e671_A_4_Float.xxx), _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3);
                float2 _Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2 = _UV;
                float _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float;
                Unity_SceneDepth_Eye_float((float4(_Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2, 0.0, 1.0)), _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float);
                float3 _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3;
                Unity_Multiply_float3_float3(_Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3, (_SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float.xxx), _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3);
                float3 _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                Unity_Add_float3(_Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3, _WorldSpaceCameraPos, _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3);
                Out_1 = _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                }
                
                void Unity_Subtract_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Comparison_GreaterOrEqual_float(float A, float B, out float Out)
                {
                    Out = A >= B ? 1 : 0;
                }
                
                void Unity_Branch_float4(float Predicate, float4 True, float4 False, out float4 Out)
                {
                    Out = Predicate ? True : False;
                }
                
                struct Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                float2 NDCPosition;
                half4 uv0;
                float3 TimeParameters;
                };
                
                void SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(float _Scale, float _Speed, float _Strength, Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float IN, out float2 Expensive_2, out float2 Cheap_1)
                {
                float4 _ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float _Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float = _Scale;
                float _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float;
                Unity_Reciprocal_Fast_float(_Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float, _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float);
                float _Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float = _Speed;
                float _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float;
                Unity_Multiply_float_float(_Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float, IN.TimeParameters.x, _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float);
                float2 _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2;
                Unity_TilingAndOffset_float(IN.uv0.xy, (_Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float.xx), (_Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float.xx), _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2);
                float _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float;
                Unity_GradientNoise_LegacyMod_float(_TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2, float(10), _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float);
                float _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float;
                Unity_Remap_float(_GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float, float2 (0, 1), float2 (-1, 1), _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float);
                float _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float = _Strength;
                float _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float;
                Unity_Multiply_float_float(_Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float, _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float, _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float);
                float4 _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4;
                Unity_Add_float4(_ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4, (_Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float.xxxx), _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4);
                Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.WorldSpacePosition = IN.WorldSpacePosition;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.ScreenPosition = IN.ScreenPosition;
                half3 _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3;
                SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float((_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy), _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3);
                float3 _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3;
                Unity_Subtract_float3(IN.WorldSpacePosition, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3, _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3);
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_R_1_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[0];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[1];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_B_3_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[2];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_A_4_Float = 0;
                float _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean;
                Unity_Comparison_GreaterOrEqual_float(_Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float, float(0), _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean);
                float4 _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float4 _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4;
                Unity_Branch_float4(_Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean, _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4, _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4, _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4);
                Expensive_2 = (_Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4.xy);
                Cheap_1 = (_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy);
                }
                
                void Unity_Add_float2(float2 A, float2 B, out float2 Out)
                {
                    Out = A + B;
                }
                
                void Unity_SceneColor_float(float4 UV, out float3 Out)
                {
                    Out = SHADERGRAPH_SAMPLE_SCENE_COLOR(UV.xy);
                }
                
                void Unity_Multiply_float2_float2(float2 A, float2 B, out float2 Out)
                {
                Out = A * B;
                }
                
                void Unity_Subtract_float(float A, float B, out float Out)
                {
                    Out = A - B;
                }
                
                void Unity_Cosine_float(float In, out float Out)
                {
                    Out = cos(In);
                }
                
                void Unity_Sine_float(float In, out float Out)
                {
                    Out = sin(In);
                }
                
                void Unity_Normalize_float2(float2 In, out float2 Out)
                {
                    Out = normalize(In);
                }
                
                struct Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float
                {
                float3 TimeParameters;
                };
                
                void SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float(float2 _UV, float _Tiling, float _Direction, float _Speed, float2 _Offset, Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float IN, out float2 UV_0)
                {
                float2 _Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2 = _UV;
                float _Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float = _Tiling;
                float2 _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2, (_Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float.xx), _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2);
                float _Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float = _Direction;
                float _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float;
                Unity_Multiply_float_float(_Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float, 2, _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float);
                float _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float;
                Unity_Subtract_float(_Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float, float(1), _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float);
                float Constant_f4d59cebfe0f4c329f183f208a954ba0 = 3.141593;
                float _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float;
                Unity_Multiply_float_float(_Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float, Constant_f4d59cebfe0f4c329f183f208a954ba0, _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float);
                float _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float;
                Unity_Cosine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float);
                float _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float;
                Unity_Sine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2 = float2(_Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2;
                Unity_Normalize_float2(_Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2, _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2);
                float _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float = _Speed;
                float _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float;
                Unity_Multiply_float_float(IN.TimeParameters.x, _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float, _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float);
                float2 _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2, (_Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float.xx), _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2);
                float2 _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2;
                Unity_Add_float2(_Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2, _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2, _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2);
                float2 _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2 = _Offset;
                float2 _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                Unity_Add_float2(_Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2, _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2, _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2);
                UV_0 = _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                }
                
                void Unity_Step_float(float Edge, float In, out float Out)
                {
                    Out = step(Edge, In);
                }
                
                void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A * B;
                }
                
                void Unity_Subtract_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Lerp_float4(float4 A, float4 B, float4 T, out float4 Out)
                {
                    Out = lerp(A, B, T);
                }
                
                void Unity_Exponential_float(float In, out float Out)
                {
                    Out = exp(In);
                }
                
                void Unity_SceneDepth_Linear01_float(float4 UV, out float Out)
                {
                    Out = Linear01Depth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                }
                
                void Unity_Add_float(float A, float B, out float Out)
                {
                    Out = A + B;
                }
                
                float2 Unity_GradientNoise_Deterministic_Dir_float(float2 p)
                {
                    float x; Hash_Tchou_2_1_float(p, x);
                    return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_Deterministic_float (float2 UV, float3 Scale, out float Out)
                {
                    float2 p = UV * Scale.xy;
                    float2 ip = floor(p);
                    float2 fp = frac(p);
                    float d00 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip), fp);
                    float d01 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                    float d10 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                    float d11 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                    fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                    Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Lerp_float3(float3 A, float3 B, float3 T, out float3 Out)
                {
                    Out = lerp(A, B, T);
                }
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                    float3 BaseColor;
                    float3 NormalTS;
                    float3 Emission;
                    float Metallic;
                    float Smoothness;
                    float Occlusion;
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    float4 _Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4 = _Water_Color;
                    float _Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float = _RefractionScale;
                    float _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float = _RefractionSpeed;
                    float _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float = _RefractionStrength;
                    Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float _RefractedUV_7ed30d030ec249adbc172012c5cd140a;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.WorldSpacePosition = IN.WorldSpacePosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.ScreenPosition = IN.ScreenPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.NDCPosition = IN.NDCPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.uv0 = IN.uv0;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.TimeParameters = IN.TimeParameters;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2;
                    SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(_Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float, _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float, _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float, _RefractedUV_7ed30d030ec249adbc172012c5cd140a, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2);
                    float2 _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2;
                    Unity_Add_float2(_RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, float2(0, 0), _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2);
                    float3 _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3;
                    Unity_SceneColor_float((float4(_Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2, 0.0, 1.0)), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3);
                    float3 _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3;
                    Unity_Subtract_float3((_Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4.xyz), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3, _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3);
                    float4 _UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4 = IN.uv0;
                    float _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float = _TilingFoam;
                    float _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float = _DirectionFoam;
                    float _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float = _SpeedFoam;
                    Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float _PanningUV_316911606d134022a4dac9f43999fa7d;
                    _PanningUV_316911606d134022a4dac9f43999fa7d.TimeParameters = IN.TimeParameters;
                    float2 _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2;
                    SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float((_UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4.xy), _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float, _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float, _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float, float2 (0, 0), _PanningUV_316911606d134022a4dac9f43999fa7d, _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2);
                    float _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float = _DistortionFoam;
                    float2 _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2;
                    DistortUV_float(_PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2, _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float, _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2);
                    float4 _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).tex, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).samplerstate, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).GetTransformedUV(_DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2) );
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.r;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_G_5_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.g;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_B_6_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.b;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_A_7_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.a;
                    float _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float;
                    Unity_Step_float(float(0.5), _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float, _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float);
                    float4 _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4 = _ColorFoam;
                    float4 _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4;
                    Unity_Multiply_float4_float4((_Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float.xxxx), _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4, _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4);
                    float4 Color_6c14b3dc3fc6411f87c9a88d9e471930 = IsGammaSpace() ? float4(1, 1, 1, 0) : float4(SRGBToLinear(float3(1, 1, 1)), 0);
                    float4 _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4 = _Water_Color;
                    float4 _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4;
                    Unity_Subtract_float4(Color_6c14b3dc3fc6411f87c9a88d9e471930, _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4);
                    float4 _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4;
                    Unity_Lerp_float4(_Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4, float4(0, 0, 0, 0), _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4);
                    float _Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float = float(-0.5);
                    float _Float_e00562a065994627ab65717389f75b47_Out_0_Float = float(-1);
                    float _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float = _Absorption_Coefficient;
                    float _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float;
                    Unity_Multiply_float_float(_Float_e00562a065994627ab65717389f75b47_Out_0_Float, _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float, _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float);
                    float _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float;
                    Unity_SceneDepth_Eye_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float);
                    float4 _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_R_1_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[0];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_G_2_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[1];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_B_3_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[2];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[3];
                    float _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float;
                    Unity_Subtract_float(_SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float, _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float);
                    float _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float;
                    Unity_Multiply_float_float(_Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float, _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float);
                    float _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float;
                    Unity_Exponential_float(_Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float);
                    float _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float;
                    Unity_Subtract_float(_Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float, _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float);
                    float4 _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4;
                    Unity_Multiply_float4_float4(_Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4, (_Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float.xxxx), _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4);
                    float3 _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3;
                    Unity_Subtract_float3(_Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3, (_Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4.xyz), _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3);
                    float4 _Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4 = IsGammaSpace() ? LinearToSRGB(_FoamColor) : _FoamColor;
                    float _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float;
                    Unity_SceneDepth_Linear01_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float);
                    float _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float;
                    Unity_Multiply_float_float(_SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float, _ProjectionParams.z, _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float);
                    float4 _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_e7666676eef243e68f8977e56fa057e0_R_1_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[0];
                    float _Split_e7666676eef243e68f8977e56fa057e0_G_2_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[1];
                    float _Split_e7666676eef243e68f8977e56fa057e0_B_3_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[2];
                    float _Split_e7666676eef243e68f8977e56fa057e0_A_4_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[3];
                    float _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float = _FoamAmount;
                    float _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float;
                    Unity_Add_float(_Split_e7666676eef243e68f8977e56fa057e0_A_4_Float, _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float);
                    float _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float;
                    Unity_Subtract_float(_Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float, _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float);
                    float _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float = _FoamCutoff;
                    float _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float;
                    Unity_Multiply_float_float(_Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float, _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float, _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float);
                    float _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float = _FoamSpeed;
                    float _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float;
                    Unity_Multiply_float_float(IN.TimeParameters.x, _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float, _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float);
                    float2 _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2;
                    Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), (_Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float.xx), _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2);
                    float _Property_07809bed470b4140a591d12ef263e534_Out_0_Float = _FoamSize;
                    float _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float;
                    Unity_GradientNoise_Deterministic_float(_TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2, _Property_07809bed470b4140a591d12ef263e534_Out_0_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float);
                    float _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float;
                    Unity_Step_float(_Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float, _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float);
                    float3 _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    Unity_Lerp_float3(_Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3, (_Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4.xyz), (_Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float.xxx), _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3);
                    surface.BaseColor = _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    surface.NormalTS = IN.TangentSpaceNormal;
                    surface.Emission = float3(0, 0, 0);
                    surface.Metallic = float(0);
                    surface.Smoothness = float(0.5);
                    surface.Occlusion = float(1);
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                    output.TangentSpaceNormal = float3(0.0f, 0.0f, 1.0f);
                
                
                    output.WorldSpacePosition = input.positionWS;
                    output.ScreenPosition = ComputeScreenPos(TransformWorldToHClip(input.positionWS), _ProjectionParams.x);
                
                    #if UNITY_UV_STARTS_AT_TOP
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x < 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #else
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x > 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #endif
                
                    output.NDCPosition = output.PixelPosition.xy / _ScaledScreenParams.xy;
                    output.NDCPosition.y = 1.0f - output.NDCPosition.y;
                
                    output.uv0 = input.texCoord0;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                    output.TimeParameters = _TimeParameters.xyz; // This is mainly for LW as HD overwrite this value
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/PBRGBufferPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "ShadowCaster"
                Tags
                {
                    "LightMode" = "ShadowCaster"
                }
            
            // Render State
            Cull Back
                ZTest LEqual
                ZWrite On
                ColorMask 0
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma multi_compile_instancing
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_NORMAL_WS
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_SHADOWCASTER
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 normalWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                     float3 normalWS : INTERP0;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    output.normalWS.xyz = input.normalWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    output.normalWS = input.normalWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            // GraphIncludes: <None>
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            // GraphFunctions: <None>
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                
                    #if UNITY_UV_STARTS_AT_TOP
                    #else
                    #endif
                
                
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShadowCasterPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "MotionVectors"
                Tags
                {
                    "LightMode" = "MotionVectors"
                }
            
            // Render State
            Cull Back
                ZTest LEqual
                ZWrite On
                ColorMask RG
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 3.5
                #pragma multi_compile_instancing
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            // PassKeywords: <None>
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_MOTION_VECTORS
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            // GraphIncludes: <None>
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            // GraphFunctions: <None>
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                
                    #if UNITY_UV_STARTS_AT_TOP
                    #else
                    #endif
                
                
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/MotionVectorPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "DepthOnly"
                Tags
                {
                    "LightMode" = "DepthOnly"
                }
            
            // Render State
            Cull Back
                ZTest LEqual
                ZWrite On
                ColorMask R
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma multi_compile_instancing
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            // PassKeywords: <None>
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_DEPTHONLY
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            // GraphIncludes: <None>
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            // GraphFunctions: <None>
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                
                    #if UNITY_UV_STARTS_AT_TOP
                    #else
                    #endif
                
                
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DepthOnlyPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "DepthNormals"
                Tags
                {
                    "LightMode" = "DepthNormals"
                }
            
            // Render State
            Cull Back
                ZTest LEqual
                ZWrite On
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma multi_compile_instancing
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            // PassKeywords: <None>
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_NORMAL_WS
            #define VARYINGS_NEED_TANGENT_WS
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_DEPTHNORMALS
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                     float4 uv1 : TEXCOORD1;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 normalWS;
                     float4 tangentWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                     float3 TangentSpaceNormal;
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                     float4 tangentWS : INTERP0;
                     float3 normalWS : INTERP1;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    output.tangentWS.xyzw = input.tangentWS;
                    output.normalWS.xyz = input.normalWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    output.tangentWS = input.tangentWS.xyzw;
                    output.normalWS = input.normalWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            // GraphIncludes: <None>
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            // GraphFunctions: <None>
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                    float3 NormalTS;
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    surface.NormalTS = IN.TangentSpaceNormal;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                    output.TangentSpaceNormal = float3(0.0f, 0.0f, 1.0f);
                
                
                
                    #if UNITY_UV_STARTS_AT_TOP
                    #else
                    #endif
                
                
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/DepthNormalsOnlyPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "Meta"
                Tags
                {
                    "LightMode" = "Meta"
                }
            
            // Render State
            Cull Off
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            #pragma shader_feature _ EDITOR_VISUALIZATION
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define ATTRIBUTES_NEED_TEXCOORD1
            #define ATTRIBUTES_NEED_TEXCOORD2
            #define ATTRIBUTES_NEED_INSTANCEID
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define VARYINGS_NEED_TEXCOORD1
            #define VARYINGS_NEED_TEXCOORD2
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_META
                #define _FOG_FRAGMENT 1
                #define REQUIRE_DEPTH_TEXTURE
                #define REQUIRE_OPAQUE_TEXTURE
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                     float4 uv0 : TEXCOORD0;
                     float4 uv1 : TEXCOORD1;
                     float4 uv2 : TEXCOORD2;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 positionWS;
                     float4 texCoord0;
                     float4 texCoord1;
                     float4 texCoord2;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                     float3 WorldSpacePosition;
                     float4 ScreenPosition;
                     float2 NDCPosition;
                     float2 PixelPosition;
                     float4 uv0;
                     float3 TimeParameters;
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                     float4 texCoord0 : INTERP0;
                     float4 texCoord1 : INTERP1;
                     float4 texCoord2 : INTERP2;
                     float3 positionWS : INTERP3;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    output.texCoord0.xyzw = input.texCoord0;
                    output.texCoord1.xyzw = input.texCoord1;
                    output.texCoord2.xyzw = input.texCoord2;
                    output.positionWS.xyz = input.positionWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    output.texCoord0 = input.texCoord0.xyzw;
                    output.texCoord1 = input.texCoord1.xyzw;
                    output.texCoord2 = input.texCoord2.xyzw;
                    output.positionWS = input.positionWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Hashes.hlsl"
            #include_with_pragmas "Assets/Stylized Water Shader/Shaders/DistortUV.hlsl"
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            
                void Unity_Reciprocal_Fast_float(float In, out float Out)
                {
                    Out = rcp(In);
                }
                
                void Unity_Multiply_float_float(float A, float B, out float Out)
                {
                Out = A * B;
                }
                
                void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
                {
                    Out = UV * Tiling + Offset;
                }
                
                float2 Unity_GradientNoise_LegacyMod_Dir_float(float2 p)
                {
                float x; Hash_LegacyMod_2_1_float(p, x);
                return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_LegacyMod_float (float2 UV, float3 Scale, out float Out)
                {
                float2 p = UV * Scale.xy;
                float2 ip = floor(p);
                float2 fp = frac(p);
                float d00 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip), fp);
                float d01 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                float d10 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                float d11 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Remap_float(float In, float2 InMinMax, float2 OutMinMax, out float Out)
                {
                    Out = OutMinMax.x + (In - InMinMax.x) * (OutMinMax.y - OutMinMax.x) / (InMinMax.y - InMinMax.x);
                }
                
                void Unity_Add_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A + B;
                }
                
                void Unity_ViewVectorWorld_float(out float3 Out, float3 WorldSpacePosition)
                {
                    Out = _WorldSpaceCameraPos.xyz - GetAbsolutePositionWS(WorldSpacePosition);
                    if(!IsPerspectiveProjection())
                    {
                        Out = GetViewForwardDir() * dot(Out, GetViewForwardDir());
                    }
                }
                
                void Unity_Negate_float3(float3 In, out float3 Out)
                {
                    Out = -1 * In;
                }
                
                void Unity_Divide_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A / B;
                }
                
                void Unity_SceneDepth_Eye_float(float4 UV, out float Out)
                {
                    if (unity_OrthoParams.w == 1.0)
                    {
                        Out = LinearEyeDepth(ComputeWorldSpacePosition(UV.xy, SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), UNITY_MATRIX_I_VP), UNITY_MATRIX_V);
                    }
                    else
                    {
                        Out = LinearEyeDepth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                    }
                }
                
                void Unity_Multiply_float3_float3(float3 A, float3 B, out float3 Out)
                {
                Out = A * B;
                }
                
                void Unity_Add_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A + B;
                }
                
                struct Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                };
                
                void SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float(float2 _UV, Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float IN, out float3 Out_1)
                {
                float3 _ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3;
                Unity_ViewVectorWorld_float(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, IN.WorldSpacePosition);
                float3 _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3;
                Unity_Negate_float3(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3);
                float4 _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4 = IN.ScreenPosition;
                float _Split_add9947d9c99412ebeb698529411e671_R_1_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[0];
                float _Split_add9947d9c99412ebeb698529411e671_G_2_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[1];
                float _Split_add9947d9c99412ebeb698529411e671_B_3_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[2];
                float _Split_add9947d9c99412ebeb698529411e671_A_4_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[3];
                float3 _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3;
                Unity_Divide_float3(_Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3, (_Split_add9947d9c99412ebeb698529411e671_A_4_Float.xxx), _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3);
                float2 _Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2 = _UV;
                float _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float;
                Unity_SceneDepth_Eye_float((float4(_Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2, 0.0, 1.0)), _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float);
                float3 _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3;
                Unity_Multiply_float3_float3(_Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3, (_SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float.xxx), _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3);
                float3 _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                Unity_Add_float3(_Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3, _WorldSpaceCameraPos, _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3);
                Out_1 = _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                }
                
                void Unity_Subtract_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Comparison_GreaterOrEqual_float(float A, float B, out float Out)
                {
                    Out = A >= B ? 1 : 0;
                }
                
                void Unity_Branch_float4(float Predicate, float4 True, float4 False, out float4 Out)
                {
                    Out = Predicate ? True : False;
                }
                
                struct Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                float2 NDCPosition;
                half4 uv0;
                float3 TimeParameters;
                };
                
                void SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(float _Scale, float _Speed, float _Strength, Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float IN, out float2 Expensive_2, out float2 Cheap_1)
                {
                float4 _ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float _Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float = _Scale;
                float _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float;
                Unity_Reciprocal_Fast_float(_Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float, _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float);
                float _Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float = _Speed;
                float _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float;
                Unity_Multiply_float_float(_Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float, IN.TimeParameters.x, _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float);
                float2 _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2;
                Unity_TilingAndOffset_float(IN.uv0.xy, (_Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float.xx), (_Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float.xx), _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2);
                float _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float;
                Unity_GradientNoise_LegacyMod_float(_TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2, float(10), _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float);
                float _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float;
                Unity_Remap_float(_GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float, float2 (0, 1), float2 (-1, 1), _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float);
                float _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float = _Strength;
                float _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float;
                Unity_Multiply_float_float(_Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float, _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float, _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float);
                float4 _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4;
                Unity_Add_float4(_ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4, (_Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float.xxxx), _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4);
                Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.WorldSpacePosition = IN.WorldSpacePosition;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.ScreenPosition = IN.ScreenPosition;
                half3 _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3;
                SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float((_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy), _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3);
                float3 _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3;
                Unity_Subtract_float3(IN.WorldSpacePosition, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3, _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3);
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_R_1_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[0];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[1];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_B_3_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[2];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_A_4_Float = 0;
                float _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean;
                Unity_Comparison_GreaterOrEqual_float(_Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float, float(0), _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean);
                float4 _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float4 _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4;
                Unity_Branch_float4(_Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean, _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4, _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4, _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4);
                Expensive_2 = (_Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4.xy);
                Cheap_1 = (_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy);
                }
                
                void Unity_Add_float2(float2 A, float2 B, out float2 Out)
                {
                    Out = A + B;
                }
                
                void Unity_SceneColor_float(float4 UV, out float3 Out)
                {
                    Out = SHADERGRAPH_SAMPLE_SCENE_COLOR(UV.xy);
                }
                
                void Unity_Multiply_float2_float2(float2 A, float2 B, out float2 Out)
                {
                Out = A * B;
                }
                
                void Unity_Subtract_float(float A, float B, out float Out)
                {
                    Out = A - B;
                }
                
                void Unity_Cosine_float(float In, out float Out)
                {
                    Out = cos(In);
                }
                
                void Unity_Sine_float(float In, out float Out)
                {
                    Out = sin(In);
                }
                
                void Unity_Normalize_float2(float2 In, out float2 Out)
                {
                    Out = normalize(In);
                }
                
                struct Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float
                {
                float3 TimeParameters;
                };
                
                void SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float(float2 _UV, float _Tiling, float _Direction, float _Speed, float2 _Offset, Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float IN, out float2 UV_0)
                {
                float2 _Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2 = _UV;
                float _Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float = _Tiling;
                float2 _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2, (_Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float.xx), _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2);
                float _Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float = _Direction;
                float _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float;
                Unity_Multiply_float_float(_Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float, 2, _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float);
                float _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float;
                Unity_Subtract_float(_Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float, float(1), _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float);
                float Constant_f4d59cebfe0f4c329f183f208a954ba0 = 3.141593;
                float _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float;
                Unity_Multiply_float_float(_Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float, Constant_f4d59cebfe0f4c329f183f208a954ba0, _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float);
                float _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float;
                Unity_Cosine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float);
                float _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float;
                Unity_Sine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2 = float2(_Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2;
                Unity_Normalize_float2(_Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2, _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2);
                float _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float = _Speed;
                float _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float;
                Unity_Multiply_float_float(IN.TimeParameters.x, _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float, _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float);
                float2 _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2, (_Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float.xx), _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2);
                float2 _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2;
                Unity_Add_float2(_Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2, _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2, _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2);
                float2 _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2 = _Offset;
                float2 _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                Unity_Add_float2(_Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2, _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2, _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2);
                UV_0 = _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                }
                
                void Unity_Step_float(float Edge, float In, out float Out)
                {
                    Out = step(Edge, In);
                }
                
                void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A * B;
                }
                
                void Unity_Subtract_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Lerp_float4(float4 A, float4 B, float4 T, out float4 Out)
                {
                    Out = lerp(A, B, T);
                }
                
                void Unity_Exponential_float(float In, out float Out)
                {
                    Out = exp(In);
                }
                
                void Unity_SceneDepth_Linear01_float(float4 UV, out float Out)
                {
                    Out = Linear01Depth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                }
                
                void Unity_Add_float(float A, float B, out float Out)
                {
                    Out = A + B;
                }
                
                float2 Unity_GradientNoise_Deterministic_Dir_float(float2 p)
                {
                    float x; Hash_Tchou_2_1_float(p, x);
                    return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_Deterministic_float (float2 UV, float3 Scale, out float Out)
                {
                    float2 p = UV * Scale.xy;
                    float2 ip = floor(p);
                    float2 fp = frac(p);
                    float d00 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip), fp);
                    float d01 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                    float d10 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                    float d11 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                    fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                    Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Lerp_float3(float3 A, float3 B, float3 T, out float3 Out)
                {
                    Out = lerp(A, B, T);
                }
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                    float3 BaseColor;
                    float3 Emission;
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    float4 _Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4 = _Water_Color;
                    float _Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float = _RefractionScale;
                    float _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float = _RefractionSpeed;
                    float _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float = _RefractionStrength;
                    Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float _RefractedUV_7ed30d030ec249adbc172012c5cd140a;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.WorldSpacePosition = IN.WorldSpacePosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.ScreenPosition = IN.ScreenPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.NDCPosition = IN.NDCPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.uv0 = IN.uv0;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.TimeParameters = IN.TimeParameters;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2;
                    SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(_Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float, _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float, _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float, _RefractedUV_7ed30d030ec249adbc172012c5cd140a, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2);
                    float2 _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2;
                    Unity_Add_float2(_RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, float2(0, 0), _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2);
                    float3 _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3;
                    Unity_SceneColor_float((float4(_Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2, 0.0, 1.0)), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3);
                    float3 _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3;
                    Unity_Subtract_float3((_Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4.xyz), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3, _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3);
                    float4 _UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4 = IN.uv0;
                    float _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float = _TilingFoam;
                    float _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float = _DirectionFoam;
                    float _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float = _SpeedFoam;
                    Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float _PanningUV_316911606d134022a4dac9f43999fa7d;
                    _PanningUV_316911606d134022a4dac9f43999fa7d.TimeParameters = IN.TimeParameters;
                    float2 _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2;
                    SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float((_UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4.xy), _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float, _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float, _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float, float2 (0, 0), _PanningUV_316911606d134022a4dac9f43999fa7d, _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2);
                    float _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float = _DistortionFoam;
                    float2 _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2;
                    DistortUV_float(_PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2, _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float, _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2);
                    float4 _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).tex, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).samplerstate, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).GetTransformedUV(_DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2) );
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.r;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_G_5_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.g;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_B_6_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.b;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_A_7_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.a;
                    float _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float;
                    Unity_Step_float(float(0.5), _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float, _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float);
                    float4 _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4 = _ColorFoam;
                    float4 _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4;
                    Unity_Multiply_float4_float4((_Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float.xxxx), _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4, _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4);
                    float4 Color_6c14b3dc3fc6411f87c9a88d9e471930 = IsGammaSpace() ? float4(1, 1, 1, 0) : float4(SRGBToLinear(float3(1, 1, 1)), 0);
                    float4 _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4 = _Water_Color;
                    float4 _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4;
                    Unity_Subtract_float4(Color_6c14b3dc3fc6411f87c9a88d9e471930, _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4);
                    float4 _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4;
                    Unity_Lerp_float4(_Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4, float4(0, 0, 0, 0), _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4);
                    float _Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float = float(-0.5);
                    float _Float_e00562a065994627ab65717389f75b47_Out_0_Float = float(-1);
                    float _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float = _Absorption_Coefficient;
                    float _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float;
                    Unity_Multiply_float_float(_Float_e00562a065994627ab65717389f75b47_Out_0_Float, _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float, _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float);
                    float _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float;
                    Unity_SceneDepth_Eye_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float);
                    float4 _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_R_1_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[0];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_G_2_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[1];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_B_3_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[2];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[3];
                    float _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float;
                    Unity_Subtract_float(_SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float, _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float);
                    float _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float;
                    Unity_Multiply_float_float(_Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float, _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float);
                    float _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float;
                    Unity_Exponential_float(_Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float);
                    float _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float;
                    Unity_Subtract_float(_Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float, _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float);
                    float4 _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4;
                    Unity_Multiply_float4_float4(_Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4, (_Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float.xxxx), _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4);
                    float3 _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3;
                    Unity_Subtract_float3(_Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3, (_Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4.xyz), _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3);
                    float4 _Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4 = IsGammaSpace() ? LinearToSRGB(_FoamColor) : _FoamColor;
                    float _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float;
                    Unity_SceneDepth_Linear01_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float);
                    float _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float;
                    Unity_Multiply_float_float(_SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float, _ProjectionParams.z, _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float);
                    float4 _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_e7666676eef243e68f8977e56fa057e0_R_1_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[0];
                    float _Split_e7666676eef243e68f8977e56fa057e0_G_2_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[1];
                    float _Split_e7666676eef243e68f8977e56fa057e0_B_3_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[2];
                    float _Split_e7666676eef243e68f8977e56fa057e0_A_4_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[3];
                    float _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float = _FoamAmount;
                    float _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float;
                    Unity_Add_float(_Split_e7666676eef243e68f8977e56fa057e0_A_4_Float, _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float);
                    float _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float;
                    Unity_Subtract_float(_Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float, _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float);
                    float _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float = _FoamCutoff;
                    float _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float;
                    Unity_Multiply_float_float(_Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float, _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float, _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float);
                    float _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float = _FoamSpeed;
                    float _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float;
                    Unity_Multiply_float_float(IN.TimeParameters.x, _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float, _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float);
                    float2 _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2;
                    Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), (_Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float.xx), _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2);
                    float _Property_07809bed470b4140a591d12ef263e534_Out_0_Float = _FoamSize;
                    float _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float;
                    Unity_GradientNoise_Deterministic_float(_TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2, _Property_07809bed470b4140a591d12ef263e534_Out_0_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float);
                    float _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float;
                    Unity_Step_float(_Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float, _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float);
                    float3 _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    Unity_Lerp_float3(_Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3, (_Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4.xyz), (_Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float.xxx), _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3);
                    surface.BaseColor = _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    surface.Emission = float3(0, 0, 0);
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                    output.WorldSpacePosition = input.positionWS;
                    output.ScreenPosition = ComputeScreenPos(TransformWorldToHClip(input.positionWS), _ProjectionParams.x);
                
                    #if UNITY_UV_STARTS_AT_TOP
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x < 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #else
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x > 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #endif
                
                    output.NDCPosition = output.PixelPosition.xy / _ScaledScreenParams.xy;
                    output.NDCPosition.y = 1.0f - output.NDCPosition.y;
                
                    output.uv0 = input.texCoord0;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                    output.TimeParameters = _TimeParameters.xyz; // This is mainly for LW as HD overwrite this value
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/LightingMetaPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "SceneSelectionPass"
                Tags
                {
                    "LightMode" = "SceneSelectionPass"
                }
            
            // Render State
            Cull Off
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            // PassKeywords: <None>
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_DEPTHONLY
                #define SCENESELECTIONPASS 1
                #define ALPHA_CLIP_THRESHOLD 1
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            // GraphIncludes: <None>
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            // GraphFunctions: <None>
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                
                    #if UNITY_UV_STARTS_AT_TOP
                    #else
                    #endif
                
                
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/SelectionPickingPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "ScenePickingPass"
                Tags
                {
                    "LightMode" = "Picking"
                }
            
            // Render State
            Cull Back
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            // PassKeywords: <None>
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_DEPTHONLY
                #define SCENEPICKINGPASS 1
                #define ALPHA_CLIP_THRESHOLD 1
                #define REQUIRE_DEPTH_TEXTURE
                #define REQUIRE_OPAQUE_TEXTURE
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                     float4 uv0 : TEXCOORD0;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 positionWS;
                     float4 texCoord0;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                     float3 WorldSpacePosition;
                     float4 ScreenPosition;
                     float2 NDCPosition;
                     float2 PixelPosition;
                     float4 uv0;
                     float3 TimeParameters;
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                     float4 texCoord0 : INTERP0;
                     float3 positionWS : INTERP1;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    output.texCoord0.xyzw = input.texCoord0;
                    output.positionWS.xyz = input.positionWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    output.texCoord0 = input.texCoord0.xyzw;
                    output.positionWS = input.positionWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Hashes.hlsl"
            #include_with_pragmas "Assets/Stylized Water Shader/Shaders/DistortUV.hlsl"
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            
                void Unity_Reciprocal_Fast_float(float In, out float Out)
                {
                    Out = rcp(In);
                }
                
                void Unity_Multiply_float_float(float A, float B, out float Out)
                {
                Out = A * B;
                }
                
                void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
                {
                    Out = UV * Tiling + Offset;
                }
                
                float2 Unity_GradientNoise_LegacyMod_Dir_float(float2 p)
                {
                float x; Hash_LegacyMod_2_1_float(p, x);
                return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_LegacyMod_float (float2 UV, float3 Scale, out float Out)
                {
                float2 p = UV * Scale.xy;
                float2 ip = floor(p);
                float2 fp = frac(p);
                float d00 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip), fp);
                float d01 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                float d10 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                float d11 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Remap_float(float In, float2 InMinMax, float2 OutMinMax, out float Out)
                {
                    Out = OutMinMax.x + (In - InMinMax.x) * (OutMinMax.y - OutMinMax.x) / (InMinMax.y - InMinMax.x);
                }
                
                void Unity_Add_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A + B;
                }
                
                void Unity_ViewVectorWorld_float(out float3 Out, float3 WorldSpacePosition)
                {
                    Out = _WorldSpaceCameraPos.xyz - GetAbsolutePositionWS(WorldSpacePosition);
                    if(!IsPerspectiveProjection())
                    {
                        Out = GetViewForwardDir() * dot(Out, GetViewForwardDir());
                    }
                }
                
                void Unity_Negate_float3(float3 In, out float3 Out)
                {
                    Out = -1 * In;
                }
                
                void Unity_Divide_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A / B;
                }
                
                void Unity_SceneDepth_Eye_float(float4 UV, out float Out)
                {
                    if (unity_OrthoParams.w == 1.0)
                    {
                        Out = LinearEyeDepth(ComputeWorldSpacePosition(UV.xy, SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), UNITY_MATRIX_I_VP), UNITY_MATRIX_V);
                    }
                    else
                    {
                        Out = LinearEyeDepth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                    }
                }
                
                void Unity_Multiply_float3_float3(float3 A, float3 B, out float3 Out)
                {
                Out = A * B;
                }
                
                void Unity_Add_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A + B;
                }
                
                struct Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                };
                
                void SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float(float2 _UV, Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float IN, out float3 Out_1)
                {
                float3 _ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3;
                Unity_ViewVectorWorld_float(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, IN.WorldSpacePosition);
                float3 _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3;
                Unity_Negate_float3(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3);
                float4 _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4 = IN.ScreenPosition;
                float _Split_add9947d9c99412ebeb698529411e671_R_1_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[0];
                float _Split_add9947d9c99412ebeb698529411e671_G_2_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[1];
                float _Split_add9947d9c99412ebeb698529411e671_B_3_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[2];
                float _Split_add9947d9c99412ebeb698529411e671_A_4_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[3];
                float3 _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3;
                Unity_Divide_float3(_Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3, (_Split_add9947d9c99412ebeb698529411e671_A_4_Float.xxx), _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3);
                float2 _Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2 = _UV;
                float _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float;
                Unity_SceneDepth_Eye_float((float4(_Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2, 0.0, 1.0)), _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float);
                float3 _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3;
                Unity_Multiply_float3_float3(_Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3, (_SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float.xxx), _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3);
                float3 _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                Unity_Add_float3(_Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3, _WorldSpaceCameraPos, _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3);
                Out_1 = _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                }
                
                void Unity_Subtract_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Comparison_GreaterOrEqual_float(float A, float B, out float Out)
                {
                    Out = A >= B ? 1 : 0;
                }
                
                void Unity_Branch_float4(float Predicate, float4 True, float4 False, out float4 Out)
                {
                    Out = Predicate ? True : False;
                }
                
                struct Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                float2 NDCPosition;
                half4 uv0;
                float3 TimeParameters;
                };
                
                void SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(float _Scale, float _Speed, float _Strength, Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float IN, out float2 Expensive_2, out float2 Cheap_1)
                {
                float4 _ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float _Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float = _Scale;
                float _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float;
                Unity_Reciprocal_Fast_float(_Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float, _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float);
                float _Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float = _Speed;
                float _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float;
                Unity_Multiply_float_float(_Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float, IN.TimeParameters.x, _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float);
                float2 _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2;
                Unity_TilingAndOffset_float(IN.uv0.xy, (_Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float.xx), (_Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float.xx), _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2);
                float _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float;
                Unity_GradientNoise_LegacyMod_float(_TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2, float(10), _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float);
                float _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float;
                Unity_Remap_float(_GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float, float2 (0, 1), float2 (-1, 1), _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float);
                float _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float = _Strength;
                float _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float;
                Unity_Multiply_float_float(_Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float, _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float, _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float);
                float4 _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4;
                Unity_Add_float4(_ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4, (_Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float.xxxx), _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4);
                Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.WorldSpacePosition = IN.WorldSpacePosition;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.ScreenPosition = IN.ScreenPosition;
                half3 _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3;
                SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float((_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy), _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3);
                float3 _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3;
                Unity_Subtract_float3(IN.WorldSpacePosition, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3, _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3);
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_R_1_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[0];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[1];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_B_3_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[2];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_A_4_Float = 0;
                float _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean;
                Unity_Comparison_GreaterOrEqual_float(_Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float, float(0), _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean);
                float4 _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float4 _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4;
                Unity_Branch_float4(_Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean, _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4, _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4, _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4);
                Expensive_2 = (_Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4.xy);
                Cheap_1 = (_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy);
                }
                
                void Unity_Add_float2(float2 A, float2 B, out float2 Out)
                {
                    Out = A + B;
                }
                
                void Unity_SceneColor_float(float4 UV, out float3 Out)
                {
                    Out = SHADERGRAPH_SAMPLE_SCENE_COLOR(UV.xy);
                }
                
                void Unity_Multiply_float2_float2(float2 A, float2 B, out float2 Out)
                {
                Out = A * B;
                }
                
                void Unity_Subtract_float(float A, float B, out float Out)
                {
                    Out = A - B;
                }
                
                void Unity_Cosine_float(float In, out float Out)
                {
                    Out = cos(In);
                }
                
                void Unity_Sine_float(float In, out float Out)
                {
                    Out = sin(In);
                }
                
                void Unity_Normalize_float2(float2 In, out float2 Out)
                {
                    Out = normalize(In);
                }
                
                struct Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float
                {
                float3 TimeParameters;
                };
                
                void SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float(float2 _UV, float _Tiling, float _Direction, float _Speed, float2 _Offset, Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float IN, out float2 UV_0)
                {
                float2 _Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2 = _UV;
                float _Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float = _Tiling;
                float2 _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2, (_Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float.xx), _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2);
                float _Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float = _Direction;
                float _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float;
                Unity_Multiply_float_float(_Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float, 2, _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float);
                float _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float;
                Unity_Subtract_float(_Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float, float(1), _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float);
                float Constant_f4d59cebfe0f4c329f183f208a954ba0 = 3.141593;
                float _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float;
                Unity_Multiply_float_float(_Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float, Constant_f4d59cebfe0f4c329f183f208a954ba0, _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float);
                float _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float;
                Unity_Cosine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float);
                float _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float;
                Unity_Sine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2 = float2(_Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2;
                Unity_Normalize_float2(_Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2, _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2);
                float _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float = _Speed;
                float _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float;
                Unity_Multiply_float_float(IN.TimeParameters.x, _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float, _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float);
                float2 _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2, (_Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float.xx), _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2);
                float2 _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2;
                Unity_Add_float2(_Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2, _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2, _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2);
                float2 _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2 = _Offset;
                float2 _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                Unity_Add_float2(_Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2, _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2, _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2);
                UV_0 = _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                }
                
                void Unity_Step_float(float Edge, float In, out float Out)
                {
                    Out = step(Edge, In);
                }
                
                void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A * B;
                }
                
                void Unity_Subtract_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Lerp_float4(float4 A, float4 B, float4 T, out float4 Out)
                {
                    Out = lerp(A, B, T);
                }
                
                void Unity_Exponential_float(float In, out float Out)
                {
                    Out = exp(In);
                }
                
                void Unity_SceneDepth_Linear01_float(float4 UV, out float Out)
                {
                    Out = Linear01Depth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                }
                
                void Unity_Add_float(float A, float B, out float Out)
                {
                    Out = A + B;
                }
                
                float2 Unity_GradientNoise_Deterministic_Dir_float(float2 p)
                {
                    float x; Hash_Tchou_2_1_float(p, x);
                    return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_Deterministic_float (float2 UV, float3 Scale, out float Out)
                {
                    float2 p = UV * Scale.xy;
                    float2 ip = floor(p);
                    float2 fp = frac(p);
                    float d00 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip), fp);
                    float d01 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                    float d10 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                    float d11 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                    fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                    Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Lerp_float3(float3 A, float3 B, float3 T, out float3 Out)
                {
                    Out = lerp(A, B, T);
                }
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                    float3 BaseColor;
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    float4 _Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4 = _Water_Color;
                    float _Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float = _RefractionScale;
                    float _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float = _RefractionSpeed;
                    float _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float = _RefractionStrength;
                    Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float _RefractedUV_7ed30d030ec249adbc172012c5cd140a;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.WorldSpacePosition = IN.WorldSpacePosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.ScreenPosition = IN.ScreenPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.NDCPosition = IN.NDCPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.uv0 = IN.uv0;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.TimeParameters = IN.TimeParameters;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2;
                    SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(_Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float, _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float, _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float, _RefractedUV_7ed30d030ec249adbc172012c5cd140a, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2);
                    float2 _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2;
                    Unity_Add_float2(_RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, float2(0, 0), _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2);
                    float3 _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3;
                    Unity_SceneColor_float((float4(_Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2, 0.0, 1.0)), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3);
                    float3 _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3;
                    Unity_Subtract_float3((_Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4.xyz), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3, _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3);
                    float4 _UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4 = IN.uv0;
                    float _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float = _TilingFoam;
                    float _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float = _DirectionFoam;
                    float _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float = _SpeedFoam;
                    Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float _PanningUV_316911606d134022a4dac9f43999fa7d;
                    _PanningUV_316911606d134022a4dac9f43999fa7d.TimeParameters = IN.TimeParameters;
                    float2 _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2;
                    SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float((_UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4.xy), _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float, _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float, _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float, float2 (0, 0), _PanningUV_316911606d134022a4dac9f43999fa7d, _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2);
                    float _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float = _DistortionFoam;
                    float2 _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2;
                    DistortUV_float(_PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2, _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float, _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2);
                    float4 _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).tex, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).samplerstate, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).GetTransformedUV(_DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2) );
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.r;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_G_5_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.g;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_B_6_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.b;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_A_7_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.a;
                    float _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float;
                    Unity_Step_float(float(0.5), _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float, _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float);
                    float4 _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4 = _ColorFoam;
                    float4 _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4;
                    Unity_Multiply_float4_float4((_Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float.xxxx), _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4, _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4);
                    float4 Color_6c14b3dc3fc6411f87c9a88d9e471930 = IsGammaSpace() ? float4(1, 1, 1, 0) : float4(SRGBToLinear(float3(1, 1, 1)), 0);
                    float4 _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4 = _Water_Color;
                    float4 _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4;
                    Unity_Subtract_float4(Color_6c14b3dc3fc6411f87c9a88d9e471930, _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4);
                    float4 _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4;
                    Unity_Lerp_float4(_Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4, float4(0, 0, 0, 0), _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4);
                    float _Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float = float(-0.5);
                    float _Float_e00562a065994627ab65717389f75b47_Out_0_Float = float(-1);
                    float _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float = _Absorption_Coefficient;
                    float _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float;
                    Unity_Multiply_float_float(_Float_e00562a065994627ab65717389f75b47_Out_0_Float, _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float, _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float);
                    float _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float;
                    Unity_SceneDepth_Eye_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float);
                    float4 _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_R_1_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[0];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_G_2_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[1];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_B_3_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[2];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[3];
                    float _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float;
                    Unity_Subtract_float(_SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float, _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float);
                    float _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float;
                    Unity_Multiply_float_float(_Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float, _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float);
                    float _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float;
                    Unity_Exponential_float(_Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float);
                    float _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float;
                    Unity_Subtract_float(_Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float, _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float);
                    float4 _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4;
                    Unity_Multiply_float4_float4(_Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4, (_Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float.xxxx), _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4);
                    float3 _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3;
                    Unity_Subtract_float3(_Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3, (_Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4.xyz), _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3);
                    float4 _Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4 = IsGammaSpace() ? LinearToSRGB(_FoamColor) : _FoamColor;
                    float _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float;
                    Unity_SceneDepth_Linear01_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float);
                    float _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float;
                    Unity_Multiply_float_float(_SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float, _ProjectionParams.z, _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float);
                    float4 _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_e7666676eef243e68f8977e56fa057e0_R_1_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[0];
                    float _Split_e7666676eef243e68f8977e56fa057e0_G_2_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[1];
                    float _Split_e7666676eef243e68f8977e56fa057e0_B_3_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[2];
                    float _Split_e7666676eef243e68f8977e56fa057e0_A_4_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[3];
                    float _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float = _FoamAmount;
                    float _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float;
                    Unity_Add_float(_Split_e7666676eef243e68f8977e56fa057e0_A_4_Float, _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float);
                    float _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float;
                    Unity_Subtract_float(_Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float, _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float);
                    float _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float = _FoamCutoff;
                    float _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float;
                    Unity_Multiply_float_float(_Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float, _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float, _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float);
                    float _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float = _FoamSpeed;
                    float _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float;
                    Unity_Multiply_float_float(IN.TimeParameters.x, _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float, _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float);
                    float2 _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2;
                    Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), (_Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float.xx), _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2);
                    float _Property_07809bed470b4140a591d12ef263e534_Out_0_Float = _FoamSize;
                    float _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float;
                    Unity_GradientNoise_Deterministic_float(_TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2, _Property_07809bed470b4140a591d12ef263e534_Out_0_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float);
                    float _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float;
                    Unity_Step_float(_Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float, _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float);
                    float3 _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    Unity_Lerp_float3(_Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3, (_Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4.xyz), (_Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float.xxx), _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3);
                    surface.BaseColor = _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                    output.WorldSpacePosition = input.positionWS;
                    output.ScreenPosition = ComputeScreenPos(TransformWorldToHClip(input.positionWS), _ProjectionParams.x);
                
                    #if UNITY_UV_STARTS_AT_TOP
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x < 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #else
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x > 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #endif
                
                    output.NDCPosition = output.PixelPosition.xy / _ScaledScreenParams.xy;
                    output.NDCPosition.y = 1.0f - output.NDCPosition.y;
                
                    output.uv0 = input.texCoord0;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                    output.TimeParameters = _TimeParameters.xyz; // This is mainly for LW as HD overwrite this value
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/SelectionPickingPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
            Pass
            {
                Name "Universal 2D"
                Tags
                {
                    "LightMode" = "Universal2D"
                }
            
            // Render State
            Cull Back
                Blend One Zero
                ZTest LEqual
                ZWrite On
            
            // Debug
            // <None>
            
            // --------------------------------------------------
            // Pass
            
            HLSLPROGRAM
            
            // Pragmas
            #pragma target 2.0
                #pragma vertex vert
                #pragma fragment frag
            
            // Keywords
            // PassKeywords: <None>
            // GraphKeywords: <None>
            
            // Defines
            
            #define _NORMALMAP 1
            #define _NORMAL_DROPOFF_TS 1
            #define ATTRIBUTES_NEED_NORMAL
            #define ATTRIBUTES_NEED_TANGENT
            #define ATTRIBUTES_NEED_TEXCOORD0
            #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
            #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
            #define VARYINGS_NEED_POSITION_WS
            #define VARYINGS_NEED_TEXCOORD0
            #define FEATURES_GRAPH_VERTEX
            /* WARNING: $splice Could not find named fragment 'PassInstancing' */
            #define SHADERPASS SHADERPASS_2D
                #define REQUIRE_DEPTH_TEXTURE
                #define REQUIRE_OPAQUE_TEXTURE
            
            
            // custom interpolator pre-include
            /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
            
            // Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
            
            // --------------------------------------------------
            // Structs and Packing
            
            // custom interpolators pre packing
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
            
            struct Attributes
                {
                     float3 positionOS : POSITION;
                     float3 normalOS : NORMAL;
                     float4 tangentOS : TANGENT;
                     float4 uv0 : TEXCOORD0;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
                     uint instanceID : INSTANCEID_SEMANTIC;
                    #endif
                };
                struct Varyings
                {
                     float4 positionCS : SV_POSITION;
                     float3 positionWS;
                     float4 texCoord0;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
                struct SurfaceDescriptionInputs
                {
                     float3 WorldSpacePosition;
                     float4 ScreenPosition;
                     float2 NDCPosition;
                     float2 PixelPosition;
                     float4 uv0;
                     float3 TimeParameters;
                };
                struct VertexDescriptionInputs
                {
                     float3 ObjectSpaceNormal;
                     float3 ObjectSpaceTangent;
                     float3 ObjectSpacePosition;
                };
                struct PackedVaryings
                {
                     float4 positionCS : SV_POSITION;
                     float4 texCoord0 : INTERP0;
                     float3 positionWS : INTERP1;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                     uint instanceID : CUSTOM_INSTANCE_ID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                     uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                     uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                     FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
                    #endif
                };
            
            PackedVaryings PackVaryings (Varyings input)
                {
                    PackedVaryings output;
                    ZERO_INITIALIZE(PackedVaryings, output);
                    output.positionCS = input.positionCS;
                    output.texCoord0.xyzw = input.texCoord0;
                    output.positionWS.xyz = input.positionWS;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
                Varyings UnpackVaryings (PackedVaryings input)
                {
                    Varyings output;
                    output.positionCS = input.positionCS;
                    output.texCoord0 = input.texCoord0.xyzw;
                    output.positionWS = input.positionWS.xyz;
                    #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
                    output.instanceID = input.instanceID;
                    #endif
                    #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
                    output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
                    #endif
                    #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
                    output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
                    #endif
                    #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                    output.cullFace = input.cullFace;
                    #endif
                    return output;
                }
                
            
            // --------------------------------------------------
            // Graph
            
            // Graph Properties
            CBUFFER_START(UnityPerMaterial)
                float4 _Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D_TexelSize;
                float4 _Water_Color;
                float4 _Absorption_Color;
                float _Absorption_Coefficient;
                float _FoamSpeed;
                float _FoamSize;
                float _FoamAmount;
                float _FoamCutoff;
                float4 _FoamColor;
                float _Direction;
                float2 _UV;
                float _Tiling;
                float _Offset;
                float _TilingFoam;
                float _DirectionFoam;
                float _SpeedFoam;
                float4 _ColorFoam;
                float _DistortionFoam;
                float _RefractionStrength;
                float _RefractionSpeed;
                float _RefractionScale;
                UNITY_TEXTURE_STREAMING_DEBUG_VARS;
                CBUFFER_END
                
                
                // Object and Global properties
                SAMPLER(SamplerState_Linear_Repeat);
                TEXTURE2D(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
                SAMPLER(sampler_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D);
            
            // Graph Includes
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Hashes.hlsl"
            #include_with_pragmas "Assets/Stylized Water Shader/Shaders/DistortUV.hlsl"
            
            // -- Property used by ScenePickingPass
            #ifdef SCENEPICKINGPASS
            float4 _SelectionID;
            #endif
            
            // -- Properties used by SceneSelectionPass
            #ifdef SCENESELECTIONPASS
            int _ObjectId;
            int _PassValue;
            #endif
            
            // Graph Functions
            
                void Unity_Reciprocal_Fast_float(float In, out float Out)
                {
                    Out = rcp(In);
                }
                
                void Unity_Multiply_float_float(float A, float B, out float Out)
                {
                Out = A * B;
                }
                
                void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
                {
                    Out = UV * Tiling + Offset;
                }
                
                float2 Unity_GradientNoise_LegacyMod_Dir_float(float2 p)
                {
                float x; Hash_LegacyMod_2_1_float(p, x);
                return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_LegacyMod_float (float2 UV, float3 Scale, out float Out)
                {
                float2 p = UV * Scale.xy;
                float2 ip = floor(p);
                float2 fp = frac(p);
                float d00 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip), fp);
                float d01 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                float d10 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                float d11 = dot(Unity_GradientNoise_LegacyMod_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Remap_float(float In, float2 InMinMax, float2 OutMinMax, out float Out)
                {
                    Out = OutMinMax.x + (In - InMinMax.x) * (OutMinMax.y - OutMinMax.x) / (InMinMax.y - InMinMax.x);
                }
                
                void Unity_Add_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A + B;
                }
                
                void Unity_ViewVectorWorld_float(out float3 Out, float3 WorldSpacePosition)
                {
                    Out = _WorldSpaceCameraPos.xyz - GetAbsolutePositionWS(WorldSpacePosition);
                    if(!IsPerspectiveProjection())
                    {
                        Out = GetViewForwardDir() * dot(Out, GetViewForwardDir());
                    }
                }
                
                void Unity_Negate_float3(float3 In, out float3 Out)
                {
                    Out = -1 * In;
                }
                
                void Unity_Divide_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A / B;
                }
                
                void Unity_SceneDepth_Eye_float(float4 UV, out float Out)
                {
                    if (unity_OrthoParams.w == 1.0)
                    {
                        Out = LinearEyeDepth(ComputeWorldSpacePosition(UV.xy, SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), UNITY_MATRIX_I_VP), UNITY_MATRIX_V);
                    }
                    else
                    {
                        Out = LinearEyeDepth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                    }
                }
                
                void Unity_Multiply_float3_float3(float3 A, float3 B, out float3 Out)
                {
                Out = A * B;
                }
                
                void Unity_Add_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A + B;
                }
                
                struct Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                };
                
                void SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float(float2 _UV, Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float IN, out float3 Out_1)
                {
                float3 _ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3;
                Unity_ViewVectorWorld_float(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, IN.WorldSpacePosition);
                float3 _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3;
                Unity_Negate_float3(_ViewVector_d27e457339e24862a3dec2cb01c558ed_Out_0_Vector3, _Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3);
                float4 _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4 = IN.ScreenPosition;
                float _Split_add9947d9c99412ebeb698529411e671_R_1_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[0];
                float _Split_add9947d9c99412ebeb698529411e671_G_2_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[1];
                float _Split_add9947d9c99412ebeb698529411e671_B_3_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[2];
                float _Split_add9947d9c99412ebeb698529411e671_A_4_Float = _ScreenPosition_0f99db0d8206455d806c50b625c510c3_Out_0_Vector4[3];
                float3 _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3;
                Unity_Divide_float3(_Negate_53dd8127b8ca44539affe2aa026e4581_Out_1_Vector3, (_Split_add9947d9c99412ebeb698529411e671_A_4_Float.xxx), _Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3);
                float2 _Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2 = _UV;
                float _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float;
                Unity_SceneDepth_Eye_float((float4(_Property_3339b68163484a7b94c2245b5a698d20_Out_0_Vector2, 0.0, 1.0)), _SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float);
                float3 _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3;
                Unity_Multiply_float3_float3(_Divide_d3bf0946e7924579ac4b06e3f82afa37_Out_2_Vector3, (_SceneDepth_5f92437bdfc14e94930a76fa021dd258_Out_1_Float.xxx), _Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3);
                float3 _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                Unity_Add_float3(_Multiply_e603fa83e1884418932653201bf777b9_Out_2_Vector3, _WorldSpaceCameraPos, _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3);
                Out_1 = _Add_139efa3b9e5c467d971749857e7cf283_Out_2_Vector3;
                }
                
                void Unity_Subtract_float3(float3 A, float3 B, out float3 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Comparison_GreaterOrEqual_float(float A, float B, out float Out)
                {
                    Out = A >= B ? 1 : 0;
                }
                
                void Unity_Branch_float4(float Predicate, float4 True, float4 False, out float4 Out)
                {
                    Out = Predicate ? True : False;
                }
                
                struct Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float
                {
                float3 WorldSpacePosition;
                float4 ScreenPosition;
                float2 NDCPosition;
                half4 uv0;
                float3 TimeParameters;
                };
                
                void SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(float _Scale, float _Speed, float _Strength, Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float IN, out float2 Expensive_2, out float2 Cheap_1)
                {
                float4 _ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float _Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float = _Scale;
                float _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float;
                Unity_Reciprocal_Fast_float(_Property_dbe90ea28b474471be73f484f1a4099f_Out_0_Float, _Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float);
                float _Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float = _Speed;
                float _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float;
                Unity_Multiply_float_float(_Property_ea6fcd032a884d47a39049c31351f2ca_Out_0_Float, IN.TimeParameters.x, _Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float);
                float2 _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2;
                Unity_TilingAndOffset_float(IN.uv0.xy, (_Reciprocal_0ddae2724fda46fe9fb11d77ae5131f5_Out_1_Float.xx), (_Multiply_66967fff58b3486aa447a0b5b4200308_Out_2_Float.xx), _TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2);
                float _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float;
                Unity_GradientNoise_LegacyMod_float(_TilingAndOffset_74536790ca2047379d14ee2d935dc89d_Out_3_Vector2, float(10), _GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float);
                float _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float;
                Unity_Remap_float(_GradientNoise_4a55267bb4ff418c9eaa217bb0b0b4d1_Out_2_Float, float2 (0, 1), float2 (-1, 1), _Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float);
                float _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float = _Strength;
                float _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float;
                Unity_Multiply_float_float(_Remap_1d75f49d5ded40d8ad368930338aa935_Out_3_Float, _Property_420493dd448e4bbf933f148c66f84f6b_Out_0_Float, _Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float);
                float4 _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4;
                Unity_Add_float4(_ScreenPosition_7661aa375baf428ea23dfaf1fc4d429d_Out_0_Vector4, (_Multiply_d3e716df870b4bb086f6b67cb730a11b_Out_2_Float.xxxx), _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4);
                Bindings_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.WorldSpacePosition = IN.WorldSpacePosition;
                _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5.ScreenPosition = IN.ScreenPosition;
                half3 _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3;
                SG_ScenePosition_c1ec58ac3c14343fbb7065f5150800ca_float((_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy), _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3);
                float3 _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3;
                Unity_Subtract_float3(IN.WorldSpacePosition, _ScenePosition_901f3cc6f8534b8b8e47c70c8b302be5_Out_1_Vector3, _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3);
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_R_1_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[0];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[1];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_B_3_Float = _Subtract_a508a8c09f964467b313fb761864672b_Out_2_Vector3[2];
                float _Split_9810ed06794b4ca6aa9f2abf22968d9e_A_4_Float = 0;
                float _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean;
                Unity_Comparison_GreaterOrEqual_float(_Split_9810ed06794b4ca6aa9f2abf22968d9e_G_2_Float, float(0), _Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean);
                float4 _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4 = float4(IN.NDCPosition.xy, 0, 0);
                float4 _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4;
                Unity_Branch_float4(_Comparison_78b43f2c2ee34892b5d8f6599417e49c_Out_2_Boolean, _Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4, _ScreenPosition_0dcd1730a11446378e3d8f9b4c13f733_Out_0_Vector4, _Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4);
                Expensive_2 = (_Branch_e51c75a397cc4978950f9a84ffba266f_Out_3_Vector4.xy);
                Cheap_1 = (_Add_a1d2a038bb5d4723b1c54339e0055a18_Out_2_Vector4.xy);
                }
                
                void Unity_Add_float2(float2 A, float2 B, out float2 Out)
                {
                    Out = A + B;
                }
                
                void Unity_SceneColor_float(float4 UV, out float3 Out)
                {
                    Out = SHADERGRAPH_SAMPLE_SCENE_COLOR(UV.xy);
                }
                
                void Unity_Multiply_float2_float2(float2 A, float2 B, out float2 Out)
                {
                Out = A * B;
                }
                
                void Unity_Subtract_float(float A, float B, out float Out)
                {
                    Out = A - B;
                }
                
                void Unity_Cosine_float(float In, out float Out)
                {
                    Out = cos(In);
                }
                
                void Unity_Sine_float(float In, out float Out)
                {
                    Out = sin(In);
                }
                
                void Unity_Normalize_float2(float2 In, out float2 Out)
                {
                    Out = normalize(In);
                }
                
                struct Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float
                {
                float3 TimeParameters;
                };
                
                void SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float(float2 _UV, float _Tiling, float _Direction, float _Speed, float2 _Offset, Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float IN, out float2 UV_0)
                {
                float2 _Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2 = _UV;
                float _Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float = _Tiling;
                float2 _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Property_9404cfbc3c3b45b98dead763be9326d5_Out_0_Vector2, (_Property_2528a7584ead40a2a4d3181c323744d6_Out_0_Float.xx), _Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2);
                float _Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float = _Direction;
                float _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float;
                Unity_Multiply_float_float(_Property_33ead9fa66e24c3a8bf2589b94a89d4e_Out_0_Float, 2, _Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float);
                float _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float;
                Unity_Subtract_float(_Multiply_d64f323c15d64b4fb5df16de1cf65269_Out_2_Float, float(1), _Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float);
                float Constant_f4d59cebfe0f4c329f183f208a954ba0 = 3.141593;
                float _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float;
                Unity_Multiply_float_float(_Subtract_3e400e7f1fe34c31ae78feb60b2f2be1_Out_2_Float, Constant_f4d59cebfe0f4c329f183f208a954ba0, _Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float);
                float _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float;
                Unity_Cosine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float);
                float _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float;
                Unity_Sine_float(_Multiply_96c4da017fe64bafb12cb2b97d7db84b_Out_2_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2 = float2(_Cosine_ebeba0d2cbac4db38df531630ad28e2d_Out_1_Float, _Sine_5eb6b03d81cf4882905b67d07b2e58c0_Out_1_Float);
                float2 _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2;
                Unity_Normalize_float2(_Vector2_6167a0cafcf648e78013a14d11b16757_Out_0_Vector2, _Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2);
                float _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float = _Speed;
                float _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float;
                Unity_Multiply_float_float(IN.TimeParameters.x, _Property_8aacb6a405be4cbfae834c5ed150bd2a_Out_0_Float, _Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float);
                float2 _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2;
                Unity_Multiply_float2_float2(_Normalize_3768cef6bc4240d5965c776c624ff77d_Out_1_Vector2, (_Multiply_ab54cf528cf649a9a463e0121f605946_Out_2_Float.xx), _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2);
                float2 _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2;
                Unity_Add_float2(_Multiply_dc0e8ea032024a06bd10b79e868d7c01_Out_2_Vector2, _Multiply_54cc90a835074fcba631337476d87317_Out_2_Vector2, _Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2);
                float2 _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2 = _Offset;
                float2 _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                Unity_Add_float2(_Add_c8cf80643075495c9543dc45ad2d8239_Out_2_Vector2, _Property_e17bea674f6c47f7b43ed6ff047db3a8_Out_0_Vector2, _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2);
                UV_0 = _Add_89c131e3cf554ea4ad02419e1c5db2df_Out_2_Vector2;
                }
                
                void Unity_Step_float(float Edge, float In, out float Out)
                {
                    Out = step(Edge, In);
                }
                
                void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A * B;
                }
                
                void Unity_Subtract_float4(float4 A, float4 B, out float4 Out)
                {
                    Out = A - B;
                }
                
                void Unity_Lerp_float4(float4 A, float4 B, float4 T, out float4 Out)
                {
                    Out = lerp(A, B, T);
                }
                
                void Unity_Exponential_float(float In, out float Out)
                {
                    Out = exp(In);
                }
                
                void Unity_SceneDepth_Linear01_float(float4 UV, out float Out)
                {
                    Out = Linear01Depth(SHADERGRAPH_SAMPLE_SCENE_DEPTH(UV.xy), _ZBufferParams);
                }
                
                void Unity_Add_float(float A, float B, out float Out)
                {
                    Out = A + B;
                }
                
                float2 Unity_GradientNoise_Deterministic_Dir_float(float2 p)
                {
                    float x; Hash_Tchou_2_1_float(p, x);
                    return normalize(float2(x - floor(x + 0.5), abs(x) - 0.5));
                }
                
                void Unity_GradientNoise_Deterministic_float (float2 UV, float3 Scale, out float Out)
                {
                    float2 p = UV * Scale.xy;
                    float2 ip = floor(p);
                    float2 fp = frac(p);
                    float d00 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip), fp);
                    float d01 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(0, 1)), fp - float2(0, 1));
                    float d10 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 0)), fp - float2(1, 0));
                    float d11 = dot(Unity_GradientNoise_Deterministic_Dir_float(ip + float2(1, 1)), fp - float2(1, 1));
                    fp = fp * fp * fp * (fp * (fp * 6 - 15) + 10);
                    Out = lerp(lerp(d00, d01, fp.y), lerp(d10, d11, fp.y), fp.x) + 0.5;
                }
                
                void Unity_Lerp_float3(float3 A, float3 B, float3 T, out float3 Out)
                {
                    Out = lerp(A, B, T);
                }
            
            // Custom interpolators pre vertex
            /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
            
            // Graph Vertex
            struct VertexDescription
                {
                    float3 Position;
                    float3 Normal;
                    float3 Tangent;
                };
                
                VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
                {
                    VertexDescription description = (VertexDescription)0;
                    description.Position = IN.ObjectSpacePosition;
                    description.Normal = IN.ObjectSpaceNormal;
                    description.Tangent = IN.ObjectSpaceTangent;
                    return description;
                }
            
            // Custom interpolators, pre surface
            #ifdef FEATURES_GRAPH_VERTEX
            Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
            {
            return output;
            }
            #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
            #endif
            
            // Graph Pixel
            struct SurfaceDescription
                {
                    float3 BaseColor;
                };
                
                SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
                {
                    SurfaceDescription surface = (SurfaceDescription)0;
                    float4 _Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4 = _Water_Color;
                    float _Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float = _RefractionScale;
                    float _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float = _RefractionSpeed;
                    float _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float = _RefractionStrength;
                    Bindings_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float _RefractedUV_7ed30d030ec249adbc172012c5cd140a;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.WorldSpacePosition = IN.WorldSpacePosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.ScreenPosition = IN.ScreenPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.NDCPosition = IN.NDCPosition;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.uv0 = IN.uv0;
                    _RefractedUV_7ed30d030ec249adbc172012c5cd140a.TimeParameters = IN.TimeParameters;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2;
                    float2 _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2;
                    SG_RefractedUV_cc7eb87b11ecb4d6cb938a3e6585dce3_float(_Property_d68922321bc14140b91bb4bb46d824f1_Out_0_Float, _Property_6e6271cba92a43d0bf97de75d6011d47_Out_0_Float, _Property_e3ba42b267a745c8b23a4b665a8b2c43_Out_0_Float, _RefractedUV_7ed30d030ec249adbc172012c5cd140a, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, _RefractedUV_7ed30d030ec249adbc172012c5cd140a_Cheap_1_Vector2);
                    float2 _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2;
                    Unity_Add_float2(_RefractedUV_7ed30d030ec249adbc172012c5cd140a_Expensive_2_Vector2, float2(0, 0), _Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2);
                    float3 _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3;
                    Unity_SceneColor_float((float4(_Add_91a2b40739d34d7c974c2db1e511869f_Out_2_Vector2, 0.0, 1.0)), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3);
                    float3 _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3;
                    Unity_Subtract_float3((_Property_5cc143dc947c407581e59432f24f6ea8_Out_0_Vector4.xyz), _SceneColor_3e10c6ea8a0e4c0a8f073098983f4e51_Out_1_Vector3, _Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3);
                    float4 _UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4 = IN.uv0;
                    float _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float = _TilingFoam;
                    float _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float = _DirectionFoam;
                    float _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float = _SpeedFoam;
                    Bindings_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float _PanningUV_316911606d134022a4dac9f43999fa7d;
                    _PanningUV_316911606d134022a4dac9f43999fa7d.TimeParameters = IN.TimeParameters;
                    float2 _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2;
                    SG_PanningUV_e268ca1fde2af4131887ba406a08ae9a_float((_UV_c277c8f767fb4a179943d4e70386a7aa_Out_0_Vector4.xy), _Property_196da95577a241299c714b7b1c31ae4b_Out_0_Float, _Property_1a024a4bef344c64b9020337da3928df_Out_0_Float, _Property_61e9209236344c4cacc19f2a2cd4066c_Out_0_Float, float2 (0, 0), _PanningUV_316911606d134022a4dac9f43999fa7d, _PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2);
                    float _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float = _DistortionFoam;
                    float2 _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2;
                    DistortUV_float(_PanningUV_316911606d134022a4dac9f43999fa7d_UV_0_Vector2, _Property_bc7bfe5c5637452f82f15751f7d69e45_Out_0_Float, _DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2);
                    float4 _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).tex, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).samplerstate, UnityBuildTexture2DStructNoScale(_Texture2DAsset_3105978e1bba409d9df8f8740e0df370_Out_0_Texture2D).GetTransformedUV(_DistortUVCustomFunction_e1305c8d3ab44260942e832c750a891f_Out_1_Vector2) );
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.r;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_G_5_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.g;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_B_6_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.b;
                    float _SampleTexture2D_290a7df35af549eeac33635b6880e264_A_7_Float = _SampleTexture2D_290a7df35af549eeac33635b6880e264_RGBA_0_Vector4.a;
                    float _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float;
                    Unity_Step_float(float(0.5), _SampleTexture2D_290a7df35af549eeac33635b6880e264_R_4_Float, _Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float);
                    float4 _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4 = _ColorFoam;
                    float4 _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4;
                    Unity_Multiply_float4_float4((_Step_ce717600f44d48fa9e512c5d00fe4586_Out_2_Float.xxxx), _Property_f3add986325d4591a6e2f468656ddbd8_Out_0_Vector4, _Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4);
                    float4 Color_6c14b3dc3fc6411f87c9a88d9e471930 = IsGammaSpace() ? float4(1, 1, 1, 0) : float4(SRGBToLinear(float3(1, 1, 1)), 0);
                    float4 _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4 = _Water_Color;
                    float4 _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4;
                    Unity_Subtract_float4(Color_6c14b3dc3fc6411f87c9a88d9e471930, _Property_2cb32c0fceb9476596ea96e0563c87d0_Out_0_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4);
                    float4 _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4;
                    Unity_Lerp_float4(_Multiply_0ce4f2ac17504c67816561fbc34c38ff_Out_2_Vector4, _Subtract_b3c3088d97854562bff62afe38848fa7_Out_2_Vector4, float4(0, 0, 0, 0), _Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4);
                    float _Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float = float(-0.5);
                    float _Float_e00562a065994627ab65717389f75b47_Out_0_Float = float(-1);
                    float _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float = _Absorption_Coefficient;
                    float _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float;
                    Unity_Multiply_float_float(_Float_e00562a065994627ab65717389f75b47_Out_0_Float, _Property_bacb086cb1a74f21826f4de4815b1966_Out_0_Float, _Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float);
                    float _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float;
                    Unity_SceneDepth_Eye_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float);
                    float4 _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_R_1_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[0];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_G_2_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[1];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_B_3_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[2];
                    float _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float = _ScreenPosition_5f2cecd0d62943a880c82e50f8a10738_Out_0_Vector4[3];
                    float _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float;
                    Unity_Subtract_float(_SceneDepth_8ca79ba3420d4d5eb285743be9ec7b15_Out_1_Float, _Split_2d762b68592a4c1b8362a0f9fe1c0773_A_4_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float);
                    float _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float;
                    Unity_Multiply_float_float(_Multiply_ad882e781a8d4b15a9a458dfbd1a4c0b_Out_2_Float, _Subtract_0f4d8193d8354b53bc453b077500c880_Out_2_Float, _Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float);
                    float _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float;
                    Unity_Exponential_float(_Multiply_4836c06c0149491a833cd9b4c226bda5_Out_2_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float);
                    float _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float;
                    Unity_Subtract_float(_Float_d0be719c6fa446468bccaf8c0205d121_Out_0_Float, _Exponential_379f3909bce547eba3018cc2fca9fb33_Out_1_Float, _Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float);
                    float4 _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4;
                    Unity_Multiply_float4_float4(_Lerp_6c7c2c92430c434aba6b0f0a370bc25b_Out_3_Vector4, (_Subtract_954ac772969b4b0e9f4bae5e5bd7db01_Out_2_Float.xxxx), _Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4);
                    float3 _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3;
                    Unity_Subtract_float3(_Subtract_f9b429601d1048eeb0b33fbe1c3e70bc_Out_2_Vector3, (_Multiply_4b26a2c458664e62be3c4b99660c6601_Out_2_Vector4.xyz), _Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3);
                    float4 _Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4 = IsGammaSpace() ? LinearToSRGB(_FoamColor) : _FoamColor;
                    float _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float;
                    Unity_SceneDepth_Linear01_float(float4(IN.NDCPosition.xy, 0, 0), _SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float);
                    float _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float;
                    Unity_Multiply_float_float(_SceneDepth_706df49e9a1b4197828c0554fd96600a_Out_1_Float, _ProjectionParams.z, _Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float);
                    float4 _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4 = IN.ScreenPosition;
                    float _Split_e7666676eef243e68f8977e56fa057e0_R_1_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[0];
                    float _Split_e7666676eef243e68f8977e56fa057e0_G_2_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[1];
                    float _Split_e7666676eef243e68f8977e56fa057e0_B_3_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[2];
                    float _Split_e7666676eef243e68f8977e56fa057e0_A_4_Float = _ScreenPosition_32ec00fa7c1b43778436ff2499a1a8c4_Out_0_Vector4[3];
                    float _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float = _FoamAmount;
                    float _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float;
                    Unity_Add_float(_Split_e7666676eef243e68f8977e56fa057e0_A_4_Float, _Property_609d2599ff4f43f49a686d86e37daf1d_Out_0_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float);
                    float _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float;
                    Unity_Subtract_float(_Multiply_80ee13da124d44a1b8744876b6839f92_Out_2_Float, _Add_8b6f2b17d3304354a0039e34b26b7d4f_Out_2_Float, _Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float);
                    float _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float = _FoamCutoff;
                    float _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float;
                    Unity_Multiply_float_float(_Subtract_1563527bd9b14a3aaeb2e68476b8a9b1_Out_2_Float, _Property_3c4904bf9e684ec6865c9118b94aef90_Out_0_Float, _Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float);
                    float _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float = _FoamSpeed;
                    float _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float;
                    Unity_Multiply_float_float(IN.TimeParameters.x, _Property_cbb74e532e6e46cfadc17201dbc11831_Out_0_Float, _Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float);
                    float2 _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2;
                    Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), (_Multiply_049524e2a7d041678eed8b2d542a294c_Out_2_Float.xx), _TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2);
                    float _Property_07809bed470b4140a591d12ef263e534_Out_0_Float = _FoamSize;
                    float _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float;
                    Unity_GradientNoise_Deterministic_float(_TilingAndOffset_f850aaca43884484bc51bf8134735adb_Out_3_Vector2, _Property_07809bed470b4140a591d12ef263e534_Out_0_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float);
                    float _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float;
                    Unity_Step_float(_Multiply_b9ecf306f6214b2ba5d81233a41d4bb6_Out_2_Float, _GradientNoise_a0c57bd174d2479fac9ee429937fb0cf_Out_2_Float, _Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float);
                    float3 _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    Unity_Lerp_float3(_Subtract_3daf38aa48f14435a74c0f152b3b5b64_Out_2_Vector3, (_Property_3e13c18bb4344293902cf8efffe30356_Out_0_Vector4.xyz), (_Step_d57761e87ce64a31be9c28d1a337305e_Out_2_Float.xxx), _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3);
                    surface.BaseColor = _Lerp_f4f9062a403c46179b569330f1ca73ae_Out_3_Vector3;
                    return surface;
                }
            
            // --------------------------------------------------
            // Build Graph Inputs
            #ifdef HAVE_VFX_MODIFICATION
            #define VFX_SRP_ATTRIBUTES Attributes
            #define VFX_SRP_VARYINGS Varyings
            #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
            #endif
            VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
                {
                    VertexDescriptionInputs output;
                    ZERO_INITIALIZE(VertexDescriptionInputs, output);
                
                    output.ObjectSpaceNormal =                          input.normalOS;
                    output.ObjectSpaceTangent =                         input.tangentOS.xyz;
                    output.ObjectSpacePosition =                        input.positionOS;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                
                    return output;
                }
                SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
                {
                    SurfaceDescriptionInputs output;
                    ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
                
                #ifdef HAVE_VFX_MODIFICATION
                #if VFX_USE_GRAPH_VALUES
                    uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
                    /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
                #endif
                    /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
                
                #endif
                
                    
                
                
                
                
                
                    output.WorldSpacePosition = input.positionWS;
                    output.ScreenPosition = ComputeScreenPos(TransformWorldToHClip(input.positionWS), _ProjectionParams.x);
                
                    #if UNITY_UV_STARTS_AT_TOP
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x < 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #else
                    output.PixelPosition = float2(input.positionCS.x, (_ProjectionParams.x > 0) ? (_ScaledScreenParams.y - input.positionCS.y) : input.positionCS.y);
                    #endif
                
                    output.NDCPosition = output.PixelPosition.xy / _ScaledScreenParams.xy;
                    output.NDCPosition.y = 1.0f - output.NDCPosition.y;
                
                    output.uv0 = input.texCoord0;
                #if UNITY_ANY_INSTANCING_ENABLED
                #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
                #endif
                    output.TimeParameters = _TimeParameters.xyz; // This is mainly for LW as HD overwrite this value
                #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
                #else
                #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                #endif
                #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
                
                        return output;
                }
                
            // --------------------------------------------------
            // Main
            
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/PBR2DPass.hlsl"
            
            // --------------------------------------------------
            // Visual Effect Vertex Invocations
            #ifdef HAVE_VFX_MODIFICATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
            #endif
            
            ENDHLSL
            }
        }
        CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
        CustomEditorForRenderPipeline "UnityEditor.ShaderGraphLitGUI" "UnityEngine.Rendering.Universal.UniversalRenderPipelineAsset"
        FallBack "Hidden/Shader Graph/FallbackError"
    }